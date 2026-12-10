import 'package:flutter/material.dart';

/// Gradient tokens. Each one has exactly one job (page 00 — Brand):
/// brand = structure and action, ai = the companion and nothing else,
/// med / sleep / breath = practice players, well = soft panels.
abstract final class MfGradients {
  // CSS 135deg → top-left to bottom-right.
  static const _a135b = Alignment.topLeft;
  static const _a135e = Alignment.bottomRight;
  // CSS 160deg → mostly downward, drifting right.
  static const _a160b = Alignment(-0.36, -1);
  static const _a160e = Alignment(0.36, 1);

  static const brand = LinearGradient(
    begin: _a135b,
    end: _a135e,
    colors: [Color(0xFF3730A3), Color(0xFF5146E5), Color(0xFF8065EF)],
    stops: [0, .55, 1],
  );

  static const ai = LinearGradient(
    begin: _a135b,
    end: _a135e,
    colors: [Color(0xFF4D3BCB), Color(0xFF8668F4), Color(0xFF57C9EA)],
    stops: [0, .55, 1],
  );

  static const meditation = LinearGradient(
    begin: _a160b,
    end: _a160e,
    colors: [Color(0xFF25205C), Color(0xFF5444A7), Color(0xFF9B85E9)],
    stops: [0, .6, 1],
  );

  static const sleep = LinearGradient(
    begin: _a160b,
    end: _a160e,
    colors: [Color(0xFF111B3A), Color(0xFF253B6A), Color(0xFF625A9C)],
    stops: [0, .6, 1],
  );

  static const breath = LinearGradient(
    begin: _a160b,
    end: _a160e,
    colors: [Color(0xFF20265E), Color(0xFF5146E5), Color(0xFF56C8E5)],
    stops: [0, .6, 1],
  );

  static const wellLight = LinearGradient(
    begin: _a160b,
    end: _a160e,
    colors: [Color(0xFFF0EDFF), Color(0xFFE7F5FC), Color(0xFFFFFFFF)],
    stops: [0, .6, 1],
  );

  static const wellDark = LinearGradient(
    begin: _a160b,
    end: _a160e,
    colors: [Color(0xFF151C32), Color(0xFF29264A), Color(0xFF223B58)],
    stops: [0, .6, 1],
  );

  static LinearGradient well(Brightness b) =>
      b == Brightness.dark ? wellDark : wellLight;

  /// Night ground used by wind-down and sleep screens (.g-night).
  static const night = RadialGradient(
    center: Alignment(0.64, -1),
    radius: 1.04,
    colors: [Color(0x668065EF), Color(0x008065EF)],
  );

  /// Bottom-weighted darkening used on top of practice gradients so white
  /// text keeps 4.5:1 contrast (.g-med, .g-sleep, .g-breath).
  static const legibility = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x000D1224), Color(0x800D1224)],
    stops: [.35, 1],
  );

  /// Over pictures: pale images need more than [legibility] for white text.
  static const photoBottom = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x0014112E), Color(0x9914112E), Color(0xC714112E)],
    stops: [.3, .78, 1],
  );

  /// Over pictures with text on the left (banners).
  static const photoLeft = LinearGradient(
    // Directional: darkest on the reading-start side (right in Urdu/Arabic).
    begin: AlignmentDirectional.centerStart,
    end: AlignmentDirectional.centerEnd,
    colors: [Color(0xB814112E), Color(0x7014112E), Color(0x0014112E)],
    stops: [0, .45, .8],
  );

  /// Flat tint laid over brand / ai gradients (.g-brand, .g-ai).
  static const brandTint = Color(0x331B1660);
  static const aiTint = Color(0x3D1B1660);
}

/// Which gradient a cover or hero uses.
enum MfArt { brand, ai, meditation, sleep, breath }

extension MfArtGradient on MfArt {
  LinearGradient get gradient => switch (this) {
    MfArt.brand => MfGradients.brand,
    MfArt.ai => MfGradients.ai,
    MfArt.meditation => MfGradients.meditation,
    MfArt.sleep => MfGradients.sleep,
    MfArt.breath => MfGradients.breath,
  };
}
