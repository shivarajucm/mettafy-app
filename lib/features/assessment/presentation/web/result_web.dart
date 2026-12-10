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
import '../../../care/data/care_repository.dart' show myProfessionalProvider;
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_widgets.dart';
import '../shared/result_view.dart';

/// WEB / Result — the result and its meaning on the left; sharing, how it is
/// worked out and earlier results in the right panel.
class ResultWeb extends ConsumerWidget {
  const ResultWeb({super.key, required this.view});
  final ResultView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final ins = view.instrument;
    final record = view.record;
    final copy = view.copy;
    final complete = view.outcome != ResultOutcome.incomplete;

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ResultHeroCard(copy: copy, result: view.result, wide: true),
        if (view.newerSession != null) ...[
          const SizedBox(height: 16),
          NewerSessionBanner(view: view),
        ],
        if (copy.review) ...[const SizedBox(height: 24), const ReviewCard()],
        if (complete) ...[
          const SizedBox(height: 24),
          _MeaningCard(instrument: ins),
        ],
        const SizedBox(height: 24),
        MfSectionHeader(copy.nextLabel),
        const SizedBox(height: 12),
        NextStepsCard(instrument: ins, steps: copy.steps),
      ],
    );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (record != null) ...[
          _ShareCard(view: view),
          const SizedBox(height: 24),
        ],
        AssessInfoNote(
          notDiagnosisNote(ins),
          link: l.assessHowWorkedOut,
          onLink: () => showHowWorkedOut(context, ins, record),
        ),
        if (record != null) ...[
          ResultTrendCard(record: record, gapBefore: 24),
          const SizedBox(height: 24),
          MfCard(
            padding: const EdgeInsets.all(20),
            child: EarlierResultLine(record: record),
          ),
        ],
      ],
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: MfBreadcrumbs(
                [l.assessAssessments, ins.title, l.assessResultCrumb],
                onTap: (i) => context.go(
                  i == 0 ? Routes.assess : Routes.instrument(ins.id),
                ),
              ),
            ),
            const SizedBox(height: 16),
            MfPageHeader(
              eyebrow: l.assessResultEyebrow(fmtLongDate(view.date)),
              title: ins.title,
              actions: [
                MfButton.secondary(
                  label: l.assessHistoryLink,
                  icon: Symbols.history,
                  onPressed: () => context.go(Routes.assessHistory),
                ),
                if (record != null)
                  MfButton.secondary(
                    label: l.assessShareTitle,
                    icon: Symbols.ios_share,
                    onPressed: () => showShareSheet(context, ref, record),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            MfRise(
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
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                l.assessResultFooter,
                style: context.type.caption.copyWith(color: c.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What it means / what it does not mean, side by side.
class _MeaningCard extends StatelessWidget {
  const _MeaningCard({required this.instrument});
  final Instrument instrument;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    Widget col(String title, IconData icon, List<String> lines) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.type.cardTitle),
        ),
        const SizedBox(height: 8),
        for (final line in lines)
          Padding(
            padding: const EdgeInsetsDirectional.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 1),
                  child: MfIcon(icon, size: 18, color: c.tx2),
                ),
                const SizedBox(width: 8),
                Expanded(child: Text(line, style: context.type.bodySmall)),
              ],
            ),
          ),
      ],
    );
    final l = context.l10n;
    final means = col(l.assessMeansTitle, Symbols.check, [
      l.assessMeans1,
      l.assessMeans2(timeframePhrase(instrument)),
      l.assessMeans3,
    ]);
    final notMeans = col(l.assessNotMeansTitle, Symbols.remove, [
      l.assessNotMeans1,
      l.assessNotMeans2,
      l.assessNotMeans3,
    ]);
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: LayoutBuilder(
        builder: (context, box) {
          if (box.maxWidth < 520) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [means, const SizedBox(height: 16), notMeans],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: means),
              const SizedBox(width: 24),
              Expanded(child: notMeans),
            ],
          );
        },
      ),
    );
  }
}

class _ShareCard extends ConsumerWidget {
  const _ShareCard({required this.view});
  final ResultView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final record = view.record!;
    if (record.sharedWith != null) return SharedStatusBanner(record: record);
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ShareTargetHeading(
            pro: ref.watch(myProfessionalProvider),
            header: true,
          ),
          const SizedBox(height: 12),
          Text(
            l.assessShareCardBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          MfButton.soft(
            label: l.assessShareTitle,
            expand: true,
            onPressed: () => showShareSheet(context, ref, record),
          ),
        ],
      ),
    );
  }
}
