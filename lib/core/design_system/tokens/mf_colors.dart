import 'package:flutter/material.dart';

/// Mettafy colour tokens.
///
/// Names match the short names on the design canvas (page 02 — Colour) so a
/// designer and a developer can talk about `pri`, `sf2` or `coralt` and mean
/// the same thing. Light values come from `:root`, dark values from `.dark`.
@immutable
class MfColors extends ThemeExtension<MfColors> {
  const MfColors({
    required this.bg,
    required this.sf,
    required this.sf2,
    required this.el,
    required this.soft,
    required this.tx,
    required this.tx2,
    required this.tx3,
    required this.inv,
    required this.bd,
    required this.bd2,
    required this.fc,
    required this.pri,
    required this.deep,
    required this.vio,
    required this.lav,
    required this.slav,
    required this.cy,
    required this.scy,
    required this.coral,
    required this.scoral,
    required this.onpri,
    required this.cyt,
    required this.coralt,
    required this.ok,
    required this.info,
    required this.warn,
    required this.err,
    required this.okt,
    required this.infot,
    required this.warnt,
    required this.errt,
    required this.oks,
    required this.infos,
    required this.warns,
    required this.errs,
    required this.scrim,
  });

  // Surfaces
  final Color bg, sf, sf2, el, soft;
  // Text
  final Color tx, tx2, tx3, inv;
  // Borders
  final Color bd, bd2, fc;
  // Brand
  final Color pri, deep, vio, lav, slav, cy, scy, coral, scoral;
  // Text on brand / accent text
  final Color onpri, cyt, coralt;
  // Status (solid, text, soft)
  final Color ok, info, warn, err;
  final Color okt, infot, warnt, errt;
  final Color oks, infos, warns, errs;
  // Overlay
  final Color scrim;

  static const light = MfColors(
    bg: Color(0xFFF6F7FC),
    sf: Color(0xFFFFFFFF),
    sf2: Color(0xFFF0F2F9),
    el: Color(0xFFFFFFFF),
    soft: Color(0xFFF0EDFF),
    tx: Color(0xFF171A2B),
    tx2: Color(0xFF626A82),
    tx3: Color(0xFF9299AD),
    inv: Color(0xFFFFFFFF),
    bd: Color(0xFFE5E7F0),
    bd2: Color(0xFFD5D9E8),
    fc: Color(0xFF7163EE),
    pri: Color(0xFF5146E5),
    deep: Color(0xFF3730A3),
    vio: Color(0xFF8065EF),
    lav: Color(0xFFA995F7),
    slav: Color(0xFFEDE9FE),
    cy: Color(0xFF38BDE0),
    scy: Color(0xFFE3F6FC),
    coral: Color(0xFFFF8F87),
    scoral: Color(0xFFFFF0EE),
    onpri: Color(0xFFFFFFFF),
    cyt: Color(0xFF0B6E8A),
    coralt: Color(0xFFB4443C),
    ok: Color(0xFF23865B),
    info: Color(0xFF3478C8),
    warn: Color(0xFFA66B20),
    err: Color(0xFFC84F5A),
    okt: Color(0xFF1D7650),
    infot: Color(0xFF2C69B3),
    warnt: Color(0xFF8A5A12),
    errt: Color(0xFFB03A48),
    oks: Color(0xFFE6F4EC),
    infos: Color(0xFFE6EFFA),
    warns: Color(0xFFF8EFDF),
    errs: Color(0xFFFBEAEC),
    scrim: Color(0x730D1224), // rgba(13,18,36,.45)
  );

  static const dark = MfColors(
    bg: Color(0xFF0D1224),
    sf: Color(0xFF151C32),
    sf2: Color(0xFF1B2440),
    el: Color(0xFF222C4A),
    soft: Color(0xFF29264A),
    tx: Color(0xFFF5F6FF),
    tx2: Color(0xFFB8C2E4),
    tx3: Color(0xFF8D98BB),
    inv: Color(0xFF171A2B),
    bd: Color(0xFF2B3555),
    bd2: Color(0xFF414C70),
    fc: Color(0xFFA99AFF),
    pri: Color(0xFFA99AFF),
    deep: Color(0xFF7968F3),
    vio: Color(0xFFB49DFF),
    lav: Color(0xFFC9BBFF),
    slav: Color(0xFF29264A),
    cy: Color(0xFF69D7F1),
    scy: Color(0xFF17324A),
    coral: Color(0xFFFF9C98),
    scoral: Color(0xFF3A2534),
    onpri: Color(0xFF171A2B),
    cyt: Color(0xFF69D7F1),
    coralt: Color(0xFFFF9C98),
    ok: Color(0xFF70D5A1),
    info: Color(0xFF7CB7F5),
    warn: Color(0xFFF1BE70),
    err: Color(0xFFFF929B),
    okt: Color(0xFF70D5A1),
    infot: Color(0xFF7CB7F5),
    warnt: Color(0xFFF1BE70),
    errt: Color(0xFFFF929B),
    oks: Color(0xFF16332E),
    infos: Color(0xFF182E4D),
    warns: Color(0xFF3A2F22),
    errs: Color(0xFF3D2330),
    scrim: Color(0xA804060E), // rgba(4,6,14,.66)
  );

