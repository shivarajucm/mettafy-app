import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/onboarding_repository.dart';
import '../../../core/i18n/i18n.dart';

/// Route `/` · brand mark on a soft violet glow, then Welcome.
/// Under reduced motion the mark appears without the fade and scale.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer ??= Timer(
      context.reduceMotion
          ? const Duration(milliseconds: 900)
          : const Duration(milliseconds: 1600),
      _leave,
    );
  }

  void _leave() {
    if (!mounted) return;
    // A session restored at start-up goes straight to its home.
    context.go(ref.read(restoredSessionRouteProvider) ?? Routes.welcome);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final reduce = context.reduceMotion;
    final mark = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const MfMark(size: 72),
        const SizedBox(height: 16),
        const ExcludeSemantics(child: MfWordmark(size: 28)),
        const SizedBox(height: 8),
        Text(
          context.l10n.onbTagline,
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
      ],
    );

    return Material(
      color: c.bg,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: const Alignment(0, -.2),
            radius: .8,
            colors: [c.vio.withValues(alpha: .22), c.vio.withValues(alpha: 0)],
          ),
        ),
        child: Center(
          child: Semantics(
            label: context.l10n.onbSplashOpening,
            liveRegion: true,
            child: reduce
                ? mark
                : TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: MfMotion.rise,
                    curve: MfMotion.enter,
                    builder: (context, v, child) => Opacity(
                      opacity: v,
                      child: Transform.scale(
                        scale: .96 + .04 * v,
                        child: child,
                      ),
                    ),
                    child: mark,
                  ),
          ),
        ),
      ),
    );
  }
}
