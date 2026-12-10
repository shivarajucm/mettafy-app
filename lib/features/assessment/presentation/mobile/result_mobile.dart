import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/interpretation.dart';
import '../shared/assess_widgets.dart';
import '../shared/result_view.dart';

/// MOB / Result — headline and calm range first, then next steps, with the
/// screening boundary stated every time.
class ResultMobile extends ConsumerWidget {
  const ResultMobile({super.key, required this.view});
  final ResultView view;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final ins = view.instrument;
    final record = view.record;
    final copy = view.copy;

    return MfPhonePage(
      topBar: MfTopBar(
        backLabel: l.assessBackToAssessments,
        onBack: () => context.go(Routes.assess),
        titleWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Semantics(
              header: true,
              child: Text(
                ins.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.section,
              ),
            ),
            Text(
              fmtLongDate(view.date),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ],
        ),
        actions: [
          if (record != null)
            MfIconButton(
              icon: Symbols.ios_share,
              label: l.assessShareTitle,
              onPressed: () => showShareSheet(context, ref, record),
            ),
        ],
      ),
      children: [
        MfRise(
          child: ResultHeroCard(copy: copy, result: view.result),
        ),
        if (view.newerSession != null) NewerSessionBanner(view: view),
        if (record?.sharedWith != null) SharedStatusBanner(record: record!),
        if (copy.review) const ReviewCard(),
        Padding(
          padding: const EdgeInsetsDirectional.only(top: 4),
          child: Semantics(
            header: true,
            child: Text(
              copy.nextLabel.toUpperCase(),
              style: context.type.eyebrow.copyWith(color: c.tx2),
            ),
          ),
        ),
        NextStepsCard(instrument: ins, steps: copy.steps),
        AssessInfoNote(
          notDiagnosisNote(ins),
          link: l.assessHowWorkedOut,
          onLink: () => showHowWorkedOut(context, ins, record),
        ),
        if (record != null) ResultTrendCard(record: record),
        if (record != null) EarlierResultLine(record: record),
      ],
    );
  }
}
