import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';
import '../shared/detail_sections.dart';
import '../shared/insight_cards.dart';
import '../shared/insights_states.dart';

/// Detailed trend on tablet and desktop: chart, comparison and notes on the
/// left; explanation and related activities in a 360 px right column.
class InsightDetailWeb extends ConsumerWidget {
  const InsightDetailWeb({super.key, required this.metric});
  final InsightMetric metric;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(detailStateProvider(metric));
    final d = DetailData(ref, metric);
    final ready = state == InsightsDataState.ready;
    final pad = MfBreakpoints.margin(context.mfSize);

    final Widget body;
    if (state == InsightsDataState.loading) {
      body = const InsightsLoading(wide: true);
    } else if (!ready) {
      body = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: MfCard(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: InsightsMessage(state: state),
          ),
        ),
      );
    } else {
      final main = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DetailChartCard(d: d, wide: true),
          if (d.canCompare) ...[const SizedBox(height: 16), CompareChip(d: d)],
          const SizedBox(height: 24),
          BaselineCard(d: d, wide: true),
          const SizedBox(height: 24),
          EventsCard(d: d, wide: true),
        ],
      );
      final side = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExplainCard(d: d, wide: true),
          const SizedBox(height: 24),
          RelatedActivitiesCard(d: d, wide: true),
        ],
      );
      body = MfRise(
        index: 1,
        child: LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 880) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [main, const SizedBox(height: 24), side],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: main),
                const SizedBox(width: 24),
                SizedBox(width: MfBreakpoints.rightPanelMax, child: side),
              ],
            );
          },
        ),
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfBreadcrumbs(
                    [context.l10n.insTitle, metric.label],
                    onTap: (i) {
                      if (i == 0) context.go(Routes.insights);
                    },
                  ),
                  const SizedBox(height: 8),
                  MfPageHeader(
                    title: ready ? d.title : metric.label,
                    subtitle: context.l10n.insDetailSubtitle(
                      d.info.source,
                      '${d.range.period[0].toUpperCase()}${d.range.period.substring(1)}',
                    ),
                    actions: ready
                        ? [
                            SizedBox(
                              width: 300,
                              child: RangeTabs(
                                value: d.range,
                                onChanged: ref
                                    .read(detailRangeProvider.notifier)
                                    .set,
                              ),
                            ),
                            MfButton.secondary(
                              label: d.table
                                  ? context.l10n.insViewAsChart
                                  : context.l10n.insViewAsTable,
                              icon: d.table
                                  ? Symbols.show_chart
                                  : Symbols.table_rows,
                              onPressed: () =>
                                  ref.read(tableViewProvider.notifier).toggle(),
                            ),
                            const ShareViewButton(expand: false),
                          ]
                        : const [],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: context.motion(MfMotion.screen),
              child: KeyedSubtree(key: ValueKey(state), child: body),
            ),
          ],
        ),
      ),
    );
  }
}
