import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/wellness_catalog.dart';
import '../data/wellness_state.dart';
import 'shared/immersive.dart';

/// Route `/breathe/:id` · MOB / Breathing / Guided Session.
///
/// The circle grows on the in-breath and shrinks on the out-breath. Phase
/// text and a count always carry the timing, so the exercise still works
/// with reduced motion (the circle then stays still). Pace is adjustable,
/// there is never any holding, and stopping is one tap away.
class BreathingSessionScreen extends StatelessWidget {
  const BreathingSessionScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => ImmersiveGate(
    id: id,
    child: _BreathingSession(id: id),
  );
}

class _BreathingSession extends ConsumerStatefulWidget {
  const _BreathingSession({required this.id});

  final String id;

  @override
  ConsumerState<_BreathingSession> createState() =>
      _BreathingSessionScreenState();
}

class _BreathingSessionScreenState extends ConsumerState<_BreathingSession> {
  late int _inhale;
  late int _exhale;
  bool _running = true;
  Duration _elapsed = Duration.zero;
  BreathPhase _phase = BreathPhase.inhale;
  int _count = 0;
  Timer? _timer;
  bool _leaving = false;

  Duration get _total =>
      Duration(minutes: ref.read(activityProvider(widget.id)).minutes);

  @override
  void initState() {
    super.initState();
    final p = breathPatternFor(widget.id);
    _inhale = p.inhale;
    _exhale = p.exhale;
    _count = _inhale;
    Future.microtask(() {
      if (mounted) ref.read(sessionTrackerProvider.notifier).start(widget.id);
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!_running || !mounted) return;
      final next = _elapsed + const Duration(seconds: 1);
      if (next >= _total) {
        _finish(completed: true);
      } else {
        setState(() => _elapsed = next);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _pace(int delta) {
    final i = _inhale + delta;
    final e = _exhale + delta;
    if (i < 3 || i > 8) return;
    setState(() {
      _inhale = i;
      _exhale = e;
      _phase = BreathPhase.inhale;
      _count = i;
    });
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
            elapsed: completed ? _total : _elapsed,
            completed: completed,
          ),
        );
    context.go(Routes.sessionDone(widget.id));
  }

  String get _phaseLabel => switch (_phase) {
    BreathPhase.inhale => context.l10n.wellBreatheIn,
    BreathPhase.exhale => context.l10n.wellBreatheOut,
    _ => context.l10n.wellBreatheRest,
  };

  @override
  Widget build(BuildContext context) {
    final a = ref.watch(activityProvider(widget.id));
    final reduce = context.reduceMotion;
    final l = context.l10n;
    final paceLabel = l.wellBreathPattern(_inhale, _exhale);

    final circle = LayoutBuilder(
      builder: (context, box) {
        final size = box.maxHeight.isFinite
            ? box.maxHeight.clamp(180.0, 248.0)
            : 248.0;
        return Stack(
          alignment: Alignment.center,
          children: [
            MfBreathCircle(
              size: size,
              inhale: _inhale,
              exhale: _exhale,
              running: _running,
              onPhase: (p, s) {
                if (!mounted) return;
                if (p != _phase || s != _count) {
                  setState(() {
                    _phase = p;
                    _count = s;
                  });
                }
              },
            ),
            Semantics(
              liveRegion: true,
              label: _running ? _phaseLabel : l.wellPaused,
              child: ExcludeSemantics(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _running ? _phaseLabel : l.wellPaused,
                      style: context.type.section.copyWith(color: Colors.white),
                    ),
                    if (_running)
                      Text(
                        '$_count',
                        style: (reduce ? context.type.d2 : context.type.h2)
                            .copyWith(color: Colors.white)
                            .tabular,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );

    final paceRow = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _RoundGlass(
          icon: Symbols.remove,
          label: l.wellSlower,
          onPressed: _inhale < 8 ? () => _pace(1) : null,
        ),
        const SizedBox(width: 16),
        SizedBox(
          width: 150,
          child: Semantics(
            label: l.wellPaceSemantic(_inhale, _exhale),
            child: ExcludeSemantics(
              child: Column(
                children: [
                  Text(
                    paceLabel,
                    style: context.type.section
                        .copyWith(color: Colors.white)
                        .tabular,
                  ),
                  Text(
                    l.wellYourPace,
                    style: context.type.caption.copyWith(color: Imm.fg2),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        _RoundGlass(
          icon: Symbols.add,
          label: l.wellFaster,
          onPressed: _inhale > 3 ? () => _pace(-1) : null,
        ),
      ],
    );

    final bottom = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        paceRow,
        const SizedBox(height: 20),
        ImmersiveProgress(position: _elapsed, total: _total),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: MfButton(
                label: _running ? l.wellPause : l.wellResume,
                icon: _running ? Symbols.pause : Symbols.play_arrow,
                variant: MfButtonVariant.glass,
                expand: true,
                onPressed: () => setState(() => _running = !_running),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MfButton(
                label: l.wellFinish,
                variant: MfButtonVariant.onImage,
                expand: true,
                onPressed: () => _finish(completed: true),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              '${l.wellLightHeaded} ',
              textAlign: TextAlign.center,
              style: context.type.caption.copyWith(color: Imm.fg2),
            ),
            MfPressable(
              onTap: () {
                _timer?.cancel();
                _leaving = true;
                // Stopping here is never a failure; close this session first.
                ref
                    .read(sessionTrackerProvider.notifier)
                    .finish(seconds: _elapsed.inSeconds, completed: false);
                context.pushReplacement(Routes.player(groundingId));
              },
              pressScale: 1,
              semanticLabel: l.wellTryGrounding,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  l.wellTryGrounding,
                  style: context.type.caption.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );

    return Scaffold(
      backgroundColor: MfColors.midnight,
      body: MfArtPanel(
        art: a.art,
        animate: false,
        padding: EdgeInsets.zero,
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: LayoutBuilder(
                builder: (context, box) {
                  final compact = box.maxHeight < 600;
                  final content = Column(
                    mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ImmersiveTopBar(
                        title: a.title,
                        leadingIcon: Symbols.close,
                        leadingLabel: l.wellStopAndClose,
                        onLeading: () => _finish(completed: false),
                        trailing: MfIconButton(
                          icon: Symbols.info,
                          label: l.wellSafetyInfo,
                          color: Colors.white,
                          onPressed: () => showStopInfoSheet(
                            context,
                            body: l.wellBreathStopInfo,
                            onStop: () => _finish(completed: false),
                          ),
                        ),
                      ),
                      if (compact)
                        const SizedBox(height: 8)
                      else
                        const Spacer(),
                      SizedBox(height: compact ? 200 : 248, child: circle),
                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Text(
                          reduce
                              ? l.wellBreathHowReduced(
                                  l.wellBreatheIn,
                                  l.wellBreatheOut,
                                )
                              : l.wellBreathHow,
                          textAlign: TextAlign.center,
                          style: context.type.body.copyWith(color: Imm.fg2),
                        ),
                      ),
                      if (compact)
                        const SizedBox(height: 24)
                      else
                        const Spacer(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                        child: bottom,
                      ),
                    ],
                  );
                  return compact
                      ? SingleChildScrollView(child: content)
                      : content;
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 44 px round glass control with a thin white outline (pace − / +).
class _RoundGlass extends StatelessWidget {
  const _RoundGlass({required this.icon, required this.label, this.onPressed});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: Imm.line),
    ),
    child: Opacity(
      opacity: onPressed == null ? .4 : 1,
      child: MfIconButton(
        icon: icon,
        label: label,
        color: Colors.white,
        onPressed: onPressed,
      ),
    ),
  );
}
