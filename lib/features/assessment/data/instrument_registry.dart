import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../domain/assessment_models.dart';

/// Versioned instrument registry (blueprint §6.2–6.3): the bundled copy,
/// shown until the server's registry (`GET /assessment/instruments`) loads.
///
/// Licensed instruments never ship their item wording in the client: items
/// read `[LICENSED ITEM TEXT]` until the approved, licensed text and validated
/// translation are loaded. The `topic` beside each is our own plain-language
/// description. Thresholds (`cuts`, `reviewAt`) are placeholders that clinical
/// governance confirms per instrument version.
///
/// Copy comes from `l10n` (getters, so it follows the app language).
/// `timeframe` and `domains` stay English: they are keys shared with the
/// server; the screens show them through `Instrument.timeframeLabel` and
/// `assessDomainLabel`.
abstract final class InstrumentRegistry {
  static const _lit = '[LICENSED ITEM TEXT]';

  // ── Response scales ─────────────────────────────────────────────────────
  static List<ResponseOption> get _freq4 => [
    ResponseOption(l10n.assessScaleFreqNotAtAll, 0),
    ResponseOption(l10n.assessScaleFreqSeveralDays, 1),
    ResponseOption(l10n.assessScaleFreqMoreThanHalfTheDays, 2),
    ResponseOption(l10n.assessScaleFreqNearlyEveryDay, 3),
  ];

  static List<ResponseOption> get _often5 => [
    ResponseOption(l10n.assessScaleOftenNotAtAll, 0),
    ResponseOption(l10n.assessScaleOftenRarely, 1),
    ResponseOption(l10n.assessScaleOftenSometimes, 2),
    ResponseOption(l10n.assessScaleOftenOften, 3),
    ResponseOption(l10n.assessScaleOftenMostOfTheTime, 4),
  ];

  static List<ResponseOption> get _never5 => [
    ResponseOption(l10n.assessScaleNeverNever, 0),
    ResponseOption(l10n.assessScaleNeverAlmostNever, 1),
    ResponseOption(l10n.assessScaleNeverSometimes, 2),
    ResponseOption(l10n.assessScaleNeverFairlyOften, 3),
    ResponseOption(l10n.assessScaleNeverVeryOften, 4),
  ];

  static List<ResponseOption> get _severity5 => [
    ResponseOption(l10n.assessScaleSeverityNone, 0),
    ResponseOption(l10n.assessScaleSeverityMild, 1),
    ResponseOption(l10n.assessScaleSeverityModerate, 2),
    ResponseOption(l10n.assessScaleSeveritySevere, 3),
    ResponseOption(l10n.assessScaleSeverityVerySevere, 4),
  ];

  static List<ResponseOption> get _much5 => [
    ResponseOption(l10n.assessScaleMuchNotAtAll, 0),
    ResponseOption(l10n.assessScaleMuchALittle, 1),
    ResponseOption(l10n.assessScaleMuchSomewhat, 2),
    ResponseOption(l10n.assessScaleMuchMuch, 3),
    ResponseOption(l10n.assessScaleMuchVeryMuch, 4),
  ];

  static List<ResponseOption> get _satisfied5 => [
    ResponseOption(l10n.assessScaleSatisfiedVerySatisfied, 0),
    ResponseOption(l10n.assessScaleSatisfiedSatisfied, 1),
    ResponseOption(l10n.assessScaleSatisfiedNeither, 2),
    ResponseOption(l10n.assessScaleSatisfiedDissatisfied, 3),
    ResponseOption(l10n.assessScaleSatisfiedVeryDissatisfied, 4),
  ];

  static List<ResponseOption> get _agree5 => [
    ResponseOption(l10n.assessScaleAgreeStronglyDisagree, 1),
    ResponseOption(l10n.assessScaleAgreeDisagree, 2),
    ResponseOption(l10n.assessScaleAgreeNeutral, 3),
    ResponseOption(l10n.assessScaleAgreeAgree, 4),
    ResponseOption(l10n.assessScaleAgreeStronglyAgree, 5),
  ];

  static List<ResponseOption> get _hardly3 => [
    ResponseOption(l10n.assessScaleHardlyHardlyEver, 1),
    ResponseOption(l10n.assessScaleHardlySomeOfTheTime, 2),
    ResponseOption(l10n.assessScaleHardlyOften, 3),
  ];

  static List<ResponseOption> get _difficulty4 => [
    ResponseOption(l10n.assessScaleDifficultyNotAtAll, 0),
    ResponseOption(l10n.assessScaleDifficultySomewhat, 1),
    ResponseOption(l10n.assessScaleDifficultyVery, 2),
    ResponseOption(l10n.assessScaleDifficultyExtremely, 3),
  ];

