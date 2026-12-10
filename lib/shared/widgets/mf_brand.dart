import 'package:flutter/material.dart';

import '../../core/design_system/design_system.dart';

/// The Mettafy mark: two arches (an "m", a breath in and out, a person at
/// rest) and a cyan point of light — the companion, present but never above.
/// Drawn in code from the .mk geometry so it stays crisp at every size.
class MfMark extends StatelessWidget {
  const MfMark({super.key, this.size = 40, this.mono = false});

  final double size;

  /// Monochrome for print and watermarks: text colour ground, bg-colour lines.
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: 'Mettafy',
      image: true,
      child: CustomPaint(
        size: Size.square(size),
        painter: _MarkPainter(mono: mono, ground: c.tx, line: c.bg),
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter({required this.mono, required this.ground, required this.line});
  final bool mono;
  final Color ground, line;

  @override
  void paint(Canvas canvas, Size size) {
    final e = size.width; // 1em
    final rr = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(.28 * e),
    );
    final bg = Paint();
    if (mono) {
      bg.color = ground;
    } else {
      bg.shader = MfGradients.brand.createShader(Offset.zero & size);
    }
    canvas.drawRRect(rr, bg);

    // Cyan point at 78 % / 27 %, radius .075em with soft edge.
    final dot = Offset(.78 * e, .27 * e);
    canvas.drawCircle(
      dot,
      .08 * e,
      Paint()..color = mono ? line : MfColors.cyanLight,
    );

    // Two arches: .26em wide, .34em tall, .07em stroke, open at the bottom.
    final stroke = Paint()
      ..color = mono ? line : Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = .07 * e
      ..strokeCap = StrokeCap.butt;
    final bottom = e - .26 * e;
    for (final left in [.2 * e, .39 * e]) {
      final half = .07 * e / 2;
      final l = left + half, r = left + .26 * e - half;
      final top = bottom - .34 * e + half;
      final rad = (r - l) / 2;
      final p = Path()
        ..moveTo(l, bottom)
        ..lineTo(l, top + rad)
        ..arcToPoint(
          Offset(r, top + rad),
          radius: Radius.circular(rad),
          clockwise: true,
        )
        ..lineTo(r, bottom);
      canvas.drawPath(p, stroke);
    }
  }

  @override
  bool shouldRepaint(_MarkPainter o) =>
      o.mono != mono || o.ground != ground || o.line != line;
}

/// Lower-case wordmark "mettafy" · Jakarta 700 · -3.5 %.
class MfWordmark extends StatelessWidget {
  const MfWordmark({super.key, this.size = 22, this.color});
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => Text(
    'mettafy',
    style: context.type.wordmark.copyWith(
      fontSize: size,
      letterSpacing: -.035 * size,
      color: color ?? context.mf.tx,
    ),
  );
}

/// Primary lockup: mark + wordmark.
class MfLockup extends StatelessWidget {
  const MfLockup({super.key, this.markSize = 32, this.color});
  final double markSize;
  final Color? color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      MfMark(size: markSize),
      SizedBox(width: markSize * .3),
      ExcludeSemantics(
        child: MfWordmark(size: markSize * .66, color: color),
      ),
    ],
  );
}
