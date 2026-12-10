import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../wellness/data/routine_repository.dart';
import '../../data/assessment_repository.dart';
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';

/// Everything the result layouts need, resolved once by the entry screen.
@immutable
class ResultView {
  const ResultView({
    required this.instrument,
    required this.result,
    required this.copy,
    required this.date,
    this.record,
    this.newerSession,
  });

  final Instrument instrument;
  final AssessmentRecord? record;
  final ScoreResult result;
  final ResultCopy copy;
  final DateTime date;

  /// A check of the same kind started after this result.
  final AssessmentSession? newerSession;

  ResultOutcome get outcome => result.outcome;
}

/// Resolves which result to show:
/// `?demo=` (design review) → `?record=` → newest result → the unfinished
/// session (incomplete) → null (no results yet).
ResultView? resolveResult(
  WidgetRef ref,
  Instrument ins, {
  String? recordId,
  String? demo,
}) {
  final done = ref.watch(routineDoneCountProvider);
  final total = ref.watch(todayRoutineProvider).length;
  final session = ref.watch(assessSessionsProvider)[ins.id];
  final history = ref.watch(assessHistoryProvider);

  ResultView build(
    ScoreResult r, {
    AssessmentRecord? record,
    DateTime? at,
    int resumeAt = 0,
    AssessmentSession? newer,
  }) {
    return ResultView(
      instrument: ins,
      record: record,
      result: r,
      date: at ?? DateTime.now(),
      newerSession: newer,
      copy: interpret(
        ins,
        r.outcome,
        answered: r.answered,
        resumeAt: resumeAt,
        routineDone: done,
        routineTotal: total,
        domains: r.domains,
      ),
    );
  }

  if (demo != null && ins.domains.isEmpty) {
    final n = ins.count;
    ScoreResult fake(ScreeningBand? b, {bool review = false}) => ScoreResult(
      answered: b == null ? (n * 2 / 3).floor() : n,
      total: n,
      skipped: 0,
      complete: b != null,
      band: b,
      reviewRecommended: review,
    );
    final r = switch (demo) {
      'mild' => fake(ScreeningBand.mild),
      'elevated' => fake(ScreeningBand.elevated),
      'review' => fake(ScreeningBand.elevated, review: true),
      'incomplete' => fake(null),
      _ => fake(ScreeningBand.typical),
    };
    return build(r, resumeAt: r.answered);
  }

  AssessmentRecord? record;
  if (recordId != null) {
    for (final h in history) {
      if (h.id == recordId) record = h;
    }
  }
  record ??= ref.watch(latestRecordProvider(ins.id));
  if (record != null) {
    final newer =
        session != null && session.updatedAt.isAfter(record.completedAt)
        ? session
        : null;
    return build(
      record.result,
      record: record,
      at: record.completedAt,
      newer: newer,
    );
  }
  if (session != null) {
    final r = ScoreResult(
      answered: session.answeredCount,
      total: ins.count,
      skipped: session.skipped.length,
      complete: false,
    );
    return build(r, resumeAt: session.index);
  }
  return null;
}

/// MOB / States / No Assessment Data — for a single check.
class NoResultYet extends StatelessWidget {
  const NoResultYet({super.key, required this.instrument});
  final Instrument instrument;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.mf.bg,
      child: SafeArea(
        child: Column(
          children: [
            MfTopBar(
              title: instrument.title,
              onBack: () => context.go(Routes.assess),
            ),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: MfEmptyState(
                      icon: Symbols.assignment,
                      dashed: false,
                      title: context.l10n.assessNoResultsTitle,
                      body: context.l10n.assessNoResultYetBody(
                        instrument.title.toLowerCase(),
                      ),
                      action: context.l10n.assessTakeCheck(
                        instrument.title.toLowerCase(),
                      ),
                      onAction: () =>
                          context.go(Routes.instrument(instrument.id)),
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
}

/// "A newer check is in progress" note above an older result.
class NewerSessionBanner extends StatelessWidget {
  const NewerSessionBanner({super.key, required this.view});
  final ResultView view;

  @override
  Widget build(BuildContext context) {
    final s = view.newerSession!;
    return MfBanner(
      icon: Symbols.pending,
      tone: MfTone.primary,
      title: context.l10n.assessNewerInProgress,
      body: context.l10n.assessAnsweredOf(
        s.answeredCount,
        view.instrument.count,
      ),
      action: MfButton.ghost(
        label: context.l10n.assessResume,
        size: MfButtonSize.dense,
        onPressed: () => context.go(Routes.questionnaire(view.instrument.id)),
      ),
    );
  }
}
