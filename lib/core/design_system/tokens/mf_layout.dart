import 'package:flutter/material.dart';

/// Spacing scale: 4 · 8 · 12 · 16 · 20 · 24 · 32 · 40 · 48 · 64.
abstract final class MfSpace {
  static const double s4 = 4;
  static const double s6 = 6;
  static const double s8 = 8;
  static const double s12 = 12;
  static const double s16 = 16;
  static const double s20 = 20;
  static const double s24 = 24;
  static const double s32 = 32;
  static const double s40 = 40;
  static const double s48 = 48;
  static const double s64 = 64;

  static const gap4 = SizedBox(width: 4, height: 4);
  static const gap6 = SizedBox(width: 6, height: 6);
  static const gap8 = SizedBox(width: 8, height: 8);
  static const gap12 = SizedBox(width: 12, height: 12);
  static const gap16 = SizedBox(width: 16, height: 16);
  static const gap20 = SizedBox(width: 20, height: 20);
  static const gap24 = SizedBox(width: 24, height: 24);
  static const gap32 = SizedBox(width: 32, height: 32);
  static const gap48 = SizedBox(width: 48, height: 48);
}

/// Corner radii and what each is for.
abstract final class MfRadius {
  /// Dense controls, sidebar items, small buttons.
  static const double dense = 10;

  /// Buttons, fields, icon buttons, icon tiles.
  static const double control = 14;

  /// Option cards, large buttons.
  static const double option = 16;

  /// Cards.
  static const double card = 20;

  /// Modals.
  static const double modal = 24;

  /// Sheets (top corners).
  static const double sheet = 28;

  /// Chips, badges, pills.
  static const double pill = 999;

  /// Phone device frame on the canvas.
  static const double device = 40;

  static BorderRadius all(double r) => BorderRadius.circular(r);
}

/// Elevation levels. Light uses soft indigo-tinted drop shadows; dark swaps
/// them for an inner hairline plus a deeper drop shadow.
abstract final class MfShadows {
  static const _l1 = [
    BoxShadow(color: Color(0x0D171A2B), offset: Offset(0, 1), blurRadius: 2),
  ];
  static const _l2 = [
    BoxShadow(color: Color(0x0A171A2B), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x143730A3), offset: Offset(0, 8), blurRadius: 24),
  ];
  static const _l3 = [
    BoxShadow(color: Color(0x0D171A2B), offset: Offset(0, 2), blurRadius: 6),
    BoxShadow(color: Color(0x293730A3), offset: Offset(0, 24), blurRadius: 56),
  ];
  static const _d1 = <BoxShadow>[];
  static const _d2 = [
    BoxShadow(color: Color(0x59000000), offset: Offset(0, 10), blurRadius: 30),
  ];
  static const _d3 = [
    BoxShadow(color: Color(0x8C000000), offset: Offset(0, 24), blurRadius: 60),
  ];

  static List<BoxShadow> level1(Brightness b) =>
      b == Brightness.dark ? _d1 : _l1;
  static List<BoxShadow> level2(Brightness b) =>
      b == Brightness.dark ? _d2 : _l2;
  static List<BoxShadow> level3(Brightness b) =>
      b == Brightness.dark ? _d3 : _l3;

  /// The phone frame shadow from the canvas (.dev).
  static const device = [
    BoxShadow(color: Color(0x0F171A2B), offset: Offset(0, 2), blurRadius: 6),
    BoxShadow(color: Color(0x293730A3), offset: Offset(0, 24), blurRadius: 56),
  ];
}
