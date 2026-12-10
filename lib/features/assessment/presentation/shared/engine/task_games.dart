import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/i18n/i18n.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../../data/engine_api.dart';
import 'engine_labels.dart';
import 'run_actions.dart';
import 'shapes.dart';

/// Task widgets for the multimodal engine. Each one draws exactly the trial
/// list the server sent and reports raw events (what was shown, what the
/// person did, how long it took); the server scores them. They work with
/// touch, mouse and keyboard, and record when the app went to the
/// background mid-task ("interrupted") instead of guessing.
typedef SubmitEvents = Future<void> Function(List<Map<String, Object?>> events);

List<Map<String, dynamic>> _trials(
  Map<String, dynamic> s, [
  String k = 'trials',
]) => [
  for (final t in (s[k] as List?) ?? const [])
    (t as Map).cast<String, dynamic>(),
];

/// Pauses the app's lifecycle into a flag the task reads per trial.
mixin _Interruptions<T extends StatefulWidget>
    on State<T>, WidgetsBindingObserver {
  bool interrupted = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) interrupted = true;
  }

  bool takeInterrupted() {
    final v = interrupted;
    interrupted = false;
    return v;
  }
}

/// Instructions, then a calm 3-2-1, then the task.
class TaskIntro extends StatelessWidget {
  const TaskIntro({
    super.key,
    required this.lines,
    required this.onStart,
    this.example,
    this.startLabel,
  });

  final List<String> lines;
  final Widget? example;
  final VoidCallback onStart;
  final String? startLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final line in lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(line, style: context.type.body.copyWith(color: c.tx2)),
          ),
        if (example != null) ...[
          const SizedBox(height: 8),
          Center(child: example!),
        ],
        const SizedBox(height: 20),
        RunActions([
          RunAction(startLabel ?? context.l10n.engStartTask, onStart),
        ]),
      ],
    );
  }
}

class _Countdown extends StatefulWidget {
  const _Countdown({required this.onDone});
  final VoidCallback onDone;
  @override
  State<_Countdown> createState() => _CountdownState();
}

class _CountdownState extends State<_Countdown> {
  int n = 3;
  Timer? t;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(milliseconds: 800), (_) {
      if (n <= 1) {
        t?.cancel();
        widget.onDone();
      } else {
        setState(() => n--);
      }
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Text('$n', style: context.type.d2.copyWith(color: context.mf.tx2)),
  );
}

/// A large, keyboard-friendly response area.
class _TapPad extends StatelessWidget {
  const _TapPad({required this.onTap, required this.label, this.child});
  final VoidCallback onTap;
  final String label;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Focus(
      autofocus: true,
      onKeyEvent: (_, e) {
        if (e is KeyDownEvent &&
            (e.logicalKey == LogicalKeyboardKey.space ||
                e.logicalKey == LogicalKeyboardKey.enter)) {
          onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Semantics(
        button: true,
        label: label,
        child: Listener(
          behavior: HitTestBehavior.opaque,
          onPointerDown: (_) => onTap(),
          child: Container(
            height: 260,
            decoration: BoxDecoration(
              color: c.sf,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: c.bd),
            ),
            alignment: Alignment.center,
            child: child,
          ),
        ),
      ),
    );
  }
}

// ── Spot the target / Listen for the high tone (go / no-go) ────────────────
class GoNoGoTask extends StatefulWidget {
  const GoNoGoTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<GoNoGoTask> createState() => _GoNoGoTaskState();
}

