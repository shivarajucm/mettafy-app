import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';

/// Chart for one [MetricTrend]: the person's usual range as a soft band,
/// their own line (or bars), an optional compared metric (dashed cyan),
/// coral markers for things they noted and a dot on the point the tip names.
///
/// The whole chart is one Semantics node with a sentence summary; the
/// drawing itself is excluded so screen readers hear the reading once.
class TrendChart extends StatelessWidget {
  const TrendChart({
    super.key,
    required this.trend,
    this.compare,
    this.height = 160,
    this.showBaseline = true,
    this.showMarkers = true,
  });

  final MetricTrend trend;
  final MetricTrend? compare;
  final double height;
  final bool showBaseline;
  final bool showMarkers;

  String get _semantic {
    final cmp = compare;
    if (cmp == null) return trend.semantic;
    return l10n.insChartCompared(
      trend.semantic,
      cmp.metric.label.toLowerCase(),
      cmp.reading,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: _semantic,
      child: ExcludeSemantics(
        child: trend.metric.kind == ChartKind.bars
            ? _bars(context)
            : _line(context),
      ),
    );
  }

  Widget _bars(BuildContext context) {
    final values = [for (final v in trend.values) v ?? 0.0];
    final top = values.fold<double>(0, (a, b) => b > a ? b : a);
    final few = values.length <= 7;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfBarChart(
          key: ValueKey(trend.range),
          values: values,
          labels: few ? trend.axisLabels : null,
          highlight: trend.highlight,
          height: height * .6,
          max: top == 0 ? 1 : top * 1.08,
        ),
        if (!few) ...[const SizedBox(height: 8), AxisLabels(trend.axisLabels)],
      ],
    );
  }

  Widget _line(BuildContext context) {
    final c = context.mf;
    final m = trend.metric;
    final cmp = compare;
    final secondary = cmp == null
        ? null
        : rescale(cmp.values, cmp.metric.min, cmp.metric.max, m.min, m.max);
    final hi = trend.highlight;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: height,
          child: LayoutBuilder(
            builder: (context, box) {
              final size = Size(box.maxWidth, height);
              return Stack(
                clipBehavior: Clip.none,
                children: [
                  if (showBaseline && trend.baselineReady)
                    Positioned.fill(
                      child: CustomPaint(
                        painter: _BandPainter(
                          min: m.min,
                          max: m.max,
                          center: trend.bandCenter,
                          spread:
                              trend.bandSpread ??
                              (m == InsightMetric.sleep ? .3 : .25),
                          color: c.pri.withValues(
                            alpha: context.isDark ? .14 : .08,
                          ),
                        ),
                      ),
                    ),
                  Positioned.fill(
                    child: MfLineChart(
                      key: ValueKey((trend.range, cmp?.metric)),
                      series: trend.values,
                      secondary: secondary,
                      min: m.min,
                      max: m.max,
                      height: height,
                      markers: showMarkers
                          ? [for (final e in trend.events) e.index]
                          : const [],
                      highlightLast: hi == null,
                    ),
                  ),
                  if (hi != null && trend.values[hi] != null)
                    _HighlightDot(
                      key: ValueKey(('dot', trend.range)),
                      offset: pointOffset(
                        size,
                        trend.values.length,
                        hi,
                        trend.values[hi]!,
                        m.min,
                        m.max,
                      ),
                    ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        AxisLabels(trend.axisLabels),
      ],
    );
  }

  /// Same geometry as MfLineChart's painter (8 px top and bottom inset).
  static Offset pointOffset(
    Size size,
    int n,
    int i,
    double v,
    double min,
    double max,
  ) {
    final x = n == 1 ? size.width / 2 : size.width * i / (n - 1);
    final y =
        8 +
        (size.height - 16) * (1 - ((v - min) / (max - min)).clamp(0.0, 1.0));
    return Offset(x, y);
  }

  /// Maps a series from its own scale onto another so two metrics with
  /// different units can share one chart (each keeps its own legend).
  static List<double?> rescale(
    List<double?> s,
    double fromMin,
    double fromMax,
    double toMin,
    double toMax,
  ) => [
    for (final v in s)
      v == null
          ? null
          : toMin + (v - fromMin) / (fromMax - fromMin) * (toMax - toMin),
  ];
}

class _BandPainter extends CustomPainter {
  _BandPainter({
    required this.min,
    required this.max,
    required this.center,
    required this.spread,
    required this.color,
  });

  final double min, max, center, spread;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    double y(double v) =>
        8 +
        (size.height - 16) * (1 - ((v - min) / (max - min)).clamp(0.0, 1.0));
    final top = y(center + spread);
    final bottom = y(center - spread);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(0, top, size.width, bottom),
        const Radius.circular(6),
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_BandPainter o) =>
      o.center != center || o.color != color || o.min != min;
}

/// Dot on the point the tip refers to. Fades in once the line has drawn
/// (Motion: "Full line, then tooltip fades · 800 ms then 200 ms").
class _HighlightDot extends StatelessWidget {
  const _HighlightDot({super.key, required this.offset});
  final Offset offset;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final dot = Container(
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        color: c.sf,
        shape: BoxShape.circle,
        border: Border.all(color: c.pri, width: 2.5),
      ),
    );
    return Positioned(
      left: offset.dx - 5.5,
      top: offset.dy - 5.5,
      child: AfterDraw(child: dot),
    );
  }
}

