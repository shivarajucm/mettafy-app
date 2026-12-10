import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../billing/presentation/pro_benefits.dart';
import '../../../core/i18n/i18n.dart';
import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../shared/models/models.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/wellness_catalog.dart';
import '../data/wellness_state.dart';
import 'shared/immersive.dart';

/// Route `/session/:id` · immersive player on every size.
///
/// Video sessions (yoga) use the night ground with a 4:5 video frame, pose
/// count, captions and a chair version (MOB / Yoga / Player). Audio sessions
/// use the practice gradient with a slow ambient light, stage text,
/// transcript, background sound and a sleep timer (MOB / Meditation / Audio
/// Player). Sleep sessions stay completely still apart from the scrubber.
class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => ImmersiveGate(
    id: id,
    child: _Player(id: id),
  );
}

class _Player extends ConsumerStatefulWidget {
  const _Player({required this.id});

  final String id;

  @override
  ConsumerState<_Player> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends ConsumerState<_Player>
    with SingleTickerProviderStateMixin {
  static const _tick = Duration(milliseconds: 250);
  static const _speeds = [0.75, 1.0, 1.25];

  Timer? _timer;
  Duration _pos = Duration.zero;
  bool _playing = true;
  double _speed = 1;
  bool _captions = true;
  bool _chair = false;
  bool _sound = true;
  bool _transcriptPanel = false;
  int? _sleepTimer;
  bool _leaving = false;

  late final AnimationController _light = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );

  Activity get _a => ref.read(activityProvider(widget.id));
  Duration get _total => Duration(minutes: _a.minutes);
  bool get _video => _a.formats.contains(ActivityFormat.video);

  /// Wind-down and sleep sessions: nothing attention-seeking moves.
  bool get _quiet =>
      _a.category == ActivityCategory.sleep ||
      _a.id == 'body-scan-sleep' ||
      ref.read(windDownActiveProvider);

