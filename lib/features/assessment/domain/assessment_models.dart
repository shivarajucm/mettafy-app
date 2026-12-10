import 'package:flutter/widgets.dart';

import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';

/// Feature-only models for assessment and screening. Field names follow the
/// blueprint's versioned instrument registry (§6.3) and the example result
/// record (Appendix B), as the FastAPI `/assessment` API returns them.

/// The areas shown in the assessment centre ("By area") and history filters.
enum AssessArea {
  wellbeing,
  mood,
  anxiety,
  stress,
  sleep,
  resilience,
  loneliness,
  focused;

  String get label => switch (this) {
    wellbeing => l10n.assessAreaWellbeing,
    mood => l10n.assessAreaMood,
    anxiety => l10n.assessAreaAnxiety,
    stress => l10n.assessAreaStress,
    sleep => l10n.assessAreaSleep,
    resilience => l10n.assessAreaResilience,
    loneliness => l10n.assessAreaLoneliness,
    focused => l10n.assessAreaFocused,
  };
}

/// Shown name of a wellbeing-check area. [name] is the English key the
/// server and registry use ("Mood", "Sleep"…); unknown names show as sent.
String assessDomainLabel(String name) => switch (name) {
  'Mood' => l10n.assessDomainMood,
  'Sleep' => l10n.assessDomainSleep,
  'Stress' => l10n.assessDomainStress,
  'Connection' => l10n.assessDomainConnection,
  _ => name,
};

@immutable
class ResponseOption {
  const ResponseOption(this.label, this.value);
  final String label;
  final int value;
}

@immutable
class AssessQuestion {
  const AssessQuestion({
    required this.text,
    this.topic,
    this.why,
    this.skippable = false,
    this.safety = false,
    this.reverse = false,
    this.domain,
    this.options,
    this.gate = false,
    this.threshold,
    this.scored = true,
    this.askIfAny = false,
  });

  /// Item wording. Licensed instruments carry `[LICENSED ITEM TEXT]` until the
  /// approved, licensed wording is loaded from the instrument registry.
  final String text;

  /// Plain-language topic in our own words (shown under licensed items and
  /// used in "Why am I being asked this?").
  final String? topic;

  /// Why we ask. Falls back to the instrument-level explanation.
  final String? why;

  /// "Skip this question" is offered only where scoring allows it.
  final bool skippable;

  /// Item-level safety response: any answer above the lowest option routes
  /// to the safety workflow immediately (blueprint §10).
  final bool safety;

  /// Reverse-scored item (positively worded).
  final bool reverse;

  /// Sub-area for multi-area checks (the wellbeing check).
  final String? domain;

  /// Item-specific response options (otherwise the instrument scale).
  final List<ResponseOption>? options;

  /// Entry question: answering with the lowest option ends the check here
  /// (PC-PTSD-5: no very stressful event → the other questions do not apply).
  final bool gate;

  /// Rule-scored checks (ASRS Part A): the lowest answer that counts toward a
  /// positive screen. Display only; the server scores.
  final int? threshold;

  /// False for the PHQ-9 / GAD-7 daily-life question: answered, not scored.
  final bool scored;

  /// Asked only once an earlier scored answer is above its lowest option.
  final bool askIfAny;
}

/// How the official score is reported, as the instrument's scoring guide
/// gives it.
enum ScoreUnit {
  /// Sum of item values (PHQ-9, GAD-7…).
  total,

  /// Average of the items (BRS, 1–5).
  mean,

  /// Percentage (WHO-5: raw total × 4).
  percent,

  /// Screening questions met (PC-PTSD-5, MDQ, ASRS Part A).
  count;

  static ScoreUnit parse(Object? v) => ScoreUnit.values.firstWhere(
    (u) => u.name == v,
    orElse: () => ScoreUnit.total,
  );
}

/// The score in its published form, worked out by the server.
@immutable
class ReportedScore {
  const ReportedScore({
    required this.value,
    required this.min,
    required this.max,
    required this.unit,
  });

  final num value;
  final num min;
  final num max;
  final ScoreUnit unit;
}

@immutable
class Instrument {
  const Instrument({
    required this.id,
    required this.title,
    required this.area,
    required this.icon,
    required this.code,
    required this.minutes,
    required this.timeframe,
    required this.stem,
    required this.summary,
    required this.concern,
    this.questions = const [],
    this.scale = const [],
    this.cuts = const [0, 0],
    this.higherIsBetter = false,
    this.reviewAt,
    this.report = ScoreUnit.total,
    this.attribution = '',
    this.wordingLoaded = false,
    this.version = '2026.1',
    this.scoringVersion = 'v1.2',
    this.interpretationVersion = 'v1.1',
    this.language = 'en',
    this.licensed = true,
    this.locked = false,
    this.why = '',
    this.questionCount,
    this.domains = const [],
    this.shortTitle,
  });

  final String id;

  /// Label in the "By area" list; defaults to the area name.
  final String? shortTitle;
  String get listLabel => shortTitle ?? area.label;

  /// "Mood check" — never a disorder name.
  final String title;
  final AssessArea area;
  final IconData icon;

