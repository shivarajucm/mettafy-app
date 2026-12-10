import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';
import 'trend_chart.dart';

/// Week / Month / 3 months (.tabs).
class RangeTabs extends StatelessWidget {
  const RangeTabs({super.key, required this.value, required this.onChanged});
  final InsightsRange value;
  final ValueChanged<InsightsRange> onChanged;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.l10n.insTimeRange,
    child: MfSegmented<InsightsRange>(
      items: InsightsRange.values,
      value: value,
      labelOf: (r) => r.label,
      onChanged: onChanged,
    ),
  );
}

String rangeCaption(InsightsRange r) => switch (r) {
  InsightsRange.week => l10n.insCaptionWeek,
  InsightsRange.month => l10n.insCaptionMonth,
  InsightsRange.quarter => l10n.insCaptionQuarter,
};

EdgeInsets _pad(bool wide) => EdgeInsets.all(wide ? 24 : 20);

// ── Mood ───────────────────────────────────────────────────────────────────

/// MOB / Insights / Overview · Mood card. Tapping opens the detailed trend.
class MoodTrendCard extends ConsumerWidget {
  const MoodTrendCard({super.key, required this.range, this.wide = false});
  final InsightsRange range;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final t = ref.watch(metricTrendProvider((InsightMetric.mood, range)));
    final ev = t.events.isEmpty ? null : t.events.first;
    return MfCard(
      padding: _pad(wide),
      onTap: () => context.go(Routes.insightDetail(InsightMetric.mood.id)),
      semanticLabel: l.insOpenTrend(InsightMetric.mood.label),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  InsightMetric.mood.label,
                  style: context.type.section,
                ),
              ),
              Text(
                l.insCheckinsCount(t.entries),
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          TrendChart(
            trend: t,
            height: wide ? 140 : 110,
            showBaseline: false,
            showMarkers: false,
          ),
          const SizedBox(height: 12),
          if (ev != null)
            ChartTip(tip: ev.tip, note: l.insTwoSentences(ev.note, t.reading))
          else
            Text(
              t.reading,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
        ],
      ),
    );
  }
}

// ── Sleep ──────────────────────────────────────────────────────────────────

class SleepCard extends ConsumerWidget {
  const SleepCard({super.key, required this.range, this.wide = false});
  final InsightsRange range;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = ref.watch(metricTrendProvider((InsightMetric.sleep, range)));
    final values = [for (final v in t.values) v ?? 0.0];
    final hi =
        t.highlight ?? values.indexOf(values.reduce((a, b) => a > b ? a : b));
    return MfCard(
      padding: _pad(wide),
      onTap: () => context.go(Routes.insightDetail(InsightMetric.sleep.id)),
      semanticLabel: context.l10n.insOpenTrend(InsightMetric.sleep.label),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  InsightMetric.sleep.label,
                  style: context.type.section,
                ),
              ),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${t.headline} ',
                      style: context.type.cardTitle.tabular,
                    ),
                    TextSpan(
                      text: t.headlineCaption,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfBarChart(
            key: ValueKey(range),
            values: values,
            highlight: hi,
            height: wide ? 96 : 80,
            max: 8.2,
            semanticLabel: t.semantic,
          ),
          const SizedBox(height: 12),
          Text(t.reading, style: context.type.caption.copyWith(color: c.tx2)),
        ],
      ),
    );
  }
}

// ── Stress and energy tiles ────────────────────────────────────────────────

/// Compact tile: value, sparkline and a neutral comparison with the usual.
class MetricTile extends ConsumerWidget {
  const MetricTile({super.key, required this.metric, required this.range});
  final InsightMetric metric;
  final InsightsRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = ref.watch(metricTrendProvider((metric, range)));
    return MfCard(
      padding: const EdgeInsets.all(16),
      onTap: () => context.go(Routes.insightDetail(metric.id)),
      semanticLabel: context.l10n.insOpenTrend(metric.label),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MfIcon(metric.icon, size: 20, color: c.pri),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  metric.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.type.cardTitle,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${t.headline} ',
                  style: context.type.h3.tabular,
                ),
                TextSpan(
                  text: context.l10n.insOutOfFive,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Semantics(
            label: t.semantic,
            child: ExcludeSemantics(
              child: MfLineChart(
                key: ValueKey(range),
                series: t.values,
                min: metric.min,
                max: metric.max,
                height: 44,
                gridLines: 1,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            t.baselineReady
                ? t.baselineSentence
                : context.l10n.insUsualFormingProgress(t.baselineProgress),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

/// Stress and energy side by side (stacks below 300 px).
class StressEnergyRow extends StatelessWidget {
  const StressEnergyRow({super.key, required this.range});
  final InsightsRange range;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final a = MetricTile(metric: InsightMetric.stress, range: range);
        final b = MetricTile(metric: InsightMetric.energy, range: range);
        if (box.maxWidth < 300) {
          return Column(children: [a, const SizedBox(height: 12), b]);
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(child: a),
              const SizedBox(width: 12),
              Expanded(child: b),
            ],
          ),
        );
      },
    );
  }
}

