import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Mettafy's own task drawings: shapes and colours identified by the ids the
/// server sends (stimuli.py). Colours are distinct for common colour-vision
/// differences, and every task also differs by shape.
const shapeColors = <String, Color>{
  'blue': Color(0xFF2F6FDE),
  'orange': Color(0xFFE8862A),
  'teal': Color(0xFF17A398),
  'purple': Color(0xFF8A4FD8),
  'yellow': Color(0xFFE5C02B),
  'grey': Color(0xFF7D8694),
};

class TaskShape extends StatelessWidget {
  const TaskShape({
    super.key,
    required this.shape,
    required this.color,
    this.size = 96,
    this.rotation = 0,
    this.count = 1,
  });

  TaskShape.fromJson(Map<String, dynamic> j, {Key? key, double size = 96})
    : this(
        key: key,
        shape: j['shape'] as String,
        color: j['color'] as String,
        size: size,
        rotation: (j['rotation'] as num?)?.toDouble() ?? 0,
        count: (j['count'] as num?)?.toInt() ?? 1,
      );

  final String shape;
  final String color;
  final double size;
  final double rotation;
  final int count;

  @override
  Widget build(BuildContext context) {
    final c = shapeColors[color] ?? Colors.grey;
    final one = Transform.rotate(
      angle: rotation * math.pi / 180,
      child: CustomPaint(
        size: Size.square(count > 1 ? size / (count > 2 ? 2.2 : 1.8) : size),
        painter: _ShapePainter(shape, c),
      ),
    );
    if (count <= 1) {
      return SizedBox.square(
        dimension: size,
        child: Center(child: one),
      );
    }
    return SizedBox.square(
      dimension: size,
      child: Center(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 2,
          runSpacing: 2,
          children: [for (var i = 0; i < count; i++) one],
        ),
      ),
    );
  }
}

class _ShapePainter extends CustomPainter {
  _ShapePainter(this.shape, this.color);
  final String shape;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..isAntiAlias = true;
    final w = size.width, h = size.height;
    final c = Offset(w / 2, h / 2);
    final r = math.min(w, h) * 0.42;
    Path poly(int n, {double start = -math.pi / 2, double inner = 0}) {
      final path = Path();
      final steps = inner > 0 ? n * 2 : n;
      for (var i = 0; i < steps; i++) {
        final rr = inner > 0 && i.isOdd ? r * inner : r;
        final a = start + i * 2 * math.pi / steps;
        final pt = c + Offset(math.cos(a) * rr, math.sin(a) * rr);
        i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
      }
      return path..close();
    }

    switch (shape) {
      case 'circle':
        canvas.drawCircle(c, r, p);
      case 'square':
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: r * 1.7, height: r * 1.7),
            Radius.circular(r * .12),
          ),
          p,
        );
      case 'triangle':
        canvas.drawPath(poly(3), p);
      case 'star':
        canvas.drawPath(poly(5, inner: .45), p);
      case 'diamond':
        canvas.drawPath(poly(4), p);
      case 'hexagon':
        canvas.drawPath(poly(6, start: 0), p);
      case 'cross':
        final t = r * .55;
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: r * 2, height: t),
            Radius.circular(t * .2),
          ),
          p,
        );
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: t, height: r * 2),
            Radius.circular(t * .2),
          ),
          p,
        );
      case 'heart':
        final path = Path()
          ..moveTo(c.dx, c.dy + r * .9)
          ..cubicTo(
            c.dx - r * 1.6,
            c.dy - r * .1,
            c.dx - r * .7,
            c.dy - r * 1.3,
            c.dx,
            c.dy - r * .45,
          )
          ..cubicTo(
            c.dx + r * .7,
            c.dy - r * 1.3,
            c.dx + r * 1.6,
            c.dy - r * .1,
            c.dx,
            c.dy + r * .9,
          );
        canvas.drawPath(path, p);
      default:
        canvas.drawCircle(c, r, p);
    }
  }

  @override
  bool shouldRepaint(_ShapePainter old) =>
      old.shape != shape || old.color != color;
}