  /// Registry code (PHQ-9, GAD-7…). Shown only in "How this is worked out".
  final String code;
  final int minutes;

  /// "Past two weeks". An English key shared with the server; show
  /// [timeframeLabel].
  final String timeframe;

  String get timeframeLabel => switch (timeframe) {
    'Past two weeks' => l10n.assessTimeframeTwoWeeks,
    'Past month' => l10n.assessTimeframeMonth,
    'Past six months' => l10n.assessTimeframeSixMonths,
    'In general' => l10n.assessTimeframeGeneral,
    'Ever' => l10n.assessTimeframeEver,
    _ => timeframe,
  };

  /// Eyebrow above every question: "Over the last two weeks".
  final String stem;

  /// What it covers, for the details screen.
  final String summary;

  /// Plain words used in the interpretation: "low mood", "worry"…
  final String concern;

  final List<AssessQuestion> questions;
  final List<ResponseOption> scale;

  /// Upper bounds (inclusive) of the typical and somewhat-elevated ranges on
  /// the difficulty-oriented score (the total, or the average when [report]
  /// is [ScoreUnit.mean]). Placeholder thresholds: clinical governance
  /// confirms them per instrument version before release.
  final List<num> cuts;

  /// How the server reports this check's score.
  final ScoreUnit report;

  /// Credit line the rights holder asks for (with the approved wording).
  final String attribution;

  /// The approved wording is loaded on the server; otherwise licensed items
  /// read `[LICENSED ITEM TEXT]`.
  final bool wordingLoaded;

  /// True when a higher official score means better wellbeing (WHO-5, BRS).
  final bool higherIsBetter;

  /// Difficulty-oriented score at which a professional review is suggested.
  final int? reviewAt;

  final String version;
  final String scoringVersion;
  final String interpretationVersion;
  final String language;
  final bool licensed;

  /// Focused screenings that open only after a first conversation with a
  /// professional (permission-denied state).
  final bool locked;

  /// Instrument-level "Why am I being asked this?".
  final String why;

  /// For locked instruments whose items are not loaded.
  final int? questionCount;

  /// Sub-areas of a multi-area check, in order.
  final List<String> domains;

  int get count => questionCount ?? questions.length;
  bool get allowsSkip => questions.any((q) => q.skippable);

  List<ResponseOption> optionsFor(int i) => questions[i].options ?? scale;

  int _lowest(int i) =>
      optionsFor(i).map((o) => o.value).reduce((a, b) => a < b ? a : b);

  /// Whether question [index] applies, given [answers] (mirrors the
  /// server's `applicable`): nothing after an entry question answered with
  /// its lowest option; an "ask if any" question only after a reported
  /// problem.
  bool applies(int index, Map<int, int> answers) {
    for (var i = 0; i < index; i++) {
      final q = questions[i];
      if (q.gate && answers[i] == _lowest(i)) return false;
    }
    if (!questions[index].askIfAny) return true;
    return answers.entries.any(
      (e) =>
          e.key < index && questions[e.key].scored && e.value > _lowest(e.key),
    );
  }

  /// The next question that applies after [index], or null when the check
  /// is finished.
  int? nextAfter(int index, Map<int, int> answers) {
    for (var i = index + 1; i < questions.length; i++) {
      if (applies(i, answers)) return i;
    }
    return null;
  }

  /// The previous question that applies before [index], if any.
  int? previousBefore(int index, Map<int, int> answers) {
    for (var i = index - 1; i >= 0; i--) {
      if (applies(i, answers)) return i;
    }
    return null;
  }

  /// True when the answer to question [index] ends the check there: an
  /// entry question answered with its lowest option.
  bool endsAt(int index, int? value) {
    if (value == null || index < 0 || index >= questions.length) return false;
    if (!questions[index].gate) return false;
    final lowest = optionsFor(
      index,
    ).map((o) => o.value).reduce((a, b) => a < b ? a : b);
    return value == lowest;
  }
}

/// A neutral outcome for the result screen. Never a diagnostic label.
enum ResultOutcome { typical, mild, elevated, review, incomplete }

@immutable
class DomainResult {
  const DomainResult(this.name, this.band, {this.answered = 0});
  final String name;

  /// Null when too few answers to say anything.
  final ScreeningBand? band;
  final int answered;
}

/// Output of the server's deterministic scoring (`/assessment`).
@immutable
class ScoreResult {
  const ScoreResult({
    required this.answered,
    required this.total,
    required this.skipped,
    required this.complete,
    this.score,
    this.maxScore,
    this.minScore = 0,
    this.band,
    this.reviewRecommended = false,
    this.safetyFlag = false,
    this.domains = const [],
    this.reported,
    this.criteria = const [],
    this.dailyLife,
  });

  final int answered;
  final int total;
  final int skipped;
  final bool complete;

  /// Official total (sum of item values after reverse scoring).
  final int? score;
  final int? maxScore;
  final int minScore;
  final ScreeningBand? band;
  final bool reviewRecommended;

  /// An item-level safety response was given.
  final bool safetyFlag;
  final List<DomainResult> domains;

