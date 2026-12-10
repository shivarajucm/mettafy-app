import 'package:flutter/widgets.dart';

/// Motion tokens from page 16 — "Motion that settles, never startles".
///
/// Three jobs only: confirm a touch, show where something went, and slow the
/// pace during practice. Never bounce on navigation, never shake or flash a
/// screening result, nothing moves while someone reads a result.
abstract final class MfMotion {
  /// Press, tick, icon change (120–160).
  static const micro = Duration(milliseconds: 140);

  /// Selection, toggle, focus, tab change (180–240).
  static const component = Duration(milliseconds: 200);

  /// Push, pop, step change (250–320).
  static const screen = Duration(milliseconds: 280);

  /// Modal / bottom sheet in.
  static const sheetIn = Duration(milliseconds: 280);

  /// Modal / bottom sheet out.
  static const sheetOut = Duration(milliseconds: 220);

  /// Progress ring, charts drawing in.
  static const chart = Duration(milliseconds: 700);

  /// Staggered rise of content groups.
  static const rise = Duration(milliseconds: 700);
  static const stagger = Duration(milliseconds: 60);

  /// Skeleton shimmer loop.
  static const shimmer = Duration(milliseconds: 1400);

  /// Typing indicator loop.
  static const typing = Duration(milliseconds: 1200);

  /// Orb inner drift / listening pulse / speaking pulse.
  static const orbDrift = Duration(seconds: 8);
  static const orbThink = Duration(milliseconds: 2200);
  static const orbListen = Duration(milliseconds: 1600);
  static const orbSpeak = Duration(milliseconds: 900);
  static const halo = Duration(milliseconds: 1800);

  /// Reduced-motion replacement for slides and scales.
  static const reducedFade = Duration(milliseconds: 100);

  /// cubic-bezier(.65,0,.35,1) — standard in/out.
  static const standard = Cubic(.65, 0, .35, 1);

  /// cubic-bezier(.33,1,.68,1) — entering.
  static const enter = Cubic(.33, 1, .68, 1);

  /// cubic-bezier(.32,0,.67,0) — exiting.
  static const exit = Cubic(.32, 0, .67, 0);
}

extension MfReducedMotion on BuildContext {
  /// True when the OS asks for reduced motion. Loops stop; slides and scales
  /// become 100 ms cross-fades; breathing keeps its timing through text.
  bool get reduceMotion => MediaQuery.maybeDisableAnimationsOf(this) ?? false;

  Duration motion(Duration d) => reduceMotion ? MfMotion.reducedFade : d;
}
