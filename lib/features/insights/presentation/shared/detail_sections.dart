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

EdgeInsets _pad(bool wide) => EdgeInsets.all(wide ? 24 : 20);

/// Everything the detail page needs for one metric and range, from
/// `GET /insights/metrics/{metric}` (blank while it loads).
class DetailData {
  DetailData(WidgetRef ref, this.metric)
    : range = ref.watch(detailRangeProvider),
      table = ref.watch(tableViewProvider),
      compareOn = ref.watch(compareProvider) {
    final detail = ref.watch(metricDetailProvider((metric, range))).value;
    info =
        detail?.info ??
        const MetricInfo(
          source: '',
          scale: '',
          cannotShow: '',
          related: [],
          nextStep: '',
        );
    trend = detail?.trend ?? MetricTrend.placeholder(metric, range);
    compare = compareOn && metric.kind == ChartKind.line
        ? detail?.compare
        : null;
  }

  final InsightMetric metric;
  final InsightsRange range;
  late final MetricInfo info;
  final bool table;
  final bool compareOn;
  late final MetricTrend trend;
  late final MetricTrend? compare;

  bool get canCompare =>
      info.compareWith != null && metric.kind == ChartKind.line;

  String get title => compare == null
      ? metric.label
      : l10n.insMetricAndMetric(
          metric.label,
          compare!.metric.label.toLowerCase(),
        );
}

/// Chart (or table) with legend and the one-sentence reading.
class DetailChartCard extends StatelessWidget {
  const DetailChartCard({super.key, required this.d, this.wide = false});
  final DetailData d;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = d.trend;
    final ev = t.events.isEmpty ? null : t.events.first;
    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!d.table) ...[
            TrendLegend(trend: t, compare: d.compare),
            const SizedBox(height: 12),
          ],
          AnimatedSwitcher(
            duration: context.motion(MfMotion.component),
            child: d.table
                ? TrendTable(key: const ValueKey('table'), trend: t)
                : TrendChart(
                    key: ValueKey(('chart', t.range, d.compare?.metric)),
                    trend: t,
                    compare: d.compare,
                    height: wide ? 220 : 170,
                  ),
          ),
          const SizedBox(height: 12),
          if (ev != null && !d.table)
            ChartTip(tip: ev.tip, note: ev.note)
          else if (ev != null)
            Text(
              context.l10n.insEventLine(ev.tip, ev.note),
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          if (ev == null || d.compare == null) ...[
            if (ev != null) const SizedBox(height: 8),
            Text(
              t.reading,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ],
        ],
      ),
    );
  }
}

/// Toggle for the compared metric (cyan dashed line).
class CompareChip extends ConsumerWidget {
  const CompareChip({super.key, required this.d});
  final DetailData d;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!d.canCompare) return const SizedBox.shrink();
    final other = d.info.compareWith!;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          context.l10n.insCompareWith,
          style: context.type.label.copyWith(color: context.mf.tx2),
        ),
        MfChip(
          label: other.label,
          icon: other.icon,
          selected: d.compareOn,
          onTap: () => ref.read(compareProvider.notifier).toggle(),
        ),
      ],
    );
  }
}

/// Average against the person's own usual (§9.2: relative to baseline).
class BaselineCard extends StatelessWidget {
  const BaselineCard({super.key, required this.d, this.wide = false});
  final DetailData d;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final t = d.trend;
    final m = d.metric;
    if (!t.baselineReady) {
      final parts = t.baselineProgress.split(' ');
      final done = double.tryParse(parts.first) ?? 0;
      final total = double.tryParse(parts.length > 2 ? parts[2] : '') ?? 1;
      return MfCard(
        padding: _pad(wide),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const MfIconTile(Symbols.hourglass_top, size: MfTileSize.small),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l.insUsualFormingTitle,
                    style: context.type.cardTitle,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              l.insUsualFormingBody(m.label.toLowerCase()),
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 12),
            MfProgressBar(
              value: done / total,
              label: l.insUsualRangeProgress(t.baselineProgress),
            ),
            const SizedBox(height: 6),
            Text(
              t.baselineProgress,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ],
        ),
      );
    }
    final usual = m == InsightMetric.checkins
        ? l.insDaysAWeek(
            t.baseline.toStringAsFixed(t.baseline % 1 == 0 ? 0 : 1),
          )
        : m.kind == ChartKind.bars
        ? l.insPerWeek(m.format(t.baseline, InsightsRange.month))
        : m.format(t.baseline, InsightsRange.month);
    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.insComparedWithUsual, style: context.type.section),
          const SizedBox(height: 12),
          Wrap(
            spacing: 32,
            runSpacing: 12,
            children: [
              _figure(
                context,
                t.headline,
                '${t.headlineCaption[0].toUpperCase()}${t.headlineCaption.substring(1)}',
              ),
              _figure(context, usual, l.insYourUsual),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            t.baselineSentence,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 4),
          Text(
            l.insUsualExplained,
            style: context.type.caption.copyWith(color: c.tx3),
          ),
        ],
      ),
    );
  }

  Widget _figure(BuildContext context, String v, String l) => MergeSemantics(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(v, style: context.type.h3.tabular),
        Text(l, style: context.type.caption.copyWith(color: context.mf.tx2)),
      ],
    ),
  );
}

