import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/engine_api.dart';
import 'mobile/run_report_mobile.dart';
import 'shared/engine/report_parts.dart';
import 'web/run_report_web.dart';

/// Route `/assess/runs/:id/report` · the integrated report of one guided
/// assessment. Nothing moves while it is read.
class RunReportScreen extends ConsumerWidget {
  const RunReportScreen({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final rep = ref.watch(runReportProvider(id));
    return rep.when(
      loading: () => Material(
        color: c.bg,
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Material(
        color: c.bg,
        child: SafeArea(
          child: Column(
            children: [
              MfTopBar(onBack: () => context.go(Routes.assess)),
              Padding(
                padding: const EdgeInsets.all(20),
                child: MfBanner(
                  icon: Icons.hourglass_top,
                  title: context.l10n.engReportNotReady,
                  tone: MfTone.info,
                  action: MfButton.soft(
                    label: context.l10n.engTryAgain,
                    size: MfButtonSize.dense,
                    onPressed: () => ref.invalidate(runReportProvider(id)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      data: (j) {
        final r = EngineReport(j);
        return ResponsiveLayout(
          mobile: (_) => RunReportMobile(r: r),
          web: (_) => RunReportWeb(r: r),
        );
      },
    );
  }
}