  @override
  void initState() {
    super.initState();
    _chair = _a.chairFriendly && _a.category != ActivityCategory.yoga;
    _timer = Timer.periodic(_tick, (_) => _advance());
    // Opens a practice session (after this frame: providers can't change
    // while the tree builds). Never blocks the practice.
    Future.microtask(() async {
      if (!mounted) return;
      if (_a.locked) {
        // Opened by a link on the free plan: explain, then go back.
        await showProSheet(context, ProFeature.library);
        if (mounted && Navigator.of(context).canPop()) {
          Navigator.of(context).pop();
        }
        return;
      }
      ref.read(sessionTrackerProvider.notifier).start(widget.id);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncLight();
  }

  void _syncLight() {
    if (_playing && !_quiet && !context.reduceMotion && !_video) {
      if (!_light.isAnimating) _light.repeat(reverse: true);
    } else {
      _light.stop();
    }
  }

  void _advance() {
    if (!_playing || !mounted) return;
    final next = _pos + _tick * _speed;
    if (next >= _total) {
      _finish(completed: true);
      return;
    }
    if (_sleepTimer != null &&
        next.inSeconds >= _sleepTimer! * 60 &&
        _pos.inSeconds < _sleepTimer! * 60) {
      setState(() {
        _pos = next;
        _playing = false;
      });
      _syncLight();
      return;
    }
    setState(() => _pos = next);
  }

  void _seek(Duration d) => setState(
    () => _pos = Duration(
      milliseconds: d.inMilliseconds.clamp(0, _total.inMilliseconds - 1000),
    ),
  );

  void _togglePlay() {
    setState(() => _playing = !_playing);
    _syncLight();
  }

  void _finish({required bool completed}) {
    if (_leaving) return;
    _leaving = true;
    _timer?.cancel();
    ref
        .read(lastSessionProvider.notifier)
        .set(
          SessionOutcome(
            activityId: widget.id,
            elapsed: completed ? _total : _pos,
            completed: completed,
          ),
        );
    context.go(Routes.sessionDone(widget.id));
  }

  @override
  void dispose() {
    _timer?.cancel();
    _light.dispose();
    super.dispose();
  }

  // ── Stage maths ──────────────────────────────────────────────────────────
  List<SessionStage> get _stages => stagesFor(_a);

  int get _stage {
    final n = _stages.length;
    if (_total.inMilliseconds == 0) return 0;
    return (_pos.inMilliseconds / _total.inMilliseconds * n).floor().clamp(
      0,
      n - 1,
    );
  }

  Duration _stageStart(int i) => Duration(
    milliseconds: (_total.inMilliseconds * i / _stages.length).round(),
  );

  void _nextStage() {
    if (_stage >= _stages.length - 1) {
      _finish(completed: true);
    } else {
      _seek(_stageStart(_stage + 1));
    }
  }

  void _cycleSpeed() {
    final i = _speeds.indexOf(_speed);
    setState(() => _speed = _speeds[(i + 1) % _speeds.length]);
  }

  String get _speedLabel =>
      '${_speed == _speed.roundToDouble() ? _speed.toStringAsFixed(0) : _speed.toString()}×';

  // ── Sheets ──────────────────────────────────────────────────────────────
  Future<void> _openTranscript() async {
    if (context.isWide) {
      setState(() => _transcriptPanel = !_transcriptPanel);
      return;
    }
    await showMfSheet<void>(
      context,
      title: context.l10n.wellTranscript,
      scrollable: true,
      builder: (ctx) => _Transcript(
        stages: _stages,
        current: _stage,
        startOf: _stageStart,
        onDark: false,
        onSeek: (d) {
          Navigator.pop(ctx);
          _seek(d);
        },
      ),
    );
  }

  Future<void> _openSleepTimer() => showMfSheet<void>(
    context,
    title: context.l10n.wellSleepTimer,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final m in [null, 5, 10])
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: MfOption(
              label: m == null
                  ? ctx.l10n.wellSleepTimerOff
                  : ctx.l10n.wellPauseAfter(m),
              mark: MfOptionMark.radio,
              selected: _sleepTimer == m,
              onTap: () {
                setState(() => _sleepTimer = m);
                Navigator.pop(ctx);
              },
            ),
          ),
      ],
    ),
  );

  // ── Build ───────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final a = ref.watch(activityProvider(widget.id));
    final stages = _stages;
    final stage = stages[_stage];
    final wide = context.isWide;
    final l = context.l10n;

    final topBar = _video
        ? ImmersiveTopBar(
            title: a.title,
            leadingIcon: Symbols.close,
            leadingLabel: l.wellCloseSession,
            onLeading: () => _finish(completed: false),
            trailing: MfIconButton(
              icon: Symbols.closed_caption,
              fill: _captions,
              color: Colors.white,
              label: _captions ? l.wellCaptionsOn : l.wellCaptionsOff,
              onPressed: () => setState(() => _captions = !_captions),
            ),
          )
        : ImmersiveTopBar(
            title: a.title,
            leadingIcon: Symbols.expand_more,
            leadingLabel: l.wellClosePlayer,
            onLeading: () => _finish(completed: false),
            trailing: MfIconButton(
              icon: Symbols.timer,
              fill: _sleepTimer != null,
              color: Colors.white,
              label: _sleepTimer == null
                  ? l.wellSleepTimer
                  : l.wellSleepTimerSet(_sleepTimer!),
              onPressed: _openSleepTimer,
            ),
          );

    final stageText = AnimatedSwitcher(
      duration: _quiet
          ? Duration.zero
          : context.motion(const Duration(milliseconds: 600)),
      switchInCurve: MfMotion.standard,
      child: Semantics(
        key: ValueKey(_stage),
        liveRegion: true,
        child: Column(
          children: [
            Text(
              (_video
                      ? l.wellPoseOf(_stage + 1, stages.length)
                      : l.wellStageOf(_stage + 1, stages.length))
                  .toUpperCase(),
              textAlign: TextAlign.center,
              style: context.type.eyebrow.copyWith(color: Imm.fg2),
            ),
            const SizedBox(height: 4),
            Text(
              stage.title,
              textAlign: TextAlign.center,
              style: context.type.h2.copyWith(color: Colors.white),
            ),
            if (!_video || !_captions) ...[
              const SizedBox(height: 4),
              Text(
                _chair && _video ? l.wellSeated(stage.line) : stage.line,
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(color: Imm.fg2),
              ),
            ],
          ],
        ),
      ),
    );

    final controls = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MfIconButton(
          icon: Symbols.replay_10,
          label: l.wellBack10,
          color: Colors.white,
          iconSize: 28,
          size: 48,
          onPressed: () => _seek(_pos - const Duration(seconds: 10)),
        ),
        const SizedBox(width: 24),
        PlayPauseButton(playing: _playing, onTap: _togglePlay),
        const SizedBox(width: 24),
        MfIconButton(
          icon: Symbols.forward_10,
          label: l.wellForward10,
          color: Colors.white,
          iconSize: 28,
          size: 48,
          onPressed: () => _seek(_pos + const Duration(seconds: 10)),
        ),
      ],
    );

    final extras = Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        if (_video) ...[
          if (a.chairFriendly)
            GlassButton(
              label: _chair ? l.wellStandingVersion : l.wellChairVersion,
              icon: Symbols.chair,
              selected: _chair,
              semanticLabel: l.wellChairVersion,
              onPressed: () => setState(() => _chair = !_chair),
            ),
          GlassButton(
            label: _stage >= stages.length - 1 ? l.wellFinish : l.wellNextPose,
            icon: Symbols.skip_next,
            onPressed: _nextStage,
          ),
        ] else ...[
          GlassButton(
            label: l.wellTranscript,
            icon: Symbols.subject,
            selected: wide ? _transcriptPanel : null,
            onPressed: _openTranscript,
          ),
          GlassButton(
            label: l.wellBackgroundSound,
            icon: _sound ? Symbols.volume_up : Symbols.volume_off,
            selected: _sound,
            semanticLabel: _sound
                ? l.wellBackgroundSoundOn
                : l.wellBackgroundSoundOff,
            onPressed: () => setState(() => _sound = !_sound),
          ),
        ],
        GlassButton(
          label: _speedLabel,
          icon: Symbols.speed,
          semanticLabel: l.wellPlaybackSpeed(_speedLabel),
          onPressed: _cycleSpeed,
        ),
      ],
    );

    final stopNote = MfPressable(
      onTap: () => showStopInfoSheet(
        context,
        body: a.stopIf,
        onStop: () => _finish(completed: false),
      ),
      pressScale: 1,
      semanticLabel: l.wellSafetyWhenStop,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${l.wellPainDizziness} '),
              TextSpan(
                text: l.wellStopAnyTime,
                style: const TextStyle(
                  decoration: TextDecoration.underline,
                  decorationColor: Colors.white,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          textAlign: TextAlign.center,
          style: context.type.caption.copyWith(color: Imm.fg2),
        ),
      ),
    );

    Widget visual(double maxH) => _video
        ? _VideoFrame(
            activity: a,
            caption: _captions
                ? (_chair ? l.wellSeated(stage.line) : stage.line)
                : null,
            chair: _chair,
            maxHeight: maxH,
          )
        : _AmbientLight(controller: _light, size: maxH.clamp(160, 232));

    final main = LayoutBuilder(
      builder: (context, box) {
        final compact = box.maxHeight < 620;
        final children = <Widget>[
          topBar,
          if (compact)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Center(child: visual(200)),
            )
          else
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
                child: LayoutBuilder(
                  builder: (context, b) => Center(child: visual(b.maxHeight)),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                stageText,
                const SizedBox(height: 20),
                MfScrubber(position: _pos, duration: _total, onSeek: _seek),
                const SizedBox(height: 12),
                controls,
                const SizedBox(height: 16),
                extras,
                stopNote,
              ],
            ),
          ),
        ];
        final col = Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        );
        return compact ? SingleChildScrollView(child: col) : col;
      },
    );

    final body = SafeArea(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: main),
          if (wide && _transcriptPanel && !_video)
            Container(
              width: MfBreakpoints.rightPanelMin,
              margin: const EdgeInsetsDirectional.fromSTEB(0, 16, 16, 16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(MfRadius.card),
                border: Border.all(color: Colors.white.withValues(alpha: .18)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          header: true,
                          child: Text(
                            l.wellTranscript,
                            style: context.type.section.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      MfIconButton(
                        icon: Symbols.close,
                        label: l.wellHideTranscript,
                        color: Colors.white,
                        onPressed: () =>
                            setState(() => _transcriptPanel = false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    child: SingleChildScrollView(
                      child: _Transcript(
                        stages: stages,
                        current: _stage,
                        startOf: _stageStart,
                        onDark: true,
                        onSeek: _seek,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: MfColors.midnight,
      body: DefaultTextStyle.merge(
        style: const TextStyle(color: Colors.white),
        child: _video
            ? DecoratedBox(
                decoration: const BoxDecoration(gradient: MfGradients.night),
                child: body,
              )
            : MfArtPanel(
                art: a.art,
                image: a.cover,
                imageShade: .62,
                imageBlur: 16,
                imageScrim: MfImageScrim.none,
                animate: !_quiet,
                padding: EdgeInsets.zero,
                child: body,
              ),
      ),
    );
  }
}

/// The video frame. Real playback plugs in here; until then it shows the
/// session cover with captions laid over the bottom edge.
class _VideoFrame extends StatelessWidget {
  const _VideoFrame({
    required this.activity,
    required this.caption,
    required this.chair,
    required this.maxHeight,
  });

  final Activity activity;
  final String? caption;
  final bool chair;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight.clamp(160, 420)),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Semantics(
          label: chair
              ? context.l10n.wellVideoChairSemantic(activity.title)
              : context.l10n.wellVideoSemantic(activity.title),
          image: true,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Stack(
              fit: StackFit.expand,
              children: [
                MfArtPanel(
                  art: activity.art,
                  image: activity.cover,
                  imageScrim: MfImageScrim.none,
                  animate: false,
                  // The picture already shows the practice; the icon is for
                  // the plain gradient.
                  child: activity.cover != null
                      ? null
                      : Center(
                          child: MfIcon(
                            chair ? Symbols.chair : activity.icon,
                            size: 64,
                            color: Colors.white.withValues(alpha: .9),
                          ),
                        ),
                ),
                if (chair)
                  PositionedDirectional(
                    top: 12,
                    start: 12,
                    child: MfBadge(
                      context.l10n.wellChairVersion,
                      onImage: true,
                    ),
                  ),
                if (caption != null)
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: MfColors.midnight.withValues(alpha: .72),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        caption!,
                        textAlign: TextAlign.center,
                        style: context.type.bodySmall.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Meditation light: scale 1 → 1.06 over 6 s while audio plays. Still under
/// reduced motion, when paused, and in sleep sessions.
class _AmbientLight extends StatelessWidget {
  const _AmbientLight({required this.controller, required this.size});
  final AnimationController controller;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: AnimatedBuilder(
      animation: controller,
      builder: (context, child) => Transform.scale(
        scale: 1 + .06 * MfMotion.standard.transform(controller.value),
        child: child,
      ),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              Colors.white.withValues(alpha: .62),
              Colors.white.withValues(alpha: .2),
              Colors.white.withValues(alpha: 0),
            ],
            stops: const [0, .46, .7],
          ),
        ),
      ),
    ),
  );
}

/// Transcript lines with their start times; the current one is bold.
class _Transcript extends StatelessWidget {
  const _Transcript({
    required this.stages,
    required this.current,
    required this.startOf,
    required this.onSeek,
    required this.onDark,
  });

  final List<SessionStage> stages;
  final int current;
  final Duration Function(int) startOf;
  final ValueChanged<Duration> onSeek;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fg = onDark ? Colors.white : c.tx;
    final fg2 = onDark ? Colors.white.withValues(alpha: .72) : c.tx2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < stages.length; i++)
          MfPressable(
            onTap: () => onSeek(startOf(i)),
            pressScale: 1,
            semanticLabel: context.l10n.wellTranscriptLineSemantic(
              ImmersiveProgress.fmt(startOf(i)),
              stages[i].title,
              stages[i].line,
            ),
            selected: i == current,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 48,
                    child: Text(
                      ImmersiveProgress.fmt(startOf(i)),
                      style: context.type.caption.copyWith(color: fg2).tabular,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stages[i].title,
                          style: context.type.cardTitle.copyWith(color: fg),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stages[i].line,
                          style: context.type.bodySmall.copyWith(
                            color: i == current ? fg : fg2,
                            fontWeight: i == current
                                ? FontWeight.w500
                                : FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
