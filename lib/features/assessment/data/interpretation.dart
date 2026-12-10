import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';
import '../domain/assessment_models.dart';

/// Plain-language interpretation (interpretation version v1.1): what a result
/// means, what it does not mean and what the person can do next. Kept apart
/// from scoring so clinical review can change wording without touching scores.

/// The three neutral range labels under the band (design: one calm indigo
/// range, no red or green).
List<String> get bandLabels => [
  l10n.assessBandTypical,
  l10n.assessBandSomewhatElevated,
  l10n.assessBandElevated,
];

String bandShort(ScreeningBand b) => bandLabels[b.index];

/// The range name as it reads inside a sentence ("somewhat elevated").
String bandLower(ScreeningBand b) => switch (b) {
  ScreeningBand.typical => l10n.assessBandTypicalLower,
  ScreeningBand.mild => l10n.assessBandSomewhatElevatedLower,
  ScreeningBand.elevated => l10n.assessBandElevatedLower,
};

String bandSentence(ScreeningBand b) => l10n.assessBandSentence(bandLower(b));

enum NextStepKind { go, push, remind, resume, restart }

@immutable
class NextStep {
  const NextStep(
    this.icon,
    this.title,
    this.detail, {
    this.kind = NextStepKind.go,
    this.route,
  });
  final IconData icon;
  final String title;
  final String detail;
  final NextStepKind kind;
  final String? route;
}

@immutable
class ResultCopy {
  const ResultCopy({
    required this.icon,
    required this.tone,
    required this.headline,
    required this.body,
    required this.nextLabel,
    required this.steps,
    this.showBand = true,
    this.review = false,
  });

  final IconData icon;
  final MfTone tone;
  final String headline;

  /// What it means.
  final String body;
  final String nextLabel;
  final List<NextStep> steps;
  final bool showBand;
  final bool review;
}

/// "the past two weeks" / "the past month" / "lately".
String timeframePhrase(Instrument i) => switch (i.timeframe) {
  'Past two weeks' => l10n.assessWhenTwoWeeks,
  'Past month' => l10n.assessWhenMonth,
  _ => l10n.assessWhenGeneral,
};

/// What it does not mean — said every time a result appears.
String notDiagnosisNote(Instrument i) =>
    l10n.assessNotDiagnosisNote(timeframePhrase(i));

NextStep get _talk => NextStep(
  Symbols.blur_on,
  l10n.assessStepTalkTitle,
  l10n.assessStepTalkDetail,
  route: Routes.companion,
);
NextStep get _pro => NextStep(
  Symbols.stethoscope,
  l10n.assessStepProTitle,
  l10n.assessStepProDetail,
  route: Routes.care,
);
NextStep get _remind => NextStep(
  Symbols.event_repeat,
  l10n.assessStepRemindTitle,
  l10n.assessStepRemindDetail,
  kind: NextStepKind.remind,
);

