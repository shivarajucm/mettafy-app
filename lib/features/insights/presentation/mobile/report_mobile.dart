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
import '../shared/report_widgets.dart';

/// MOB / Insights / Weekly Report, followed by sharing with a professional.
/// Full screen on phones (no bottom bar).
class ReportMobile extends ConsumerWidget {
  const ReportMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final draft = ref.watch(reportProvider);
    return MfPhonePage(
      topBar: MfTopBar(
        onBack: () => context.go(Routes.insights),
        titleWidget: Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                reportTitle(draft.range),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.section,
              ),
              Text(
                draft.range.period,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        actions: [
          MfIconButton(
            icon: Symbols.download,
            label: context.l10n.insDownloadPdf,
            onPressed: () => exportReport(context, ref),
          ),
        ],
      ),
      children: [
        MfRise(
          child: RangeTabs(
            value: draft.range,
            onChanged: ref.read(reportProvider.notifier).setRange,
          ),
        ),
        const MfRise(index: 1, child: ReportPreview()),
        const MfRise(index: 2, child: ReportShareCard()),
      ],
    );
  }
}
