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
import '../shared/insight_cards.dart';
import '../shared/insights_states.dart';
import '../../../../core/flags/build_flags.dart';

/// Insights on tablet and desktop: summary tiles, then the trends beside
/// "What we noticed", then the consistency cards in an auto-fitting grid.
class InsightsWeb extends ConsumerWidget {
  const InsightsWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final state = ref.watch(insightsDataProvider);
    final range = ref.watch(insightsRangeProvider);
    final pad = MfBreakpoints.margin(context.mfSize);

    final body = switch (state) {
      InsightsDataState.ready => _Dashboard(range: range),
      InsightsDataState.loading => const InsightsLoading(wide: true),
      _ => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: MfCard(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
            child: InsightsMessage(state: state),
          ),
        ),
      ),
    };

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: context.l10n.insTitle,
                subtitle: context.l10n.insWebSubtitle,
                actions: [
                  if (state == InsightsDataState.ready)
                    SizedBox(
                      width: 300,
                      child: RangeTabs(
                        value: range,
                        onChanged: ref.read(insightsRangeProvider.notifier).set,
                      ),
                    ),
                  MfButton.secondary(
                    label: context.l10n.insReportWeekly,
                    icon: Symbols.summarize,
                    onPressed: () => context.go(Routes.report),
                  ),
                  if (designPreviews)
                    MfIconButton(
                      icon: Symbols.tune,
                      label: context.l10n.insPreviewStates,
                      variant: MfIconButtonVariant.surface,
                      onPressed: () => showInsightsStatePicker(context, ref),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            AnimatedSwitcher(
              duration: context.motion(MfMotion.screen),
              child: KeyedSubtree(key: ValueKey(state), child: body),
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                context.l10n.insOverviewFootnote,
                textAlign: TextAlign.center,
                style: context.type.caption.copyWith(color: c.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dashboard extends ConsumerWidget {
  const _Dashboard({required this.range});
  final InsightsRange range;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(summaryProvider(range));
    final insights = ref.watch(insightsProvider);

    final trends = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MoodTrendCard(range: range, wide: true),
        const SizedBox(height: 24),
        StressEnergyRow(range: range),
        const SizedBox(height: 24),
        SleepCard(range: range, wide: true),
      ],
    );

    final noticed = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            context.l10n.insWhatWeNoticed,
            style: context.type.section,
          ),
        ),
        const SizedBox(height: 12),
        for (final x in insights) ...[
          InsightCard(insight: x, wide: true),
          const SizedBox(height: 16),
        ],
        const ReviewPromptCard(wide: true),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfRise(
          index: 1,
          child: MfAutoGrid(
            minItemWidth: 180,
            gap: 16,
            children: [
              StatTile(
                value: s.checkIns,
                label: context.l10n.insStatCheckinDays,
              ),
              StatTile(value: s.practice, label: context.l10n.insStatPractice),
              StatTile(value: s.sleep, label: context.l10n.insStatAverageSleep),
              StatTile(value: s.mood, label: context.l10n.insStatAverageMood),
            ],
          ),
        ),
        const SizedBox(height: 24),
        MfRise(
          index: 2,
          child: LayoutBuilder(
            builder: (context, box) {
              if (box.maxWidth < 880) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [trends, const SizedBox(height: 24), noticed],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: trends),
                  const SizedBox(width: 24),
                  Expanded(flex: 2, child: noticed),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 24),
        MfRise(
          index: 3,
          child: MfAutoGrid(
            maxColumns: 3,
            children: [
              PracticeHeatmapCard(range: range, wide: true),
              CheckinConsistencyCard(range: range, wide: true),
              const GoalsCard(wide: true),
            ],
          ),
        ),
      ],
    );
  }
}
