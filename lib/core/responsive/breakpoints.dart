import 'package:flutter/widgets.dart';

/// Adaptive layout rules from page 19 — Flutter handoff.
///
///  * under 700 px  → phone: bottom NavigationBar, single column, bottom sheets
///  * 700 – 1099 px → tablet: 72 px rail, two-column grid, side panels
///  * 1100 px +     → desktop: 256 px sidebar, three-column grid, right panel
enum MfSize { phone, tablet, desktop }

abstract final class MfBreakpoints {
  static const double tablet = 700;
  static const double desktop = 1100;

  /// Content never stretches past this (1320 on very wide screens).
  static const double contentMax = 1200;
  static const double contentMaxWide = 1320;
  static const double wide = 1880;

  static const double sidebar = 256;
  static const double rail = 72;
  static const double rightPanelMin = 320;
  static const double rightPanelMax = 360;

  /// Cards have a 300 px minimum; the grid decides its own column count.
  static const double cardMin = 300;

  static MfSize of(double width) {
    if (width >= desktop) return MfSize.desktop;
    if (width >= tablet) return MfSize.tablet;
    return MfSize.phone;
  }

  /// Page margins per size: phone 20, tablet 24, desktop 32.
  static double margin(MfSize s) => switch (s) {
    MfSize.phone => 20,
    MfSize.tablet => 24,
    MfSize.desktop => 32,
  };

  /// Grid gutter per size: phone 12, tablet 16, desktop 24.
  static double gutter(MfSize s) => switch (s) {
    MfSize.phone => 12,
    MfSize.tablet => 16,
    MfSize.desktop => 24,
  };
}

extension MfSizeContext on BuildContext {
  MfSize get mfSize => MfBreakpoints.of(MediaQuery.sizeOf(this).width);
  bool get isPhone => mfSize == MfSize.phone;
  bool get isTablet => mfSize == MfSize.tablet;
  bool get isDesktop => mfSize == MfSize.desktop;

  /// Tablet or desktop — anything that gets the "web" layouts.
  bool get isWide => mfSize != MfSize.phone;
}
