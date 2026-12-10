import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';

/// Linear progress (.bar) · 6 high · pill · width animates 500 ms ease-out.
class MfProgressBar extends StatelessWidget {
  const MfProgressBar({
    super.key,
    required this.value,
    this.height = 6,
    this.color,
    this.track,
    this.label,
    this.animate = true,
  });

  /// False draws the final state at once (wind-down, sleep screens).
  final bool animate;
  final double value;
  final double height;
  final Color? color;
  final Color? track;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: label,
      value: NumberFormat.percentPattern().format(value.clamp(0, 1)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(999),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned.fill(child: ColoredBox(color: track ?? c.sf2)),
              TweenAnimationBuilder<double>(
                tween: Tween(end: value.clamp(0, 1)),
                duration: !animate || context.reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 500),
                curve: MfMotion.enter,
                builder: (context, v, _) => FractionallySizedBox(
                  widthFactor: v,
                  child: Container(
                    decoration: BoxDecoration(
                      color: color ?? c.pri,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Segmented step progress (onboarding / assessment) — one pill per step.
class MfStepBar extends StatelessWidget {
  const MfStepBar({super.key, required this.total, required this.current});
  final int total;
  final int current;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: context.l10n.commonStepOf(current + 1, total),
      child: Row(
        children: [
          for (var i = 0; i < total; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Expanded(
              child: AnimatedContainer(
                duration: MfMotion.component,
                height: 4,
                decoration: BoxDecoration(
                  color: i <= current ? c.pri : c.sf2,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Progress ring · stroke 3.2 on a 36-unit box, round caps, animates to its
/// value in 700 ms.
class MfProgressRing extends StatelessWidget {
  const MfProgressRing({
    super.key,
    required this.value,
    this.size = 64,
    this.color,
    this.track,
    this.child,
    this.label,
    this.onImage = false,
    this.animate = true,
  });

  /// False draws the final state at once (wind-down, sleep screens).
  final bool animate;

  final double value;
  final double size;
  final Color? color;
  final Color? track;
  final Widget? child;
  final String? label;

  /// White ring on gradient / immersive surfaces.
  final bool onImage;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fg = onImage ? Colors.white : (color ?? c.pri);
    final bg = onImage ? Colors.white.withValues(alpha: .24) : (track ?? c.sf2);
    return Semantics(
      label: label,
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(
            begin: !animate || context.reduceMotion ? value.clamp(0, 1) : 0,
            end: value.clamp(0, 1),
          ),
          duration: !animate || context.reduceMotion
              ? Duration.zero
              : MfMotion.chart,
          curve: MfMotion.enter,
          builder: (context, v, child) => CustomPaint(
            painter: _RingPainter(v, fg, bg, size / 36 * 3.2),
            child: Center(child: child),
          ),
          child: child,
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.v, this.fg, this.bg, this.stroke);
  final double v;
  final Color fg, bg;
  final double stroke;

  @override
  void paint(Canvas canvas, Size size) {
    final r = (size.width - stroke) / 2;
    final center = size.center(Offset.zero);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, r, p..color = bg);
    if (v <= 0) return;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r),
      -math.pi / 2,
      2 * math.pi * v,
      false,
      p..color = fg,
    );
  }

  @override
  bool shouldRepaint(_RingPainter o) =>
      o.v != v || o.fg != fg || o.bg != bg || o.stroke != stroke;
}

/// Bar chart (.bars) · 96 high · gap 8 · lavender bars, highlighted in indigo.
class MfBarChart extends StatelessWidget {
  const MfBarChart({
    super.key,
    required this.values,
    this.labels,
    this.highlight,
    this.height = 96,
    this.max,
    this.semanticLabel,
    this.animate = true,
  });

  /// False draws the final state at once (wind-down, sleep screens).
  final bool animate;
  final List<double> values;
  final List<String>? labels;
  final int? highlight;
  final double height;
  final double? max;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final top = max ?? values.fold<double>(0, math.max);
    return Semantics(
      label: semanticLabel,
      child: Column(
        children: [
          SizedBox(
            height: height,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < values.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: !animate || context.reduceMotion
                            ? (top == 0 ? 0 : values[i] / top)
                            : 0,
                        end: top == 0 ? 0 : values[i] / top,
                      ),
                      duration: !animate || context.reduceMotion
                          ? Duration.zero
                          : MfMotion.chart,
                      curve: MfMotion.enter,
                      builder: (context, v, _) => Container(
                        height: math.max(4, height * v),
                        decoration: BoxDecoration(
                          color: i == highlight ? c.pri : c.lav,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(6),
                            bottom: Radius.circular(2),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (labels != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                for (var i = 0; i < labels!.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      labels![i],
                      textAlign: TextAlign.center,
                      style: context.type.caption.copyWith(
                        color: i == highlight ? c.tx : c.tx2,
                        fontWeight: i == highlight
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Line chart with soft area fill, grid lines and an end-point dot.
/// Draws in over 800 ms; reduced motion shows it complete.
class MfLineChart extends StatelessWidget {
  const MfLineChart({
    super.key,
    required this.series,
    this.secondary,
    this.labels,
    this.height = 160,
    this.min = 0,
    this.max = 10,
    this.gridLines = 3,
    this.showArea = true,
    this.semanticLabel,
    this.markers = const [],
    this.highlightLast = true,
    this.animate = true,
  });

  /// False draws the final state at once (wind-down, sleep screens).
  final bool animate;

  final List<double?> series;
  final List<double?>? secondary;
  final List<String>? labels;
  final double height;
  final double min;
  final double max;
  final int gridLines;
  final bool showArea;
  final String? semanticLabel;

  /// Indices to mark with a vertical event line (e.g. "started sleep plan").
  final List<int> markers;
  final bool highlightLast;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: semanticLabel,
      child: Column(
        children: [
          SizedBox(
            height: height,
            child: TweenAnimationBuilder<double>(
              tween: Tween(
                begin: !animate || context.reduceMotion ? 1 : 0,
                end: 1,
              ),
              duration: !animate || context.reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 800),
              curve: MfMotion.enter,
              // Time runs with the reading direction, like the labels below.
              builder: (context, t, _) => Transform.flip(
                flipX: context.isRtl,
                child: CustomPaint(
                  size: Size.infinite,
                  painter: _LinePainter(
                    series: series,
                    secondary: secondary,
                    min: min,
                    max: max,
                    t: t,
                    line: c.pri,
                    line2: c.cy,
                    grid: c.bd,
                    dotFill: c.sf,
                    gridLines: gridLines,
                    area: showArea,
                    markers: markers,
                    marker: c.coral,
                    highlightLast: highlightLast,
                  ),
                ),
              ),
            ),
          ),
          if (labels != null) ...[
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final l in labels!)
                  Text(l, style: context.type.caption.copyWith(color: c.tx2)),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter({
    required this.series,
    required this.secondary,
    required this.min,
    required this.max,
    required this.t,
    required this.line,
    required this.line2,
    required this.grid,
    required this.dotFill,
    required this.gridLines,
    required this.area,
    required this.markers,
    required this.marker,
    required this.highlightLast,
  });

  final List<double?> series;
  final List<double?>? secondary;
  final double min, max, t;
  final Color line, line2, grid, dotFill, marker;
  final int gridLines;
  final bool area, highlightLast;
  final List<int> markers;

  List<Offset?> _points(List<double?> s, Size size) {
    final n = s.length;
    return [
      for (var i = 0; i < n; i++)
        s[i] == null
            ? null
            : Offset(
                n == 1 ? size.width / 2 : size.width * i / (n - 1),
                8 +
                    (size.height - 16) *
                        (1 - ((s[i]! - min) / (max - min)).clamp(0, 1)),
              ),
    ];
  }

  Path _smooth(List<Offset> pts) {
    final p = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      final a = pts[i - 1], b = pts[i];
      final mx = (a.dx + b.dx) / 2;
      p.cubicTo(mx, a.dy, mx, b.dy, b.dx, b.dy);
    }
    return p;
  }

  void _drawSeries(
    Canvas canvas,
    Size size,
    List<double?> s,
    Color color, {
    required bool fill,
    bool dashed = false,
  }) {
    final pts = _points(s, size).whereType<Offset>().toList();
    if (pts.length < 2) return;
    final path = _smooth(pts);
    final metric = path.computeMetrics().toList();
    final visible = Path();
    for (final m in metric) {
      visible.addPath(m.extractPath(0, m.length * t), Offset.zero);
    }
    if (fill) {
      final a = Path.from(path)
        ..lineTo(pts.last.dx, size.height)
        ..lineTo(pts.first.dx, size.height)
        ..close();
      canvas.save();
      canvas.clipRect(Rect.fromLTWH(0, 0, size.width * t, size.height));
      canvas.drawPath(
        a,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [color.withValues(alpha: .16), color.withValues(alpha: 0)],
          ).createShader(Offset.zero & size),
      );
      canvas.restore();
    }
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    if (dashed) {
      for (final m in visible.computeMetrics()) {
        var d = 0.0;
        while (d < m.length) {
          canvas.drawPath(m.extractPath(d, math.min(d + 6, m.length)), paint);
          d += 11;
        }
      }
    } else {
      canvas.drawPath(visible, paint);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final g = Paint()
      ..color = grid
      ..strokeWidth = 1;
    if (gridLines > 0) {
      for (var i = 0; i <= gridLines; i++) {
        final y = 8 + (size.height - 16) * i / gridLines;
        canvas.drawLine(Offset(0, y), Offset(size.width, y), g);
      }
    }
    final n = series.length;
    for (final m in markers) {
      if (n < 2) break;
      final x = size.width * m / (n - 1);
      final mp = Paint()
        ..color = marker
        ..strokeWidth = 1.5;
      var y = 0.0;
      while (y < size.height) {
        canvas.drawLine(Offset(x, y), Offset(x, y + 4), mp);
        y += 8;
      }
    }
    if (secondary != null) {
      _drawSeries(canvas, size, secondary!, line2, fill: false, dashed: true);
    }
    _drawSeries(canvas, size, series, line, fill: area);

    if (highlightLast && t >= .98) {
      final pts = _points(series, size).whereType<Offset>().toList();
      if (pts.isNotEmpty) {
        canvas.drawCircle(pts.last, 5, Paint()..color = dotFill);
        canvas.drawCircle(
          pts.last,
          5,
          Paint()
            ..color = line
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.5,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_LinePainter o) =>
      o.t != t || o.line != line || o.series != series;
}

/// Heatmap cell grid (.hm) — 5 levels of the primary colour.
class MfHeatmap extends StatelessWidget {
  const MfHeatmap({
    super.key,
    required this.levels,
    this.columns = 7,
    this.gap = 4,
    this.semanticLabel,
  });

  /// 0 (none) … 4 (most).
  final List<int> levels;
  final int columns;
  final double gap;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    Color colorOf(int l) => switch (l) {
      1 => Color.lerp(c.sf, c.pri, .22)!,
      2 => Color.lerp(c.sf, c.pri, .48)!,
      3 => Color.lerp(c.sf, c.pri, .74)!,
      4 => c.pri,
      _ => c.sf2,
    };
    return Semantics(
      label: semanticLabel,
      child: LayoutBuilder(
        builder: (context, box) {
          final cell = (box.maxWidth - gap * (columns - 1)) / columns;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final l in levels)
                Container(
                  width: cell,
                  height: cell,
                  decoration: BoxDecoration(
                    color: colorOf(l),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Three-segment band (.band) used for screening ranges: low / mid / high.
class MfBand extends StatelessWidget {
  const MfBand({super.key, required this.active, this.labels});
  final int active;
  final List<String>? labels;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            for (var i = 0; i < 3; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(
                child: Container(
                  height: 10,
                  decoration: BoxDecoration(
                    color: i == active ? c.pri : c.sf2,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ],
          ],
        ),
        if (labels != null) ...[
          const SizedBox(height: 6),
          Row(
            children: [
              for (var i = 0; i < labels!.length; i++)
                Expanded(
                  child: Text(
                    labels![i],
                    textAlign: i == 0
                        ? TextAlign.start
                        : (i == labels!.length - 1
                              ? TextAlign.end
                              : TextAlign.center),
                    style: context.type.caption.copyWith(
                      color: i == active ? c.tx : c.tx2,
                      fontWeight: i == active
                          ? FontWeight.w600
                          : FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}