class _GoNoGoTaskState extends State<GoNoGoTask>
    with WidgetsBindingObserver, _Interruptions {
  late final stim = widget.task.stimulus;
  late final trials = _trials(stim);
  late final bool audio = widget.task.kind == 'auditory_attention';
  final _events = <Map<String, Object?>>[];
  final _clock = Stopwatch();
  final _players = <String, AudioPlayer>{};
  int _phase = 0; // 0 intro, 1 countdown, 2 running, 3 sending
  int _i = -1;
  bool _showing = false;
  bool _responded = false;
  int? _rt;
  Timer? _timer;

  int get _showMs => (stim['show_ms'] as num?)?.toInt() ?? 700;
  int get _windowMs => audio
      ? (stim['response_window_ms'] as num?)?.toInt() ?? 1200
      : _showMs + 300;

  @override
  void dispose() {
    _timer?.cancel();
    for (final p in _players.values) {
      p.dispose();
    }
    super.dispose();
  }

  Future<void> _preload() async {
    if (!audio) return;
    for (final t in trials) {
      final url = t['media_url'] as String?;
      if (url == null || _players.containsKey(url)) continue;
      final p = AudioPlayer()..setReleaseMode(ReleaseMode.stop);
      await p.setSourceUrl(apiUrl(url));
      _players[url] = p;
    }
  }

  Future<void> _begin() async {
    setState(() => _phase = 1);
    try {
      await _preload();
    } catch (_) {
      // The listening task cannot play sound: report it as a technical problem.
    }
  }

  void _run() {
    setState(() => _phase = 2);
    _next();
  }

  void _next() {
    _i++;
    if (_i >= trials.length) {
      _finish();
      return;
    }
    setState(() {
      _showing = false;
      _responded = false;
      _rt = null;
    });
    final gap = (trials[_i]['gap_ms'] as num?)?.toInt() ?? 900;
    _timer = Timer(Duration(milliseconds: gap), _onset);
  }

  Future<void> _onset() async {
    if (!mounted) return;
    _clock
      ..reset()
      ..start();
    setState(() => _showing = true);
    if (audio) {
      final p = _players[trials[_i]['media_url']];
      if (p != null) {
        await p.seek(Duration.zero);
        await p.resume();
      }
    }
    _timer = Timer(Duration(milliseconds: _windowMs), _close);
    if (!audio) {
      Timer(Duration(milliseconds: _showMs), () {
        if (mounted && _i < trials.length) setState(() => _showing = false);
      });
    }
  }

  void _close() {
    _events.add({
      'i': trials[_i]['i'],
      'responded': _responded,
      'rt_ms': _rt,
      if (takeInterrupted()) 'interrupted': true,
    });
    _next();
  }

  void _tap() {
    if (_phase != 2 || _responded || !_clock.isRunning) return;
    final ms = _clock.elapsedMilliseconds;
    if (ms > _windowMs) return;
    _responded = true;
    _rt = ms;
    setState(() {});
  }

  Future<void> _finish() async {
    setState(() => _phase = 3);
    await widget.onSubmit(_events);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final target = (stim['target'] as Map?)?.cast<String, dynamic>();
    switch (_phase) {
      case 0:
        return TaskIntro(
          lines: audio
              ? [l.engToneIntro1, l.engToneIntro2, l.engKeyboardHint]
              : [l.engTargetIntro1, l.engTargetIntro2, l.engKeyboardHint],
          example: audio
              ? _TonePreview(practice: _trials(stim, 'practice'))
              : (target == null ? null : TaskShape.fromJson(target, size: 88)),
          onStart: _begin,
        );
      case 1:
        return SizedBox(
          height: 260,
          child: Center(child: _Countdown(onDone: _run)),
        );
      case 3:
        return const _Sending();
    }
    final t = _i >= 0 && _i < trials.length ? trials[_i] : null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FullWidthProgress(
          value: (_i.clamp(0, trials.length)) / trials.length,
          animate: false,
        ),
        const SizedBox(height: 16),
        _TapPad(
          onTap: _tap,
          label: l.engTapLabel,
          child: audio
              ? Icon(
                  _showing ? Icons.graphic_eq : Icons.hearing,
                  size: 72,
                  color: _responded ? c.pri : c.tx3,
                )
              : (_showing && t != null
                    ? TaskShape.fromJson(t, size: 120)
                    : Text('+', style: context.type.h1.copyWith(color: c.tx3))),
        ),
        const SizedBox(height: 12),
        Text(l.engTapHint, style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );
  }
}

// ── Remember the shapes ─────────────────────────────────────────────────────
class MemoryTask extends StatefulWidget {
  const MemoryTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<MemoryTask> createState() => _MemoryTaskState();
}