ResultCopy interpret(
  Instrument ins,
  ResultOutcome outcome, {
  int answered = 0,
  int resumeAt = 0,
  int routineDone = 0,
  int routineTotal = 0,
  List<DomainResult> domains = const [],
}) {
  final gentler = NextStep(
    Symbols.self_improvement,
    l10n.assessStepGentlerTitle,
    l10n.assessStepGentlerDetail,
    route: Routes.routine,
  );
  final routine = NextStep(
    Symbols.checklist,
    l10n.assessStepRoutineTitle,
    routineTotal == 0
        ? l10n.assessStepRoutineReady
        : l10n.assessStepRoutineProgress(routineDone, routineTotal),
    route: Routes.routine,
  );
  final when = timeframePhrase(ins);

  if (outcome == ResultOutcome.incomplete) {
    final left = ins.count - answered;
    final mins = (left * ins.minutes / ins.count).ceil().clamp(1, 60);
    return ResultCopy(
      icon: Symbols.pending,
      tone: MfTone.neutral,
      headline: l10n.assessIncompleteHeadline,
      body: l10n.assessIncompleteBody(answered, ins.count),
      nextLabel: l10n.assessIncompleteNextLabel,
      showBand: false,
      steps: [
        NextStep(
          Symbols.play_circle,
          l10n.assessResumeFromQuestion(resumeAt + 1),
          l10n.assessMinutesLeft(mins),
          kind: NextStepKind.resume,
        ),
        NextStep(
          Symbols.restart_alt,
          l10n.assessStartAgain,
          answered == 0
              ? l10n.assessStartAgainFresh
              : l10n.assessStartAgainClears(answered),
          kind: NextStepKind.restart,
        ),
      ],
    );
  }

  if (ins.domains.isNotEmpty) {
    return _interpretAreas(ins, outcome, domains, routine, gentler);
  }

  return switch (outcome) {
    ResultOutcome.typical => ResultCopy(
      icon: Symbols.check_circle,
      tone: MfTone.neutral,
      headline: l10n.assessTypicalHeadline,
      body: l10n.assessTypicalBody,
      nextLabel: l10n.assessNextKeepGoing,
      steps: [routine, _remind],
    ),
    ResultOutcome.mild => ResultCopy(
      icon: Symbols.info,
      tone: MfTone.info,
      headline: l10n.assessMildHeadline,
      body: l10n.assessMildBody(ins.concern, when),
      nextLabel: l10n.assessNextWhatYouCanDo,
      steps: [_talk, gentler, _remind],
    ),
    ResultOutcome.elevated => ResultCopy(
      icon: Symbols.info,
      tone: MfTone.info,
      headline: l10n.assessElevatedHeadline,
      body: l10n.assessElevatedBody(ins.concern, when),
      nextLabel: l10n.assessNextWhatYouCanDo,
      steps: [_talk, gentler, _pro],
    ),
    _ => ResultCopy(
      icon: Symbols.forum,
      tone: MfTone.info,
      review: true,
      headline: l10n.assessReviewHeadline,
      body: l10n.assessReviewBody,
      nextLabel: l10n.assessNextMeantime,
      steps: [
        _talk,
        NextStep(
          Symbols.air,
          l10n.assessStepBreathingResetTitle,
          l10n.assessStepBreathingResetDetail,
          kind: NextStepKind.push,
          route: Routes.breathingSession('breathing-reset'),
        ),
      ],
    ),
  };
}