  /// The score as the instrument reports it (average, percentage…).
  final ReportedScore? reported;

  /// Screening criteria met (rule-scored checks), or `gate_closed`.
  final List<String> criteria;

  /// Answer to the unscored daily-life question (PHQ-9 / GAD-7): its value
  /// (0–max) and the option label from the server.
  final ({int value, int max, String label})? dailyLife;

  ResultOutcome get outcome {
    if (!complete || band == null) return ResultOutcome.incomplete;
    if (reviewRecommended || safetyFlag) return ResultOutcome.review;
    return switch (band!) {
      ScreeningBand.typical => ResultOutcome.typical,
      ScreeningBand.mild => ResultOutcome.mild,
      ScreeningBand.elevated => ResultOutcome.elevated,
    };
  }
}

/// An unfinished check. Answers are saved for 7 days on the account.
@immutable
class AssessmentSession {
  const AssessmentSession({
    this.sessionId,
    required this.instrumentId,
    this.answers = const {},
    this.skipped = const {},
    this.index = 0,
    required this.updatedAt,
    this.shareConsent = false,
    this.safetyFlag = false,
  });

  /// Server id (`/assessment/sessions/{id}`); null before it is created.
  final String? sessionId;
  final String instrumentId;
  final Map<int, int> answers;
  final Set<int> skipped;

  /// The question the person is on.
  final int index;
  final DateTime updatedAt;

  /// Optional consent from the details screen.
  final bool shareConsent;

  /// A safety response was given in this session (set by the server).
  final bool safetyFlag;

  int get answeredCount => answers.length;

  AssessmentSession copyWith({
    Map<int, int>? answers,
    Set<int>? skipped,
    int? index,
    DateTime? updatedAt,
    bool? shareConsent,
    bool? safetyFlag,
  }) => AssessmentSession(
    sessionId: sessionId,
    instrumentId: instrumentId,
    answers: answers ?? this.answers,
    skipped: skipped ?? this.skipped,
    index: index ?? this.index,
    updatedAt: updatedAt ?? this.updatedAt,
    shareConsent: shareConsent ?? this.shareConsent,
    safetyFlag: safetyFlag ?? this.safetyFlag,
  );
}

/// How a result compares with the person's previous result of the same
/// check (server guidance). "Meaningful" uses the check's published minimal
/// important difference where one exists, else a move to another range.
enum ChangeDirection {
  better,
  worse,
  same;

  static ChangeDirection parse(Object? v) => ChangeDirection.values.firstWhere(
    (d) => d.name == v,
    orElse: () => ChangeDirection.same,
  );
}

@immutable
class ResultChange {
  const ResultChange({
    required this.previousId,
    required this.previousOn,
    required this.direction,
    required this.meaningful,
  });

  final String previousId;
  final DateTime previousOn;
  final ChangeDirection direction;
  final bool meaningful;
}

/// Stepped care, lowest to highest (server guidance).
enum SupportLevel {
  selfCare,
  guidedSelfHelp,
  talkToProfessional,
  professionalReview,
  urgentSupport;

  static SupportLevel parse(Object? v) => switch (v) {
    'guided_self_help' => guidedSelfHelp,
    'talk_to_professional' => talkToProfessional,
    'professional_review' => professionalReview,
    'urgent_support' => urgentSupport,
    _ => selfCare,
  };
}

/// What a result means over time: support level, change since last time,
/// and when to check again.
@immutable
class ResultGuidance {
  const ResultGuidance({
    required this.supportLevel,
    this.recheckOn,
    this.change,
  });

  final SupportLevel supportLevel;

  /// Suggested day to take the check again; null when a professional
  /// decides (focused checks).
  final DateTime? recheckOn;
  final ResultChange? change;
}

/// A completed result (Appendix B), scored by the server. Raw answers,
/// skipped items, score and versions are kept separately from the
/// interpretation.
@immutable
class AssessmentRecord {
  const AssessmentRecord({
    required this.id,
    required this.instrumentId,
    required this.instrumentVersion,
    required this.scoringVersion,
    required this.interpretationVersion,
    required this.completedAt,
    required this.responses,
    required this.result,
    this.skipped = const {},
    this.language = 'en',
    this.sharedWith,
    this.guidance,
  });

  final String id;
  final String instrumentId;
  final String instrumentVersion;
  final String scoringVersion;
  final String interpretationVersion;
  final String language;
  final DateTime completedAt;
  final Map<int, int> responses;
  final Set<int> skipped;
  final ScoreResult result;

  /// Name of the professional this result is shared with, if any.
  final String? sharedWith;

  /// Support level, change since last time and recheck day.
  final ResultGuidance? guidance;

  String get reviewStatus => 'screening_result_not_diagnosis';

  AssessmentRecord withSharing(String? to) => AssessmentRecord(
    id: id,
    instrumentId: instrumentId,
    instrumentVersion: instrumentVersion,
    scoringVersion: scoringVersion,
    interpretationVersion: interpretationVersion,
    language: language,
    completedAt: completedAt,
    responses: responses,
    skipped: skipped,
    result: result,
    sharedWith: to,
    guidance: guidance,
  );
}