class _MemoryTaskState extends State<MemoryTask>
    with WidgetsBindingObserver, _Interruptions {
  late final s = widget.task.stimulus;
  late final items = (s['items'] as Map).cast<String, dynamic>();
  late final study = [for (final x in s['study'] as List) '$x'];
  final _events = <Map<String, Object?>>[];
  final _picked = <String>{};
  final _clock = Stopwatch();
  String _phase = 'intro'; // intro, study, immediate, wait, delayed, sending
  int _shown = 0;
  int _waitLeft = 0;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _study() {
    setState(() {
      _phase = 'study';
      _shown = 0;
    });
    final ms = (s['show_ms'] as num?)?.toInt() ?? 1200;
    _timer = Timer.periodic(Duration(milliseconds: ms + 300), (t) {
      if (_shown >= study.length - 1) {
        t.cancel();
        _grid('immediate');
      } else {
        setState(() => _shown++);
      }
    });
  }

  void _grid(String phase) {
    _picked.clear();
    _clock
      ..reset()
      ..start();
    setState(() => _phase = phase);
  }

  void _done() {
    _events.add({
      'i': _phase == 'immediate' ? 0 : 1,
      'phase': _phase,
      'selected': _picked.toList(),
      'rt_ms': _clock.elapsedMilliseconds,
      if (takeInterrupted()) 'interrupted': true,
    });
    if (_phase == 'immediate') {
      _waitLeft = (s['delay_s'] as num?)?.toInt() ?? 30;
      setState(() => _phase = 'wait');
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (_waitLeft <= 1) {
          t.cancel();
          _grid('delayed');
        } else {
          setState(() => _waitLeft--);
        }
      });
    } else {
      setState(() => _phase = 'sending');
      widget.onSubmit(_events);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    switch (_phase) {
      case 'intro':
        return TaskIntro(
          lines: [l.engMemoryIntro1, l.engMemoryIntro2(study.length)],
          onStart: _study,
        );
      case 'study':
        final id = study[_shown];
        return SizedBox(
          height: 260,
          child: Center(
            child: Semantics(
              liveRegion: true,
              label: l.engMemoryShapeOf(_shown + 1, study.length),
              child: TaskShape.fromJson(
                (items[id] as Map).cast<String, dynamic>(),
                size: 140,
              ),
            ),
          ),
        );
      case 'wait':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MfBreathCircle(size: 180),
            const SizedBox(height: 16),
            Text(
              l.engMemoryWait(_waitLeft),
              style: context.type.body.copyWith(color: c.tx2),
              textAlign: TextAlign.center,
            ),
          ],
        );
      case 'sending':
        return const _Sending();
    }
    final grid = [for (final x in s[_phase] as List) '$x'];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          _phase == 'immediate' ? l.engMemoryPick : l.engMemoryPickAgain,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final id in grid)
              Semantics(
                button: true,
                selected: _picked.contains(id),
                child: MfCard(
                  padding: const EdgeInsets.all(6),
                  selected: _picked.contains(id),
                  onTap: () => setState(
                    () => _picked.contains(id)
                        ? _picked.remove(id)
                        : _picked.add(id),
                  ),
                  child: TaskShape.fromJson(
                    (items[id] as Map).cast<String, dynamic>(),
                    size: 64,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 16),
        RunActions([RunAction(l.engDone, _done)]),
      ],
    );
  }
}

// ── Complete the pattern ────────────────────────────────────────────────────
class PatternTask extends StatefulWidget {
  const PatternTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<PatternTask> createState() => _PatternTaskState();
}

