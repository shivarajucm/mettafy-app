import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Type scale from page 02 — Type, Space, Elevation.
/// Plus Jakarta Sans for display and headings, Inter for everything else.
/// Letter-spacing is converted from em to logical pixels.
@immutable
class MfType extends ThemeExtension<MfType> {
  const MfType._(this._color);

  final Color _color;

  factory MfType.of(Color text) => MfType._(text);

  /// Set by the app root for scripts other than Latin and Cyrillic
  /// (Devanagari, Arabic, Han…): tracking breaks joined scripts and tight
  /// leading clips tall vowel marks, so both relax. Glyphs come from the
  /// platform's fallback fonts (Noto on web and Android).
  static bool complexScript = false;

  static double _h(double line, double size) {
    final h = line / size;
    return complexScript && h < 1.4 ? 1.4 : h;
  }

  static double _ls(double em, double size) => complexScript ? 0 : em * size;

  static TextStyle _jakarta(
    double size,
    double line,
    FontWeight w,
    double em,
  ) => GoogleFonts.plusJakartaSans(
    fontSize: size,
    height: _h(line, size),
    fontWeight: w,
    letterSpacing: _ls(em, size),
  );

  static TextStyle _inter(
    double size,
    double line,
    FontWeight w, [
    double em = 0,
  ]) => GoogleFonts.inter(
    fontSize: size,
    height: _h(line, size),
    fontWeight: w,
    letterSpacing: _ls(em, size),
  );

  TextStyle _c(TextStyle s) => s.copyWith(color: _color);

  /// Display XL · Jakarta 700 · 56/60 · -3%
  TextStyle get d1 => _c(_jakarta(56, 60, FontWeight.w700, -.03));

  /// Display L · Jakarta 700 · 40/46 · -2.5%
  TextStyle get d2 => _c(_jakarta(40, 46, FontWeight.w700, -.025));

  /// Heading 1 · Jakarta 700 · 30/36 · -2%
  TextStyle get h1 => _c(_jakarta(30, 36, FontWeight.w700, -.02));

  /// Heading 2 · Jakarta 700 · 24/30 · -1.5%
  TextStyle get h2 => _c(_jakarta(24, 30, FontWeight.w700, -.015));

  /// Heading 3 · Jakarta 600 · 20/26 · -1%
  TextStyle get h3 => _c(_jakarta(20, 26, FontWeight.w600, -.01));

  /// Section title · Jakarta 600 · 17/24
  TextStyle get section => _c(_jakarta(17, 24, FontWeight.w600, -.005));

  /// Card title · Inter 600 · 15/20
  TextStyle get cardTitle => _c(_inter(15, 20, FontWeight.w600));

  /// Body large · Inter 400 · 17/26
  TextStyle get bodyLarge => _c(_inter(17, 26, FontWeight.w400));

  /// Body regular · Inter 400 · 15/22
  TextStyle get body => _c(_inter(15, 22, FontWeight.w400));

  /// Body small · Inter 400 · 13/19
  TextStyle get bodySmall => _c(_inter(13, 19, FontWeight.w400));

  /// Caption · Inter 400 · 12/16
  TextStyle get caption => _c(_inter(12, 16, FontWeight.w400));

  /// Eyebrow · Inter 600 · 11/14 · +8% · uppercase (apply .toUpperCase()).
  TextStyle get eyebrow => _c(_inter(11, 14, FontWeight.w600, .08));

  /// Button label · Inter 600 · 15/20
  TextStyle get button => _c(_inter(15, 20, FontWeight.w600));

  /// Form label · Inter 500 · 13/18
  TextStyle get label => _c(_inter(13, 18, FontWeight.w500));

  /// Navigation label · Inter 500 · 11/14
  TextStyle get nav => _c(_inter(11, 14, FontWeight.w500));

  /// Metric · Jakarta 600 · 34/38 · tabular
  TextStyle get metric => _c(
    _jakarta(
      34,
      38,
      FontWeight.w600,
      -.02,
    ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
  );

  /// Brand wordmark · Jakarta 700 · 22 · -3.5%
  TextStyle get wordmark => _c(_jakarta(22, 22, FontWeight.w700, -.035));

  /// Monospace for code / IDs.
  TextStyle get mono =>
      _c(GoogleFonts.jetBrainsMono(fontSize: 12, height: 19 / 12));

  @override
  MfType copyWith({Color? color}) => MfType._(color ?? _color);

  @override
  MfType lerp(ThemeExtension<MfType>? other, double t) {
    if (other is! MfType) return this;
    return MfType._(Color.lerp(_color, other._color, t)!);
  }

  /// Material TextTheme so stock widgets pick up the same faces.
  TextTheme toTextTheme() => TextTheme(
    displayLarge: d1,
    displayMedium: d2,
    displaySmall: h1,
    headlineLarge: h1,
    headlineMedium: h2,
    headlineSmall: h3,
    titleLarge: h3,
    titleMedium: section,
    titleSmall: cardTitle,
    bodyLarge: bodyLarge,
    bodyMedium: body,
    bodySmall: bodySmall,
    labelLarge: button,
    labelMedium: label,
    labelSmall: caption,
  );
}

extension MfTextStyleX on TextStyle {
  TextStyle get w5 => copyWith(fontWeight: FontWeight.w500);
  TextStyle get w6 => copyWith(fontWeight: FontWeight.w600);
  TextStyle get w7 => copyWith(fontWeight: FontWeight.w700);
  TextStyle get tabular =>
      copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
  TextStyle tint(Color c) => copyWith(color: c);
}
