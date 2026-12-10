import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';

/// Companion states. The orb is a point of light with moving cyan inside it —
/// no eyes, no human name, no white coat — so it is never mistaken for a
/// clinician.
enum MfOrbState {
  /// Slow 8 s inner drift.
  idle,

  /// Breathes with a halo (1.6 s pulse).
  listening,

  /// Light circles faster (2.2 s).
  thinking,

  /// Pulses (0.9 s).
  speaking,

  /// Desaturated, still.
  muted,

  /// Error outline, still.
  error,

  /// Grey, faded — companion turned off.
  off,
}

class MfOrb extends StatefulWidget {
  const MfOrb({
    super.key,
    this.size = 64,
    this.state = MfOrbState.idle,
    this.onTap,
    this.label,
  });

  final double size;
  final MfOrbState state;
  final VoidCallback? onTap;

  /// Defaults to "AI companion".
  final String? label;

  @override
  State<MfOrb> createState() => _MfOrbState();
}

class _MfOrbState extends State<MfOrb> with TickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(
    vsync: this,
    duration: MfMotion.orbDrift,
  );
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: MfMotion.orbListen,
  );
  late final AnimationController _halo = AnimationController(
    vsync: this,
    duration: MfMotion.halo,
  );

  bool get _still => switch (widget.state) {
    MfOrbState.muted || MfOrbState.error || MfOrbState.off => true,
    _ => false,
  };

  void _sync() {
    final reduce = context.reduceMotion;
    _spin.duration = widget.state == MfOrbState.thinking
        ? MfMotion.orbThink
        : MfMotion.orbDrift;
    if (reduce || _still) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
    final pulses =
        widget.state == MfOrbState.listening ||
        widget.state == MfOrbState.speaking;
    _pulse.duration = widget.state == MfOrbState.speaking
        ? MfMotion.orbSpeak
        : MfMotion.orbListen;
    if (pulses && !reduce) {
      _pulse.repeat();
    } else {
      _pulse.stop();
      _pulse.value = 0;
    }
    if (widget.state == MfOrbState.listening && !reduce) {
      _halo.repeat();
    } else {
      _halo.stop();
      _halo.value = 0;
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(MfOrb old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state) _sync();
  }

  @override
  void dispose() {
    _spin.dispose();
    _pulse.dispose();
    _halo.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    final orb = AnimatedBuilder(
      animation: Listenable.merge([_spin, _pulse, _halo]),
      builder: (context, _) {
        final pk = math.sin(_pulse.value * math.pi);
        final scale = 1 + .06 * MfMotion.standard.transform(pk.clamp(0, 1));
        return SizedBox.square(
          dimension: s * 1.6,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (widget.state == MfOrbState.listening)
                Transform.scale(
                  scale: .92 + .58 * MfMotion.enter.transform(_halo.value),
                  child: Opacity(
                    opacity: .55 * (1 - _halo.value),
                    child: Container(
                      width: s,
                      height: s,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: context.mf.vio, width: 2),
                      ),
                    ),
                  ),
                ),
              Transform.scale(
                scale: scale,
                child: CustomPaint(
                  size: Size.square(s),
                  painter: _OrbPainter(
                    angle: _spin.value * 2 * math.pi,
                    state: widget.state,
                    errColor: context.mf.err,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    final framed = SizedBox.square(
      dimension: s,
      child: OverflowBox(maxWidth: s * 1.6, maxHeight: s * 1.6, child: orb),
    );

    final label = widget.label ?? context.l10n.commonAiCompanion;
    if (widget.onTap == null) {
      return Semantics(label: label, image: true, child: framed);
    }
    return Semantics(
      button: true,
      label: label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(onTap: widget.onTap, child: framed),
      ),
    );
  }
}

class _OrbPainter extends CustomPainter {
  _OrbPainter({
    required this.angle,
    required this.state,
    required this.errColor,
  });
  final double angle;
  final MfOrbState state;
  final Color errColor;

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final center = size.center(Offset.zero);
    final rect = Offset.zero & size;

    // Drop glow.
    canvas.drawCircle(
      center.translate(0, r * .12),
      r * .92,
      Paint()
        ..color = const Color(0x615146E5)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * .22),
    );

    canvas.save();
    canvas.clipPath(Path()..addOval(rect));

    // Body.
    final body = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-.36, -.44),
        radius: 1,
        colors: [
          Color(0xFFD9D0FF),
          Color(0xFF8E73F5),
          Color(0xFF4D3BCB),
          Color(0xFF241E6E),
        ],
        stops: [0, .3, .62, 1],
      ).createShader(rect);
    canvas.drawRect(rect, body);

    // Moving cyan light (conic sweep, blurred, screen blend).
    final sweepOpacity = switch (state) {
      MfOrbState.muted => .4,
      MfOrbState.error => .3,
      MfOrbState.off => 0.0,
      _ => 1.0,
    };
    if (sweepOpacity > 0) {
      canvas.save();
      canvas.translate(center.dx, center.dy);
      canvas.rotate(angle);
      canvas.translate(-center.dx, -center.dy);
      final sweep = Paint()
        ..blendMode = BlendMode.screen
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r * .09)
        ..shader = SweepGradient(
          colors: [
            const Color(0x0057C9EA),
            const Color(0x0057C9EA),
            Color.fromRGBO(87, 201, 234, .9 * sweepOpacity),
            Color.fromRGBO(255, 255, 255, .55 * sweepOpacity),
            const Color(0x0057C9EA),
          ],
          stops: const [0, .5, .7, .78, .92],
        ).createShader(rect.inflate(r * .12));
      canvas.drawCircle(center, r * 1.12, sweep);
      canvas.restore();
    }

    // Specular highlight, rotated -24°.
    canvas.save();
    final hc = Offset(size.width * .39, size.height * .27);
    canvas.translate(hc.dx, hc.dy);
    canvas.rotate(-24 * math.pi / 180);
    final hr = Rect.fromCenter(
      center: Offset.zero,
      width: size.width * .42,
      height: size.height * .3,
    );
    canvas.drawOval(
      hr,
      Paint()
        ..shader = const RadialGradient(
          colors: [Color(0xB3FFFFFF), Color(0x00FFFFFF)],
          stops: [0, .7],
        ).createShader(hr),
    );
    canvas.restore();

    // State filters.
    if (state == MfOrbState.muted || state == MfOrbState.off) {
      canvas.drawRect(
        rect,
        Paint()
          ..color = const Color(0xFF8D98BB)
          ..blendMode = BlendMode.saturation,
      );
    }
    canvas.restore();

    if (state == MfOrbState.off) {
      canvas.drawCircle(center, r, Paint()..color = const Color(0x4DFFFFFF));
    }
    if (state == MfOrbState.error) {
      canvas.drawCircle(
        center,
        r - r * .03,
        Paint()
          ..color = errColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * .06,
      );
    }
    // Inner hairline.
    canvas.drawCircle(
      center,
      r - .5,
      Paint()
        ..color = const Color(0x1AFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_OrbPainter o) => o.angle != angle || o.state != state;
}