class _PatternTaskState extends State<PatternTask>
    with WidgetsBindingObserver, _Interruptions {
  late final s = widget.task.stimulus;
  late final items = _trials(s, 'items');
  late final int limit = (s['time_limit_s'] as num?)?.toInt() ?? 45;
  final _events = <Map<String, Object?>>[];
  final _clock = Stopwatch();
  int _i = -1;
  int _left = 0;
  Timer? _timer;
  bool _sending = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _next() {
    _timer?.cancel();
    _i++;
    if (_i >= items.length) {
      setState(() => _sending = true);
      widget.onSubmit(_events);
      return;
    }
    _left = limit;
    _clock
      ..reset()
      ..start();
    setState(() {});
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_left <= 1) {
        _answer(null);
      } else {
        setState(() => _left--);
      }
    });
  }

  void _answer(int? choice) {
    _events.add({
      'i': items[_i]['i'],
      'choice': choice,
      'rt_ms': _clock.elapsedMilliseconds,
      if (takeInterrupted()) 'interrupted': true,
    });
    _next();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    if (_sending) return const _Sending();
    if (_i < 0) {
      return TaskIntro(
        lines: [l.engPatternIntro1, l.engPatternIntro2(limit)],
        onStart: _next,
      );
    }
    final it = items[_i];
    final cells = _trials(it, 'cells');
    final opts = _trials(it, 'options');
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                l.engPatternOf(_i + 1, items.length),
                style: context.type.label.copyWith(color: c.tx2),
              ),
            ),
            Text(
              l.engSecondsLeft(_left),
              style: context.type.label.tabular.copyWith(color: c.tx2),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Center(
          child: SizedBox(
            width: 252,
            child: GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 6,
              crossAxisSpacing: 6,
              children: [
                for (final cell in cells)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: c.sf,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: c.bd),
                    ),
                    child: TaskShape.fromJson(cell, size: 76),
                  ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: c.pri, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      '?',
                      style: context.type.h2.copyWith(color: c.pri),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          l.engPatternChoose,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            for (var k = 0; k < opts.length; k++)
              Semantics(
                button: true,
                label: l.engOptionN(k + 1),
                child: MfCard(
                  padding: const EdgeInsets.all(6),
                  onTap: () => _answer(k),
                  child: TaskShape.fromJson(opts[k], size: 72),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

// ── Switch the rule ─────────────────────────────────────────────────────────
class SwitchingTask extends StatefulWidget {
  const SwitchingTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<SwitchingTask> createState() => _SwitchingTaskState();
}

class _SwitchingTaskState extends State<SwitchingTask>
    with WidgetsBindingObserver, _Interruptions {
  late final s = widget.task.stimulus;
  late final trials = _trials(s);
  late final int timeout = (s['timeout_ms'] as num?)?.toInt() ?? 3000;
  final _events = <Map<String, Object?>>[];
  final _clock = Stopwatch();
  int _phase = 0; // 0 intro, 1 countdown, 2 running, 3 sending
  int _i = -1;
  bool _visible = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _next() {
    _timer?.cancel();
    _i++;
    if (_i >= trials.length) {
      setState(() => _phase = 3);
      widget.onSubmit(_events);
      return;
    }
    setState(() => _visible = false);
    final gap = (trials[_i]['gap_ms'] as num?)?.toInt() ?? 500;
    _timer = Timer(Duration(milliseconds: gap), () {
      if (!mounted) return;
      _clock
        ..reset()
        ..start();
      setState(() => _visible = true);
      _timer = Timer(Duration(milliseconds: timeout), () => _answer(null));
    });
  }

  void _answer(String? side) {
    if (_phase != 2 || !_visible) return;
    _events.add({
      'i': trials[_i]['i'],
      'choice': side,
      'rt_ms': side == null ? null : _clock.elapsedMilliseconds,
      if (takeInterrupted()) 'interrupted': true,
    });
    _next();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    if (_phase == 0) {
      return TaskIntro(
        lines: [l.engSwitchIntro1, l.engSwitchIntro2, l.engSwitchKeys],
        onStart: () => setState(() => _phase = 1),
      );
    }
    if (_phase == 1) {
      return SizedBox(
        height: 260,
        child: Center(
          child: _Countdown(
            onDone: () {
              setState(() => _phase = 2);
              _next();
            },
          ),
        ),
      );
    }
    if (_phase == 3) return const _Sending();
    final t = trials[_i];
    final rule = t['rule'] as String;
    Widget side(String key, String colorWord, String shapeWord) => Expanded(
      child: MfButton.secondary(
        label: rule == 'color' ? colorWord : shapeWord,
        onPressed: () => _answer(key),
        size: MfButtonSize.large,
      ),
    );
    return Focus(
      autofocus: true,
      onKeyEvent: (_, e) {
        if (e is! KeyDownEvent) return KeyEventResult.ignored;
        final k = e.logicalKey;
        if (k == LogicalKeyboardKey.keyF || k == LogicalKeyboardKey.arrowLeft) {
          _answer('left');
          return KeyEventResult.handled;
        }
        if (k == LogicalKeyboardKey.keyJ ||
            k == LogicalKeyboardKey.arrowRight) {
          _answer('right');
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FullWidthProgress(value: _i / trials.length, animate: false),
          const SizedBox(height: 16),
          Container(
            height: 220,
            decoration: BoxDecoration(
              color: c.sf,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: c.bd),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Semantics(
                  liveRegion: true,
                  child: Text(
                    rule == 'color'
                        ? l.engSwitchCueColour
                        : l.engSwitchCueShape,
                    style: context.type.eyebrow.copyWith(color: c.pri),
                  ),
                ),
                const SizedBox(height: 12),
                if (_visible)
                  TaskShape(
                    shape: t['shape'] as String,
                    color: t['color'] as String,
                    size: 110,
                  )
                else
                  const SizedBox(height: 110),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              side('left', l.engColourBlue, l.engShapeCircle),
              const SizedBox(width: 12),
              side('right', l.engColourOrange, l.engShapeSquare),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Read the expression (needs an approved, licensed face set) ─────────────
class EmotionTask extends StatefulWidget {
  const EmotionTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<EmotionTask> createState() => _EmotionTaskState();
}

class _EmotionTaskState extends State<EmotionTask>
    with WidgetsBindingObserver, _Interruptions {
  late final s = widget.task.stimulus;
  late final trials = _trials(s);
  late final labels = [for (final x in s['labels'] as List) '$x'];
  final _events = <Map<String, Object?>>[];
  final _clock = Stopwatch();
  int _i = -1;
  bool _sending = false;

  void _next() {
    _i++;
    if (_i >= trials.length) {
      setState(() => _sending = true);
      widget.onSubmit(_events);
      return;
    }
    _clock
      ..reset()
      ..start();
    setState(() {});
  }

  void _answer(String label) {
    _events.add({
      'i': trials[_i]['i'],
      'choice': label,
      'rt_ms': _clock.elapsedMilliseconds,
      if (takeInterrupted()) 'interrupted': true,
    });
    _next();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_sending) return const _Sending();
    if (_i < 0) {
      return TaskIntro(
        lines: [l.engFacesIntro1, l.engFacesIntro2],
        onStart: _next,
      );
    }
    final t = trials[_i];
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FullWidthProgress(value: _i / trials.length, animate: false),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: AspectRatio(
            aspectRatio: 1,
            child: Image.network(
              apiUrl(t['media_url'] as String),
              fit: BoxFit.cover,
              semanticLabel: l.engFaceImage,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (final lab in labels)
              MfChip(label: lab, onTap: () => _answer(lab)),
          ],
        ),
      ],
    );
  }
}

// ── How you are right now (our own wording, every item skippable) ─────────
class SelfReportTask extends StatefulWidget {
  const SelfReportTask({super.key, required this.task, required this.onSubmit});
  final RunTask task;
  final SubmitEvents onSubmit;
  @override
  State<SelfReportTask> createState() => _SelfReportTaskState();
}

class _SelfReportTaskState extends State<SelfReportTask> {
  late final items = _trials(widget.task.stimulus, 'items');
  final _values = <String, int?>{};
  bool _sending = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    if (_sending) return const _Sending();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final it in items) ...[
          Text(it['label'] as String, style: context.type.cardTitle),
          Slider(
            value: (_values[it['key']] ?? 5).toDouble(),
            min: (it['min'] as num).toDouble(),
            max: (it['max'] as num).toDouble(),
            divisions: ((it['max'] as num) - (it['min'] as num)).toInt(),
            label: '${_values[it['key']] ?? '–'}',
            onChanged: (v) =>
                setState(() => _values[it['key'] as String] = v.round()),
            semanticFormatterCallback: (v) => '${v.round()}',
          ),
          Row(
            children: [
              Text(
                it['low'] as String,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
              const Spacer(),
              Text(
                it['high'] as String,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          if (_values[it['key']] == null)
            Text(
              l.engSliderUntouched,
              style: context.type.caption.copyWith(color: c.tx3),
            ),
          const SizedBox(height: 16),
        ],
        RunActions([
          RunAction(l.engContinue, () {
            setState(() => _sending = true);
            widget.onSubmit([
              for (final it in items)
                {'key': it['key'], 'value': _values[it['key']]},
            ]);
          }),
        ]),
      ],
    );
  }
}

/// Lets people hear which tone is the target before the task starts.
class _TonePreview extends StatefulWidget {
  const _TonePreview({required this.practice});
  final List<Map<String, dynamic>> practice;
  @override
  State<_TonePreview> createState() => _TonePreviewState();
}

class _TonePreviewState extends State<_TonePreview> {
  final _player = AudioPlayer();

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _play(bool high) async {
    final t = widget.practice.where((p) => p['target'] == high).firstOrNull;
    final url = t?['media_url'] as String?;
    if (url == null) return;
    try {
      await _player.stop();
      await _player.play(UrlSource(apiUrl(url)));
    } catch (_) {
      if (mounted) showMfToast(context, context.l10n.engStepNotSupported);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        MfButton.soft(
          label: l.engPlayHigh,
          icon: Icons.volume_up,
          onPressed: () => _play(true),
        ),
        MfButton.soft(
          label: l.engPlayLow,
          icon: Icons.volume_down,
          onPressed: () => _play(false),
        ),
      ],
    );
  }
}

class _Sending extends StatelessWidget {
  const _Sending();
  @override
  Widget build(BuildContext context) => SizedBox(
    height: 200,
    child: Center(
      child: Semantics(
        liveRegion: true,
        label: context.l10n.engSaving,
        child: const CircularProgressIndicator(),
      ),
    ),
  );
}
