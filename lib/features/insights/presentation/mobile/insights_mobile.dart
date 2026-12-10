import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';
import '../shared/insight_cards.dart';
import '../shared/insights_states.dart';
import '../../../../core/flags/build_flags.dart';

/// MOB / Insights / Overview, with the Loading, Empty, Insufficient Data and
/// Error states from InsightsFlow.
class InsightsMobile extends ConsumerWidget {
  const InsightsMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final state = ref.watch(insightsDataProvider);

    final body = switch (state) {
      InsightsDataState.ready => const _Overview(),
      InsightsDataState.loading => const SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        padding: EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
        child: InsightsLoading(),
      ),
      _ => LayoutBuilder(
        builder: (context, box) => SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(24, 8, 24, 96),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: (box.maxHeight - 104).clamp(0, 1e6),
            ),
            child: Center(child: InsightsMessage(state: state)),
          ),
        ),
      ),
    };

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onLongPress: designPreviews
                          ? () => showInsightsStatePicker(context, ref)
                          : null,
                      child: Semantics(
                        header: true,
                        child: Text(
                          context.l10n.insTitle,
                          style: context.type.h2,
                        ),
                      ),
                    ),
                  ),
                  MfIconButton(
                    icon: Symbols.summarize,
                    label: context.l10n.insReportWeekly,
                    onPressed: () => context.go(Routes.report),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AnimatedSwitcher(
                duration: context.motion(MfMotion.screen),
                child: KeyedSubtree(key: ValueKey(state), child: body),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Overview extends ConsumerWidget {
  const _Overview();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final range = ref.watch(insightsRangeProvider);
    final insights = ref.watch(insightsProvider);
    var i = 0;
    Widget rise(Widget w) => MfRise(index: i < 6 ? i++ : 6, child: w);

    final children = <Widget>[
      rise(
        RangeTabs(
          value: range,
          onChanged: ref.read(insightsRangeProvider.notifier).set,
        ),
      ),
      rise(MoodTrendCard(range: range)),
      rise(SleepCard(range: range)),
      rise(StressEnergyRow(range: range)),
      rise(PracticeHeatmapCard(range: range)),
      rise(CheckinConsistencyCard(range: range)),
      rise(const GoalsCard()),
      rise(
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 8),
          child: Semantics(
            header: true,
            child: Text(
              context.l10n.insWhatWeNoticed,
              style: context.type.section,
            ),
          ),
        ),
      ),
      for (final x in insights) rise(InsightCard(insight: x)),
      rise(const ReviewPromptCard()),
      rise(
        Text(
          context.l10n.insOverviewFootnote,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ),
    ];

    return ListView.separated(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
      itemCount: children.length,
      separatorBuilder: (_, _) => const SizedBox(height: 16),
      itemBuilder: (_, k) => children[k],
    );
  }
}