/// What it used, what it shows, what it does not show (§9.4).
class ExplainCard extends StatelessWidget {
  const ExplainCard({super.key, required this.d, this.wide = false});
  final DetailData d;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final cmp = d.compare;
    final l = context.l10n;
    final shows = d.info.mayMean.isEmpty
        ? l.insTwoSentences(d.trend.reading, d.trend.baselineSentence)
        : d.info.mayMean;
    final used = [
      d.info.dataUsed,
      d.info.collectedWhen,
      if (cmp != null && d.info.compareNote != null) d.info.compareNote!,
    ].where((s) => s.isNotEmpty).join(' ');

    Widget block(String h, String b, {bool first = false}) => Padding(
      padding: EdgeInsetsDirectional.only(top: first ? 0 : 16),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(header: true, child: Text(h, style: t.section)),
            const SizedBox(height: 8),
            Text(b, style: t.bodySmall.copyWith(color: c.tx2)),
          ],
        ),
      ),
    );

    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          block(l.insExplainShows, shows, first: true),
          block(l.insExplainNotShow, d.info.cannotShow),
          block(l.insFactUsed, used),
          block(l.insExplainNext, d.info.nextStep),
        ],
      ),
    );
  }
}

/// Things the person noted, drawn as markers on the chart.
class EventsCard extends StatelessWidget {
  const EventsCard({super.key, required this.d, this.wide = false});
  final DetailData d;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final events = d.trend.events;
    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.insThingsNoted, style: context.type.section),
          const SizedBox(height: 4),
          if (events.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 8),
              child: Text(
                context.l10n.insNothingNoted,
                style: context.type.bodySmall.copyWith(color: c.tx2),
              ),
            )
          else
            for (final e in events)
              MfListRow(
                leading: Container(
                  width: 4,
                  height: 32,
                  decoration: BoxDecoration(
                    color: c.coral,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                title: e.tip,
                subtitle: e.note,
              ),
        ],
      ),
    );
  }
}

/// Activities that relate to this metric, each one tappable.
class RelatedActivitiesCard extends StatelessWidget {
  const RelatedActivitiesCard({super.key, required this.d, this.wide = false});
  final DetailData d;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final list = d.info.related;
    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            list.isEmpty ? l.insKeepItGoing : l.insRelatedActivities,
            style: context.type.section,
          ),
          const SizedBox(height: 4),
          if (list.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              d.info.nextStep,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: MfButton.soft(
                label: l.insCheckInNow,
                icon: Symbols.mood,
                onPressed: () => context.go(Routes.checkIn),
              ),
            ),
          ] else
            for (var i = 0; i < list.length; i++) ...[
              if (i > 0) const MfDivider(),
              MfListRow(
                icon: list[i].icon,
                iconTone: MfTone.primary,
                title: list[i].title,
                subtitle: l.insActivityMeta(
                  list[i].minutes,
                  list[i].category.label,
                ),
                onTap: () => context.go(Routes.activity(list[i].id)),
              ),
            ],
        ],
      ),
    );
  }
}

/// Opens the report flow; nothing is shared until the person consents there.
class ShareViewButton extends StatelessWidget {
  const ShareViewButton({super.key, this.expand = true});
  final bool expand;

  @override
  Widget build(BuildContext context) => MfButton.secondary(
    label: context.l10n.insShareView,
    icon: Symbols.ios_share,
    expand: expand,
    onPressed: () => context.go(Routes.report),
  );
}