  /// PHQ-9 / GAD-7 closing question: not scored, optional, asked only when
  /// a problem was reported.
  static AssessQuestion get _dailyLife => AssessQuestion(
    text: _lit,
    topic: l10n.assessInsDailyLifeTopic,
    options: _difficulty4,
    scored: false,
    askIfAny: true,
    skippable: true,
  );

  static List<ResponseOption> get _time6 => [
    ResponseOption(l10n.assessScaleTimeAtNoTime, 0),
    ResponseOption(l10n.assessScaleTimeSomeOfTheTime, 1),
    ResponseOption(l10n.assessScaleTimeLessThanHalfOfTheTime, 2),
    ResponseOption(l10n.assessScaleTimeMoreThanHalfOfTheTime, 3),
    ResponseOption(l10n.assessScaleTimeMostOfTheTime, 4),
    ResponseOption(l10n.assessScaleTimeAllOfTheTime, 5),
  ];

  static AssessQuestion _l(
    String topic, {
    bool safety = false,
    bool reverse = false,
    List<ResponseOption>? options,
  }) => AssessQuestion(
    text: _lit,
    topic: topic,
    safety: safety,
    reverse: reverse,
    options: options,
  );

  // ── Wellbeing check (our own wording, multi-area, every item skippable) ─
  static AssessQuestion _w(
    String text,
    String domain,
    String why, {
    bool reverse = false,
  }) => AssessQuestion(
    text: text,
    domain: domain,
    why: why,
    reverse: reverse,
    skippable: true,
  );

  static String get _whyMood => l10n.assessWbWhyMood;
  static String get _whySleep => l10n.assessWbWhySleep;
  static String get _whyStress => l10n.assessWbWhyStress;
  static String get _whyConnection => l10n.assessWbWhyConnection;

  static Instrument get wellbeing => Instrument(
    id: 'wellbeing',
    title: l10n.assessInsWellbeingTitle,
    area: AssessArea.wellbeing,
    icon: Symbols.assignment,
    code: 'Mettafy Wellbeing',
    version: 'mwb-1.0',
    scoringVersion: 'v1.0',
    interpretationVersion: 'v1.0',
    licensed: false,
    minutes: 5,
    timeframe: 'Past two weeks',
    stem: l10n.assessStemTwoWeeks,
    summary: l10n.assessInsWellbeingSummary,
    concern: l10n.assessInsWellbeingConcern,
    why: l10n.assessInsWellbeingWhy,
    domains: const ['Mood', 'Sleep', 'Stress', 'Connection'],
    scale: _often5,
    questions: [
      _w(l10n.assessWbQ1, 'Mood', _whyMood, reverse: true),
      _w(l10n.assessWbQ2, 'Mood', _whyMood),
      _w(l10n.assessWbQ3, 'Mood', _whyMood, reverse: true),
      _w(l10n.assessWbQ4, 'Mood', _whyMood, reverse: true),
      _w(l10n.assessWbQ5, 'Sleep', _whySleep, reverse: true),
      _w(l10n.assessWbQ6, 'Sleep', _whySleep),
      _w(l10n.assessWbQ7, 'Sleep', _whySleep),
      _w(l10n.assessWbQ8, 'Sleep', _whySleep, reverse: true),
      _w(l10n.assessWbQ9, 'Stress', _whyStress),
      _w(l10n.assessWbQ10, 'Stress', _whyStress, reverse: true),
      _w(l10n.assessWbQ11, 'Stress', _whyStress),
      _w(l10n.assessWbQ12, 'Stress', _whyStress, reverse: true),
      _w(l10n.assessWbQ13, 'Connection', _whyConnection, reverse: true),
      _w(l10n.assessWbQ14, 'Connection', _whyConnection),
      _w(l10n.assessWbQ15, 'Connection', _whyConnection, reverse: true),
      _w(l10n.assessWbQ16, 'Connection', _whyConnection),
    ],
  );

