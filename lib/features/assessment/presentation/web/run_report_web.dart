import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/report_parts.dart';

/// Desktop: results on the left; next steps, gaps and recordings on the right.
class RunReportWeb extends StatelessWidget {
  const RunReportWeb({super.key, required this.r});
  final EngineReport r;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Material(
      color: context.mf.bg,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 16, 32, 40),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: MfLink(
                    l.engBackToAssess,
                    onTap: () => context.go(Routes.assess),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l.engReportTitle,
                  style: context.type.eyebrow.copyWith(color: context.mf.tx2),
                ),
                Text(r.pathwayName, style: context.type.h1),
                const SizedBox(height: 16),
                if (r.safety) ...[
                  const ReportSafetyCard(),
                  const SizedBox(height: 12),
                ],
                if (r.requiresReview) ...[
                  const ReportReviewNote(),
                  const SizedBox(height: 12),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (r.narrative != null)
                            ReportNarrative(n: r.narrative!),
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
                          const SizedBox(height: 12),
                          const NotDiagnosisCaption(),
                          ReportVersions(r: r),
                        ],
                      ),
                    ),
                    const SizedBox(width: 32),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ReportSuggestions(r: r),
                          ReportMissingAndQuality(r: r),
                          ReportRecordings(runId: r.runId),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
