import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/report_parts.dart';

class RunReportMobile extends StatelessWidget {
  const RunReportMobile({super.key, required this.r});
  final EngineReport r;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Material(
      color: context.mf.bg,
      child: SafeArea(
        child: Column(
          children: [
            MfTopBar(
              title: l.engReportTitle,
              onBack: () => context.go(Routes.assess),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 32),
                children: [
                  Text(r.pathwayName, style: context.type.h2),
                  const SizedBox(height: 12),
                  if (r.safety) ...[
                    const ReportSafetyCard(),
                    const SizedBox(height: 12),
                  ],
                  if (r.requiresReview) ...[
                    const ReportReviewNote(),
                    const SizedBox(height: 12),
                  ],
                  if (r.narrative != null) ReportNarrative(n: r.narrative!),
                  ReportScreening(r: r),
                  ReportTasks(
                    r: r,
                    section: 'cognitive',
                    title: l.engSectionTasks,
                  ),
                  ReportTasks(
                    r: r,
                    section: 'speech',
                    title: l.engSectionSpeech,
                  ),
                  ReportTasks(
                    r: r,
                    section: 'audiovisual',
                    title: l.engSectionVideo,
                  ),
                  ReportSuggestions(r: r),
                  ReportMissingAndQuality(r: r),
                  ReportRecordings(runId: r.runId),
                  const SizedBox(height: 12),
                  const NotDiagnosisCaption(),
                  ReportVersions(r: r),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