  /// Board background used behind device frames on the canvas; handy for
  /// desktop "phone preview" surfaces.
  static const boardLight = Color(0xFFECEEF6);
  static const boardDark = Color(0xFF070A16);

  /// Brand constants that never change with the theme (logo, immersive art).
  static const midnight = Color(0xFF0D1224);
  static const ink = Color(0xFF171A2B);
  static const indigoDeep = Color(0xFF3730A3);
  static const indigo = Color(0xFF5146E5);
  static const violet = Color(0xFF8065EF);
  static const cyanLight = Color(0xFF8AE3F7);
  static const plum = Color(0xFF25205C);

  @override
  MfColors copyWith({Color? bg, Color? sf, Color? pri, Color? tx}) => MfColors(
    bg: bg ?? this.bg,
    sf: sf ?? this.sf,
    sf2: sf2,
    el: el,
    soft: soft,
    tx: tx ?? this.tx,
    tx2: tx2,
    tx3: tx3,
    inv: inv,
    bd: bd,
    bd2: bd2,
    fc: fc,
    pri: pri ?? this.pri,
    deep: deep,
    vio: vio,
    lav: lav,
    slav: slav,
    cy: cy,
    scy: scy,
    coral: coral,
    scoral: scoral,
    onpri: onpri,
    cyt: cyt,
    coralt: coralt,
    ok: ok,
    info: info,
    warn: warn,
    err: err,
    okt: okt,
    infot: infot,
    warnt: warnt,
    errt: errt,
    oks: oks,
    infos: infos,
    warns: warns,
    errs: errs,
    scrim: scrim,
  );

  @override
  MfColors lerp(ThemeExtension<MfColors>? other, double t) {
    if (other is! MfColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return MfColors(
      bg: l(bg, other.bg),
      sf: l(sf, other.sf),
      sf2: l(sf2, other.sf2),
      el: l(el, other.el),
      soft: l(soft, other.soft),
      tx: l(tx, other.tx),
      tx2: l(tx2, other.tx2),
      tx3: l(tx3, other.tx3),
      inv: l(inv, other.inv),
      bd: l(bd, other.bd),
      bd2: l(bd2, other.bd2),
      fc: l(fc, other.fc),
      pri: l(pri, other.pri),
      deep: l(deep, other.deep),
      vio: l(vio, other.vio),
      lav: l(lav, other.lav),
      slav: l(slav, other.slav),
      cy: l(cy, other.cy),
      scy: l(scy, other.scy),
      coral: l(coral, other.coral),
      scoral: l(scoral, other.scoral),
      onpri: l(onpri, other.onpri),
      cyt: l(cyt, other.cyt),
      coralt: l(coralt, other.coralt),
      ok: l(ok, other.ok),
      info: l(info, other.info),
      warn: l(warn, other.warn),
      err: l(err, other.err),
      okt: l(okt, other.okt),
      infot: l(infot, other.infot),
      warnt: l(warnt, other.warnt),
      errt: l(errt, other.errt),
      oks: l(oks, other.oks),
      infos: l(infos, other.infos),
      warns: l(warns, other.warns),
      errs: l(errs, other.errs),
      scrim: l(scrim, other.scrim),
    );
  }
}

/// Semantic tone used by badges, icon tiles and banners.
enum MfTone { neutral, primary, cyan, coral, ok, info, warn, err }

extension MfToneColors on MfColors {
  /// (background, foreground) for a soft tone surface.
  (Color, Color) tone(MfTone t) => switch (t) {
    MfTone.neutral => (sf2, tx2),
    MfTone.primary => (soft, pri),
    MfTone.cyan => (scy, cyt),
    MfTone.coral => (scoral, coralt),
    MfTone.ok => (oks, okt),
    MfTone.info => (infos, infot),
    MfTone.warn => (warns, warnt),
    MfTone.err => (errs, errt),
  };
}
