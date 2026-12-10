import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';
import '../shared/detail_sections.dart';
import '../shared/insight_cards.dart';
import '../shared/insights_states.dart';

/// MOB / Insights / Detailed Trend.
class InsightDetailMobile extends ConsumerWidget {
  const InsightDetailMobile({super.key, required this.metric});
  final InsightMetric metric;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final state = ref.watch(detailStateProvider(metric));
    final d = DetailData(ref, metric);
    final ready = state == InsightsDataState.ready;

    final Widget body;
    if (state == InsightsDataState.loading) {
      body = const SingleChildScrollView(
        padding: EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
        child: InsightsLoading(),
      );
    } else if (!ready) {
      body = SingleChildScrollView(
        padding: const EdgeInsetsDirectional.fromSTEB(24, 48, 24, 96),
        child: InsightsMessage(state: state),
      );
    } else {
      var i = 0;
      Widget rise(Widget w) => MfRise(index: i < 6 ? i++ : 6, child: w);
      final children = [
        rise(
          RangeTabs(
            value: d.range,
            onChanged: ref.read(detailRangeProvider.notifier).set,
          ),
        ),
        rise(DetailChartCard(d: d)),
        if (d.canCompare) rise(CompareChip(d: d)),
        rise(BaselineCard(d: d)),
        rise(ExplainCard(d: d)),
        rise(EventsCard(d: d)),
        rise(RelatedActivitiesCard(d: d)),
        rise(const ShareViewButton()),
      ];
      body = ListView.separated(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
        itemCount: children.length,
        separatorBuilder: (_, _) => const SizedBox(height: 16),
        itemBuilder: (_, k) => children[k],
      );
    }

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            MfTopBar(
              title: ready ? d.title : metric.label,
              onBack: () => context.go(Routes.insights),
              actions: [
                if (ready)
                  MfIconButton(
                    icon: d.table ? Symbols.show_chart : Symbols.table_rows,
                    label: d.table
                        ? context.l10n.insViewAsChart
                        : context.l10n.insViewAsTable,
                    onPressed: () =>
                        ref.read(tableViewProvider.notifier).toggle(),
                  ),
              ],
            ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
