import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/insights_repository.dart';
import '../shared/insight_cards.dart';
import '../shared/report_widgets.dart';

/// Report on tablet and desktop: the report on the left, choices for
/// sharing it in a right column.
class ReportWeb extends ConsumerWidget {
  const ReportWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final draft = ref.watch(reportProvider);
    final pad = MfBreakpoints.margin(context.mfSize);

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
                    [context.l10n.insTitle, reportTitle(draft.range)],
                    onTap: (i) {
                      if (i == 0) context.go(Routes.insights);
                    },
                  ),
                  const SizedBox(height: 8),
                  MfPageHeader(
                    title: reportTitle(draft.range),
                    subtitle: context.l10n.insReportSubtitle(
                      '${draft.range.period[0].toUpperCase()}${draft.range.period.substring(1)}',
                    ),
                    actions: [
                      SizedBox(
                        width: 300,
                        child: RangeTabs(
                          value: draft.range,
                          onChanged: ref.read(reportProvider.notifier).setRange,
                        ),
                      ),
                      MfButton.secondary(
                        label: context.l10n.insDownloadPdfShort,
                        icon: Symbols.download,
                        onPressed: () => exportReport(context, ref),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 880) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ReportPreview(wide: true),
                        SizedBox(height: 24),
                        ReportShareCard(wide: true),
                      ],
                    );
                  }
                  return const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: ReportPreview(wide: true)),
                      SizedBox(width: 24),
                      SizedBox(width: 420, child: ReportShareCard(wide: true)),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