  // ── Licensed screening instruments ──────────────────────────────────────
  static Instrument get phq9 => Instrument(
    id: 'phq9',
    version: '2026.2',
    title: l10n.assessInsPhq9Title,
    area: AssessArea.mood,
    icon: Symbols.mood,
    code: 'PHQ-9',
    minutes: 3,
    timeframe: 'Past two weeks',
    stem: l10n.assessStemTwoWeeks,
    summary: l10n.assessInsPhq9Summary,
    concern: l10n.assessInsPhq9Concern,
    why: l10n.assessInsPhq9Why,
    scale: _freq4,
    cuts: const [4, 9],
    reviewAt: 15,
    questions: [
      _l(l10n.assessInsPhq9Topic1),
      _l(l10n.assessInsPhq9Topic2),
      _l(l10n.assessInsPhq9Topic3),
      _l(l10n.assessInsPhq9Topic4),
      _l(l10n.assessInsPhq9Topic5),
      _l(l10n.assessInsPhq9Topic6),
      _l(l10n.assessInsPhq9Topic7),
      _l(l10n.assessInsPhq9Topic8),
      _l(l10n.assessInsPhq9Topic9, safety: true),
      _dailyLife,
    ],
  );

  static Instrument get gad7 => Instrument(
    id: 'gad7',
    version: '2026.2',
    title: l10n.assessInsGad7Title,
    area: AssessArea.anxiety,
    icon: Symbols.psychology_alt,
    code: 'GAD-7',
    minutes: 2,
    timeframe: 'Past two weeks',
    stem: l10n.assessStemTwoWeeks,
    summary: l10n.assessInsGad7Summary,
    concern: l10n.assessInsGad7Concern,
    why: l10n.assessInsGad7Why,
    scale: _freq4,
    cuts: const [4, 9],
    reviewAt: 15,
    questions: [
      _l(l10n.assessInsGad7Topic1),
      _l(l10n.assessInsGad7Topic2),
      _l(l10n.assessInsGad7Topic3),
      _l(l10n.assessInsGad7Topic4),
      _l(l10n.assessInsGad7Topic5),
      _l(l10n.assessInsGad7Topic6),
      _l(l10n.assessInsGad7Topic7),
      _dailyLife,
    ],
  );

  static Instrument get pss10 => Instrument(
    id: 'pss10',
    title: l10n.assessInsPss10Title,
    area: AssessArea.stress,
    icon: Symbols.speed,
    code: 'PSS-10',
    minutes: 3,
    timeframe: 'Past month',
    stem: l10n.assessStemLastMonth,
    summary: l10n.assessInsPss10Summary,
    concern: l10n.assessInsPss10Concern,
    why: l10n.assessInsPss10Why,
    scale: _never5,
    cuts: const [13, 26],
    questions: [
      _l(l10n.assessInsPss10Topic1),
      _l(l10n.assessInsPss10Topic2),
      _l(l10n.assessInsPss10Topic3),
      _l(l10n.assessInsPss10Topic4, reverse: true),
      _l(l10n.assessInsPss10Topic5, reverse: true),
      _l(l10n.assessInsPss10Topic6),
      _l(l10n.assessInsPss10Topic7, reverse: true),
      _l(l10n.assessInsPss10Topic8, reverse: true),
      _l(l10n.assessInsPss10Topic9),
      _l(l10n.assessInsPss10Topic10),
    ],
  );

  static Instrument get isi => Instrument(
    id: 'isi',
    title: l10n.assessInsIsiTitle,
    area: AssessArea.sleep,
    icon: Symbols.bedtime,
    code: 'ISI',
    minutes: 2,
    timeframe: 'Past two weeks',
    stem: l10n.assessStemTwoWeeks,
    summary: l10n.assessInsIsiSummary,
    concern: l10n.assessInsIsiConcern,
    why: l10n.assessInsIsiWhy,
    scale: _severity5,
    cuts: const [7, 14],
    reviewAt: 22,
    questions: [
      _l(l10n.assessInsIsiTopic1),
      _l(l10n.assessInsIsiTopic2),
      _l(l10n.assessInsIsiTopic3),
      _l(l10n.assessInsIsiTopic4, options: _satisfied5),
      _l(l10n.assessInsIsiTopic5, options: _much5),
      _l(l10n.assessInsIsiTopic6, options: _much5),
      _l(l10n.assessInsIsiTopic7, options: _much5),
    ],
  );

  static Instrument get brs => Instrument(
    id: 'brs',
    title: l10n.assessInsBrsTitle,
    area: AssessArea.resilience,
    icon: Symbols.fitness_center,
    code: 'BRS',
    minutes: 2,
    timeframe: 'In general',
    stem: l10n.assessStemInGeneral,
    summary: l10n.assessInsBrsSummary,
    concern: l10n.assessInsBrsConcern,
    why: l10n.assessInsBrsWhy,
    scale: _agree5,
    higherIsBetter: true,
    // Reported as the average (1–5); below 3.00 is the scale's "low" range.
    report: ScoreUnit.mean,
    cuts: const [3, 5],
    scoringVersion: 'v2.0',
    questions: [
      _l(l10n.assessInsBrsTopic1),
      _l(l10n.assessInsBrsTopic2, reverse: true),
      _l(l10n.assessInsBrsTopic3),
      _l(l10n.assessInsBrsTopic4, reverse: true),
      _l(l10n.assessInsBrsTopic5),
      _l(l10n.assessInsBrsTopic6, reverse: true),
    ],
  );