// ── Heatmaps ───────────────────────────────────────────────────────────────

class _HeatGrid extends StatelessWidget {
  const _HeatGrid({required this.levels, required this.semantic});
  final List<int> levels;
  final String semantic;

  @override
  Widget build(BuildContext context) {
    final cols = levels.length > 28 ? 14 : 7;
    const gap = 6.0;
    final cellMax = cols == 7 ? 34.0 : 22.0;
    return LayoutBuilder(
      builder: (context, box) {
        final w = math.min(box.maxWidth, cols * cellMax + gap * (cols - 1));
        return Align(
          alignment: AlignmentDirectional.centerStart,
          child: SizedBox(
            width: w,
            child: MfHeatmap(
              levels: levels,
              columns: cols,
              gap: gap,
              semanticLabel: semantic,
            ),
          ),
        );
      },
    );
  }
}

class _HeatLegend extends StatelessWidget {
  const _HeatLegend({required this.more});
  final String more;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final s = context.type.caption.copyWith(color: c.tx2);
    Widget cell(double k) => Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: k == 0 ? c.sf2 : Color.lerp(c.sf, c.pri, k),
        borderRadius: BorderRadius.circular(4),
      ),
    );
    return ExcludeSemantics(
      child: Wrap(
        spacing: 6,
        runSpacing: 6,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Text(context.l10n.insHeatLess, style: s),
          cell(0),
          cell(.22),
          cell(.48),
          cell(.74),
          cell(1),
          Text(more, style: s),
        ],
      ),
    );
  }
}

/// Practice heatmap (MOB / Insights / Overview).
class PracticeHeatmapCard extends ConsumerWidget {
  const PracticeHeatmapCard({
    super.key,
    required this.range,
    this.wide = false,
  });
  final InsightsRange range;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final levels = ref.watch(heatmapProvider((InsightMetric.practice, range)));
    final days = levels.where((l) => l > 0).length;
    final l = context.l10n;
    return MfCard(
      padding: _pad(wide),
      onTap: () => context.go(Routes.insightDetail(InsightMetric.practice.id)),
      semanticLabel: l.insOpenTrend(InsightMetric.practice.label),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  InsightMetric.practice.label,
                  style: context.type.section,
                ),
              ),
              Text(
                rangeCaption(range),
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _HeatGrid(
            levels: levels,
            semantic: l.insPracticeHeatSemantics(days, levels.length),
          ),
          const SizedBox(height: 12),
          _HeatLegend(more: l.insHeatMoreMinutes),
        ],
      ),
    );
  }
}