/// Fades its child in after the 800 ms chart draw; immediate under reduced
/// motion.
class AfterDraw extends StatelessWidget {
  const AfterDraw({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (context.reduceMotion) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1000),
      builder: (context, v, child) => Opacity(
        opacity: ((v * 1000 - 800) / 200).clamp(0.0, 1.0),
        child: child,
      ),
      child: child,
    );
  }
}

/// Axis labels spread evenly under a chart.
class AxisLabels extends StatelessWidget {
  const AxisLabels(this.labels, {super.key});
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final l in labels)
          Text(l, style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );
  }
}

/// Inverse tooltip pill (.tip) followed by the note it explains.
class ChartTip extends StatelessWidget {
  const ChartTip({super.key, required this.tip, required this.note});
  final String tip;
  final String note;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return AfterDraw(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: c.tx,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              tip,
              style: context.type.caption.copyWith(
                color: c.bg,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              note,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ),
        ],
      ),
    );
  }
}

/// Legend row: line, compared line, usual range and noted events.
class TrendLegend extends StatelessWidget {
  const TrendLegend({
    super.key,
    required this.trend,
    this.compare,
    this.showBaseline = true,
  });

  final MetricTrend trend;
  final MetricTrend? compare;
  final bool showBaseline;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    Widget item(Widget swatch, String text) => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        swatch,
        const SizedBox(width: 6),
        Text(text, style: context.type.bodySmall),
      ],
    );
    return ExcludeSemantics(
      child: Wrap(
        spacing: 16,
        runSpacing: 8,
        children: [
          item(
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: c.pri, shape: BoxShape.circle),
            ),
            trend.metric.legend,
          ),
          if (compare != null)
            item(
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: c.cy,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              compare!.metric.legend,
            ),
          if (showBaseline &&
              trend.baselineReady &&
              trend.metric.kind == ChartKind.line)
            item(
              Container(
                width: 16,
                height: 10,
                decoration: BoxDecoration(
                  color: c.pri.withValues(alpha: .16),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
              context.l10n.insLegendUsualRange,
            ),
          if (trend.events.isNotEmpty)
            item(
              Container(width: 2, height: 12, color: c.coral),
              context.l10n.insLegendNoted,
            ),
        ],
      ),
    );
  }
}

/// Text alternative to the chart ("View as table").
class TrendTable extends StatelessWidget {
  const TrendTable({super.key, required this.trend});
  final MetricTrend trend;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final m = trend.metric;
    final l = context.l10n;
    String vs(double v) {
      if (!trend.baselineReady) return l.insTableUsualForming;
      final d = v - trend.baseline;
      final near = switch (m) {
        InsightMetric.sleep => .25,
        InsightMetric.practice => 6.0,
        InsightMetric.checkins => .6,
        _ => .2,
      };
      if (d.abs() <= near) return l.insTableNearUsual;
      return d > 0 ? l.insTableAboveUsual : l.insTableBelowUsual;
    }

    Widget row(String a, String b, String cc, {bool head = false}) {
      final s = head
          ? t.caption.copyWith(color: c.tx2, fontWeight: FontWeight.w600)
          : t.bodySmall;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Expanded(flex: 3, child: Text(a, style: s)),
            Expanded(flex: 3, child: Text(b, style: head ? s : s.tabular)),
            Expanded(
              flex: 4,
              child: Text(cc, style: head ? s : s.copyWith(color: c.tx2)),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(
          trend.range == InsightsRange.week ? l.insTableDay : l.insTableDate,
          m.label,
          l.insTableCompared,
          head: true,
        ),
        for (var i = 0; i < trend.values.length; i++) ...[
          const MfDivider(),
          row(
            trend.pointLabels[i],
            trend.values[i] == null
                ? l.insTableNoEntry
                : m.format(trend.values[i]!, trend.range),
            trend.values[i] == null
                ? l.insTableNotEstimated
                : vs(trend.values[i]!),
          ),
        ],
      ],
    );
  }
}