ResultCopy _interpretAreas(
  Instrument ins,
  ResultOutcome outcome,
  List<DomainResult> domains,
  NextStep routine,
  NextStep gentler,
) {
  final standOut = domains
      .where((d) => d.band != null && d.band != ScreeningBand.typical)
      .toList();
  final steps = <NextStep>[];
  for (final d in standOut.take(2)) {
    steps.add(switch (d.name) {
      'Sleep' => NextStep(
        Symbols.bedtime,
        l10n.assessStepSleepTitle,
        l10n.assessStepSleepDetail,
        route: Routes.sleep,
      ),
      'Stress' => NextStep(
        Symbols.air,
        l10n.assessStepStressTitle,
        l10n.assessStepStressDetail,
        route: Routes.breathing,
      ),
      'Connection' => _talk,
      _ => gentler,
    });
  }
  // A closer look with the focused check for the first area that stands out.
  final closer = {
    'Mood': ('phq9', l10n.assessStepTakeMoodCheck),
    'Sleep': ('isi', l10n.assessStepTakeSleepCheck),
    'Stress': ('pss10', l10n.assessStepTakeStressCheck),
    'Connection': ('ucla3', l10n.assessStepTakeLonelinessCheck),
  };
  if (standOut.isNotEmpty && closer[standOut.first.name] != null) {
    final (id, title) = closer[standOut.first.name]!;
    steps.add(
      NextStep(
        Symbols.assignment,
        title,
        l10n.assessStepTakeCheckWhy(
          assessDomainLabel(standOut.first.name).toLowerCase(),
        ),
        route: Routes.instrument(id),
      ),
    );
  }
  if (outcome == ResultOutcome.review) {
    steps.insert(0, _pro);
  }
  if (steps.isEmpty) steps.addAll([routine, _remind]);

  final names = standOut.map((d) => assessDomainLabel(d.name)).toList();
  final String headline;
  final String body;
  if (outcome == ResultOutcome.review) {
    headline = l10n.assessReviewHeadline;
    body = l10n.assessAreasReviewBody;
  } else if (names.isEmpty) {
    headline = l10n.assessTypicalHeadline;
    body = l10n.assessAreasTypicalBody;
  } else if (names.length == 1) {
    headline = l10n.assessAreasOneHeadline;
    body = l10n.assessAreasOneBody(names.first);
  } else {
    headline = l10n.assessAreasSomeHeadline;
    final list = names.length == 2
        ? l10n.assessListTwo(names[0], names[1])
        : l10n.assessListTwo(
            names.sublist(0, names.length - 1).join(l10n.assessListSeparator),
            names.last,
          );
    body = l10n.assessAreasSomeBody(list);
  }
  return ResultCopy(
    icon: names.isEmpty ? Symbols.check_circle : Symbols.info,
    tone: names.isEmpty ? MfTone.neutral : MfTone.info,
    headline: headline,
    body: body,
    nextLabel: names.isEmpty
        ? l10n.assessNextKeepGoing
        : l10n.assessNextWhatYouCanDo,
    steps: steps,
    showBand: false,
    review: outcome == ResultOutcome.review,
  );
}

/// A number as the scoring guide writes it: whole numbers without decimals,
/// otherwise two decimals (an average of 2.83, never 2.8333).
String fmtScoreNumber(num v, {bool fixed = false}) =>
    !fixed && v == v.roundToDouble()
    ? v.toInt().toString()
    : v.toStringAsFixed(2);

/// "Your score" line of "How this is worked out": the score in the form the
/// instrument reports it. Null when there is no single score (area checks,
/// incomplete results).
({String label, String value})? reportedScoreLine(ScoreResult r) {
  final rep = r.reported;
  final score = r.score;
  if (rep == null) {
    if (score == null) return null;
    return (
      label: l10n.assessHowYourTotal,
      value: l10n.assessHowTotalValue(score, r.minScore, r.maxScore ?? 0),
    );
  }
  return switch (rep.unit) {
    ScoreUnit.total => (
      label: l10n.assessHowYourTotal,
      value: l10n.assessHowTotalValue(
        rep.value.toInt(),
        rep.min.toInt(),
        rep.max.toInt(),
      ),
    ),
    ScoreUnit.mean => (
      label: l10n.assessHowYourScore,
      value: l10n.assessHowAverageValue(
        fmtScoreNumber(rep.value, fixed: true),
        fmtScoreNumber(rep.min),
        fmtScoreNumber(rep.max),
      ),
    ),
    ScoreUnit.percent => (
      label: l10n.assessHowYourScore,
      value: l10n.assessHowPercentValue(
        fmtScoreNumber(rep.value),
        score ?? 0,
        r.maxScore ?? 0,
      ),
    ),
    ScoreUnit.count => (
      label: l10n.assessHowYourScore,
      value: l10n.assessHowCountValue(rep.value.toInt(), rep.max.toInt()),
    ),
  };
}

/// Badge text in history: area checks show "Completed".
String historyBadge(Instrument ins, ScoreResult r) {
  if (ins.domains.isNotEmpty) return l10n.assessBadgeCompleted;
  if (r.band == null) return l10n.assessBadgeIncomplete;
  if (r.reviewRecommended || r.safetyFlag) return l10n.assessBadgeReview;
  return bandShort(r.band!);
}