/// Check-in consistency: done or not, never a streak to lose.
class CheckinConsistencyCard extends ConsumerWidget {
  const CheckinConsistencyCard({
    super.key,
    required this.range,
    this.wide = false,
  });
  final InsightsRange range;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final levels = ref.watch(heatmapProvider((InsightMetric.checkins, range)));
    final days = levels.where((l) => l > 0).length;
    final l = context.l10n;
    return MfCard(
      padding: _pad(wide),
      onTap: () => context.go(Routes.insightDetail(InsightMetric.checkins.id)),
      semanticLabel: l.insOpenTrend(l.insCheckinConsistency),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  l.insCheckinConsistency,
                  style: context.type.section,
                ),
              ),
              Text(
                l.insDaysOfTotal(days, levels.length),
                style: context.type.caption.copyWith(color: c.tx2).tabular,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _HeatGrid(
            levels: levels,
            semantic: l.insCheckinHeatSemantics(days, levels.length),
          ),
          const SizedBox(height: 12),
          Text(
            l.insMissedDaysNote,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

// ── Goals ──────────────────────────────────────────────────────────────────

class GoalsCard extends ConsumerWidget {
  const GoalsCard({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final goals = ref.watch(goalsProvider);
    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.insPersonalGoals, style: context.type.section),
          for (final g in goals) ...[
            const SizedBox(height: 12),
            MergeSemantics(
              child: Row(
                children: [
                  MfProgressRing(
                    value: g.progress,
                    size: 48,
                    label: context.l10n.insGoalSemantics(g.title, g.caption),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(g.title, style: context.type.cardTitle),
                        Text(
                          g.caption,
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Insight with explainability (§9.4) ─────────────────────────────────────

class InsightCard extends StatefulWidget {
  const InsightCard({
    super.key,
    required this.insight,
    this.wide = false,
    this.initiallyOpen = false,
  });
  final Insight insight;
  final bool wide;
  final bool initiallyOpen;

  @override
  State<InsightCard> createState() => _InsightCardState();
}

class _InsightCardState extends State<InsightCard> {
  late bool _open = widget.initiallyOpen;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final i = widget.insight;
    final l = context.l10n;

    Widget fact(String label, String body) => Padding(
      padding: const EdgeInsetsDirectional.only(top: 12),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(), style: t.eyebrow.copyWith(color: c.tx2)),
            const SizedBox(height: 4),
            Text(body, style: t.bodySmall),
          ],
        ),
      ),
    );

    return MfCard(
      padding: _pad(widget.wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(i.metric.icon, size: MfTileSize.small),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(i.title, style: t.cardTitle),
                    const SizedBox(height: 4),
                    Text(i.body, style: t.bodySmall.copyWith(color: c.tx2)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          MfPressable(
            onTap: () => setState(() => _open = !_open),
            semanticLabel: _open ? l.insHideHowWorkedOut : l.insHowWorkedOut,
            pressScale: 1,
            borderRadius: BorderRadius.circular(10),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      l.insHowWorkedOut,
                      style: t.label.copyWith(color: c.pri),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _open ? .5 : 0,
                    duration: context.motion(MfMotion.component),
                    child: MfIcon(Symbols.expand_more, size: 20, color: c.pri),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: context.motion(MfMotion.component),
            curve: MfMotion.standard,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const MfDivider(),
                      fact(l.insFactUsed, i.used),
                      fact(l.insFactWhen, i.when),
                      fact(l.insFactMayMean, i.mayIndicate),
                      fact(l.insFactCannotTell, i.cannotEstablish),
                      const SizedBox(height: 4),
                    ],
                  ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton.soft(
              label: i.nextLabel,
              trailingIcon: Symbols.arrow_forward,
              onPressed: () => context.go(i.nextRoute),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Review prompt (links to care) ──────────────────────────────────────────

/// Shown when a pattern meets a review rule (§9.3). A suggestion only;
/// "Not now" removes it without consequence.
class ReviewPromptCard extends ConsumerWidget {
  const ReviewPromptCard({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final p = ref.watch(reviewPromptProvider);
    if (p == null) return const SizedBox.shrink();
    return MfCard(
      variant: MfCardVariant.soft,
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MfIconTile(Symbols.person_search, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.title, style: context.type.cardTitle),
                    const SizedBox(height: 4),
                    Text(
                      p.body,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfButton.secondary(
                label: p.nextLabel,
                icon: Symbols.person_search,
                onPressed: () => context.go(p.nextRoute),
              ),
              MfButton.ghost(
                label: context.l10n.insNotNow,
                onPressed: () =>
                    ref.read(reviewPromptProvider.notifier).dismiss(),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            p.note.isEmpty ? context.l10n.insReviewPromptNote : p.note,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

// ── Summary tiles (web, report) ────────────────────────────────────────────

class StatTile extends StatelessWidget {
  const StatTile({
    super.key,
    required this.value,
    required this.label,
    this.dense = false,
  });
  final String value;
  final String label;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: EdgeInsets.all(dense ? 16 : 20),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value,
                maxLines: 1,
                style: (dense ? context.type.h3 : context.type.h2).tabular,
              ),
            ),
            const SizedBox(height: 4),
            Text(label, style: context.type.caption.copyWith(color: c.tx2)),
          ],
        ),
      ),
    );
  }
}

/// Three (or four) stat tiles in one row (.grid3).
class StatRow extends StatelessWidget {
  const StatRow({super.key, required this.tiles, this.gap = 8});
  final List<StatTile> tiles;
  final double gap;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) SizedBox(width: gap),
          Expanded(child: tiles[i]),
        ],
      ],
    ),
  );
}