  static Instrument get ucla3 => Instrument(
    id: 'ucla3',
    title: l10n.assessInsUcla3Title,
    area: AssessArea.loneliness,
    icon: Symbols.group,
    code: 'UCLA-3',
    minutes: 1,
    timeframe: 'In general',
    stem: l10n.assessStemHowOftenFeel,
    summary: l10n.assessInsUcla3Summary,
    concern: l10n.assessInsUcla3Concern,
    why: l10n.assessInsUcla3Why,
    scale: _hardly3,
    cuts: const [5, 6],
    questions: [
      _l(l10n.assessInsUcla3Topic1),
      _l(l10n.assessInsUcla3Topic2),
      _l(l10n.assessInsUcla3Topic3),
    ],
  );

  static Instrument get who5 => Instrument(
    id: 'who5',
    title: l10n.assessInsWho5Title,
    shortTitle: l10n.assessInsWho5ShortTitle,
    area: AssessArea.wellbeing,
    icon: Symbols.spa,
    code: 'WHO-5',
    minutes: 1,
    timeframe: 'Past two weeks',
    stem: l10n.assessStemTwoWeeks,
    summary: l10n.assessInsWho5Summary,
    concern: l10n.assessInsWho5Concern,
    why: l10n.assessInsWho5Why,
    scale: _time6,
    higherIsBetter: true,
    // Reported as a percentage (raw total × 4).
    report: ScoreUnit.percent,
    cuts: const [12, 17],
    scoringVersion: 'v1.3',
    questions: [
      _l(l10n.assessInsWho5Topic1),
      _l(l10n.assessInsWho5Topic2),
      _l(l10n.assessInsWho5Topic3),
      _l(l10n.assessInsWho5Topic4),
      _l(l10n.assessInsWho5Topic5),
    ],
  );

  // ── Focused screenings: open after a first conversation ─────────────────
  static Instrument get asrs => Instrument(
    id: 'asrs',
    title: l10n.assessInsAsrsTitle,
    area: AssessArea.focused,
    icon: Symbols.center_focus_strong,
    code: 'ASRS v1.1 Part A',
    minutes: 3,
    questionCount: 6,
    report: ScoreUnit.count,
    scoringVersion: 'v1.0',
    timeframe: 'Past six months',
    stem: '',
    summary: l10n.assessInsAsrsSummary,
    concern: l10n.assessInsAsrsConcern,
    locked: true,
  );

  static Instrument get pcptsd5 => Instrument(
    id: 'pcptsd5',
    title: l10n.assessInsPcptsd5Title,
    area: AssessArea.focused,
    icon: Symbols.shield_person,
    code: 'PC-PTSD-5',
    minutes: 2,
    // The entry question plus five.
    questionCount: 6,
    report: ScoreUnit.count,
    scoringVersion: 'v1.0',
    timeframe: 'Past month',
    stem: '',
    summary: l10n.assessInsPcptsd5Summary,
    concern: l10n.assessInsPcptsd5Concern,
    locked: true,
  );

  static Instrument get mdq => Instrument(
    id: 'mdq',
    title: l10n.assessInsMdqTitle,
    area: AssessArea.focused,
    icon: Symbols.ssid_chart,
    code: 'MDQ',
    minutes: 4,
    // 13 questions, whether they happened in the same period, and how much
    // of a problem they caused.
    questionCount: 15,
    report: ScoreUnit.count,
    scoringVersion: 'v1.0',
    timeframe: 'Ever',
    stem: '',
    summary: l10n.assessInsMdqSummary,
    concern: l10n.assessInsMdqConcern,
    locked: true,
  );

  /// Catalogue order in the assessment centre ("By area").
  static List<Instrument> get catalogue => [
    phq9,
    gad7,
    pss10,
    isi,
    brs,
    ucla3,
    who5,
  ];

  static List<Instrument> get all => [
    wellbeing,
    ...catalogue,
    asrs,
    pcptsd5,
    mdq,
  ];

  /// Ids that were renamed (old links keep working).
  static const renamed = {'pcl5': 'pcptsd5'};

  static Instrument? byId(String id) {
    final key = renamed[id] ?? id;
    for (final i in all) {
      if (i.id == key) return i;
    }
    return null;
  }
}
