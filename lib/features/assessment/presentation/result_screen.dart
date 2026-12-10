import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/assessment_repository.dart';
import 'instrument_intro_screen.dart';
import 'mobile/result_mobile.dart';
import 'shared/assess_widgets.dart';
import 'shared/result_view.dart';
import 'web/result_web.dart';
import '../../../core/flags/build_flags.dart';

/// Route `/assess/:id/result` · MOB / Result / Typical Range, Elevated,
/// Incomplete, Professional Review.
///
/// `?record=<id>` opens a past result from history; `?demo=typical|mild|
/// elevated|review|incomplete` previews each result for design review.
/// No alarming colours and nothing moves while the result is read.
class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ins = ref.watch(instrumentProvider(id));
    if (ins == null) return const CheckNotFound();
    if (ins.locked) return InstrumentIntroScreen(id: id);
    final q = GoRouterState.of(context).uri.queryParameters;
    final demo = designPreviews ? q['demo'] : null;
    final status = ref.watch(assessStatusProvider);
    if (demo == null && !(status.historyLoaded && status.sessionsLoaded)) {
      return const _ResultLoading();
    }
    final view = resolveResult(ref, ins, recordId: q['record'], demo: demo);
    if (view == null) return NoResultYet(instrument: ins);
    return ResponsiveLayout(
      mobile: (_) => ResultMobile(view: view),
      web: (_) => ResultWeb(view: view),
    );
  }
}

/// Skeleton while results load; the sync banner explains a failure.
class _ResultLoading extends StatelessWidget {
  const _ResultLoading();

  @override
  Widget build(BuildContext context) => Material(
    color: context.mf.bg,
    child: SafeArea(
      child: Column(
        children: [
          MfTopBar(onBack: () => context.go(Routes.assess)),
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AssessSyncBanner(),
                      SizedBox(height: 16),
                      AssessLoadingCard(lines: 3),
                      SizedBox(height: 16),
                      AssessLoadingCard(lines: 2),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
