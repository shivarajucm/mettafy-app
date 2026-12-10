import 'package:flutter/material.dart';

import '../tokens/mf_colors.dart';
import '../tokens/mf_gradients.dart';
import '../tokens/mf_layout.dart';
import '../tokens/mf_typography.dart';

/// Short, token-named access from any widget:
///   `context.mf.pri`, `context.type.h2`, `context.isDark`.
extension MfContext on BuildContext {
  MfColors get mf => Theme.of(this).extension<MfColors>()!;
  MfType get type => Theme.of(this).extension<MfType>()!;
  Brightness get brightness => Theme.of(this).brightness;
  bool get isDark => brightness == Brightness.dark;

  /// True when the app reads right to left (Urdu, Arabic).
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  List<BoxShadow> get sh1 => MfShadows.level1(brightness);
  List<BoxShadow> get sh2 => MfShadows.level2(brightness);
  List<BoxShadow> get sh3 => MfShadows.level3(brightness);

  LinearGradient get wellGradient => MfGradients.well(brightness);
}
