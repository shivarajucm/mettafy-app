import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';

/// Static content of the 20-step onboarding flow
/// (canvas: "Onboarding · all 20 steps"). Copy is the design copy, read from
/// the app strings when shown; the notifier in `onboarding_repository.dart`
/// holds the person's answers.
const int kOnboardingSteps = 20;

enum StepKind { hero, form, choice, info, wait, done }

@immutable
class StepOption {
  const StepOption(this.label, this.icon, {this.on = false, this.note});
  final String label;
  final IconData icon;

  /// Pre-selected in the design.
  final bool on;
  final String? note;
}

@immutable
class StepItem {
  const StepItem(this.icon, this.title, this.body, {this.minutes});
  final IconData icon;
  final String title;
  final String body;

  /// Routine items only: length in minutes.
  final int? minutes;
}

@immutable
class OnboardingStep {
  const OnboardingStep({
    required this.number,
    required this.kind,
    this.eye = '',
    this.title = '',
    this.body = '',
    this.why,
    String? cta,
    this.alt,
    this.skippable = false,
    this.multi = false,
    this.options = const [],
    this.items = const [],
  }) : _cta = cta;

  /// 1-based, as on the board ("Step 7 of 20").
  final int number;
  final StepKind kind;
  final String eye;
  final String title;
  final String body;
  final String? why;
  final String? _cta;
  String get cta => _cta ?? l10n.onbContinue;
  final String? alt;
  final bool skippable;
  final bool multi;
  final List<StepOption> options;
  final List<StepItem> items;
}

abstract final class OnboardingSteps {
  static const welcome = 1;
  static const account = 2;
  static const login = 3;
  static const age = 4;
  static const language = 5;
  static const intro = 6;
  static const goals = 7;
  static const concerns = 8;
  static const lifestyle = 9;
  static const sleep = 10;
  static const experience = 11;
  static const preferences = 12;
  static const assessIntro = 13;
  static const consent = 14;
  static const question = 15;
  static const analysing = 16;
  static const profile = 17;
  static const recommendations = 18;
  static const routine = 19;
  static const done = 20;

  static OnboardingStep of(int number) => all[number - 1];

  static List<OnboardingStep> get all {
    final l = l10n;
    return [
      const OnboardingStep(number: 1, kind: StepKind.hero),
      OnboardingStep(
        number: 2,
        kind: StepKind.form,
        eye: l.onbAccountEye,
        title: l.onbAccountTitle,
        body: l.onbAccountBody,
        cta: l.onbAccountCta,
      ),
      OnboardingStep(
        number: 3,
        kind: StepKind.form,
        eye: l.onbLoginEye,
        title: l.onbLoginTitle,
        body: l.onbLoginBody,
        cta: l.onbLoginCta,
        alt: l.onbLoginForgot,
      ),
      OnboardingStep(
        number: 4,
        kind: StepKind.choice,
        eye: l.onbAgeEye,
        title: l.onbAgeTitle,
        body: l.onbAgeBody,
        options: [
          StepOption(l.onbAgeYes, Symbols.check_circle, on: true),
          StepOption(l.onbAgeNo, Symbols.block),
        ],
      ),
      OnboardingStep(
        number: 5,
        kind: StepKind.choice,
        eye: l.onbLanguageEye,
        title: l.onbLanguageTitle,
        body: l.onbLanguageBody,
        // Options: every AppLanguage, shown by MfLanguageList.
      ),
      OnboardingStep(
        number: 6,
        kind: StepKind.info,
        eye: l.onbIntroEye,
        title: l.onbIntroTitle,
        body: l.onbIntroBody,
        items: [
          StepItem(
            Symbols.assignment,
            l.onbIntroUnderstandTitle,
            l.onbIntroUnderstandBody,
          ),
          StepItem(
            Symbols.self_improvement,
            l.onbIntroPractiseTitle,
            l.onbIntroPractiseBody,
          ),
          StepItem(Symbols.blur_on, l.onbIntroThinkTitle, l.onbIntroThinkBody),
          StepItem(
            Symbols.stethoscope,
            l.onbIntroPersonTitle,
            l.onbIntroPersonBody,
          ),
        ],
      ),
      OnboardingStep(
        number: 7,
        kind: StepKind.choice,
        multi: true,
        skippable: true,
        eye: l.onbGoalsEye,
        title: l.onbGoalsTitle,
        body: l.onbGoalsBody,
        options: [
          StepOption(l.onbGoalSleep, Symbols.bedtime, on: true),
          StepOption(l.onbGoalCalm, Symbols.spa, on: true),
          StepOption(l.onbGoalStress, Symbols.speed),
          StepOption(l.onbGoalMood, Symbols.mood),
          StepOption(l.onbGoalFocus, Symbols.center_focus_strong),
          StepOption(l.onbGoalHabit, Symbols.event_repeat),
        ],
      ),
      OnboardingStep(
        number: 8,
        kind: StepKind.choice,
        multi: true,
        skippable: true,
        eye: l.onbConcernsEye,
        title: l.onbConcernsTitle,
        body: l.onbConcernsBody,
        why: l.onbConcernsWhy,
        options: [
          StepOption(l.onbConcernWindingDown, Symbols.nights_stay, on: true),
          StepOption(l.onbConcernWorry, Symbols.psychology_alt),
          StepOption(l.onbConcernLowEnergy, Symbols.bolt),
          StepOption(l.onbConcernLonely, Symbols.group),
          StepOption(l.onbConcernPressure, Symbols.work, on: true),
        ],
      ),
      OnboardingStep(
        number: 9,
        kind: StepKind.choice,
        skippable: true,
        eye: l.onbDayEye,
        title: l.onbDayTitle,
        body: l.onbDayBody,
        options: [
          StepOption(l.onbDayDesk, Symbols.laptop_mac, on: true),
          StepOption(l.onbDayOnFeet, Symbols.directions_walk),
          StepOption(l.onbDayShifts, Symbols.schedule),
          StepOption(l.onbDayCaring, Symbols.home),
          StepOption(l.onbDayStudying, Symbols.school),
        ],
      ),
      OnboardingStep(
        number: 10,
        kind: StepKind.choice,
        skippable: true,
        eye: l.onbSleepEye,
        title: l.onbSleepTitle,
        body: l.onbSleepBody,
        why: l.onbSleepWhy,
        options: [
          StepOption(l.onbSleepEasily, Symbols.bedtime),
          StepOption(l.onbSleepSlow, Symbols.hourglass_top, on: true),
          StepOption(l.onbSleepWakeNight, Symbols.dark_mode),
          StepOption(l.onbSleepWakeEarly, Symbols.wb_twilight),
          StepOption(l.onbSleepVaries, Symbols.swap_vert),
        ],
      ),
      OnboardingStep(
        number: 11,
        kind: StepKind.choice,
        multi: true,
        skippable: true,
        eye: l.onbExperienceEye,
        title: l.onbExperienceTitle,
        body: l.onbExperienceBody,
        options: [
          StepOption(l.onbExperienceNew, Symbols.fiber_new, on: true),
          StepOption(l.onbExperienceYoga, Symbols.sports_gymnastics),
          StepOption(l.onbExperienceMeditation, Symbols.self_improvement),
          StepOption(l.onbExperienceRegular, Symbols.event_available),
          StepOption(
            l.onbExperienceChair,
            Symbols.chair,
            on: true,
            note: l.onbExperienceChairNote,
          ),
        ],
      ),
      OnboardingStep(
        number: 12,
        kind: StepKind.choice,
        multi: true,
        skippable: true,
        eye: l.onbPrefsEye,
        title: l.onbPrefsTitle,
        body: l.onbPrefsBody,
        options: [
          StepOption(l.onbPrefBreathing, Symbols.air, on: true),
          StepOption(l.onbPrefMeditation, Symbols.self_improvement, on: true),
          StepOption(l.onbPrefYoga, Symbols.sports_gymnastics),
          StepOption(l.onbPrefSleepAudio, Symbols.headphones, on: true),
          StepOption(l.onbPrefJournalling, Symbols.edit_note),
          StepOption(l.onbPrefWalks, Symbols.directions_walk),
        ],
      ),
      OnboardingStep(
        number: 13,
        kind: StepKind.info,
        eye: l.onbCheckEye,
        title: l.onbAssessTitle,
        body: l.onbAssessBody,
        cta: l.onbAssessCta,
        alt: l.onbAssessLater,
        items: [
          StepItem(
            Symbols.info,
            l.onbAssessScreeningTitle,
            l.onbAssessScreeningBody,
          ),
          StepItem(
            Symbols.pause_circle,
            l.onbAssessPauseTitle,
            l.onbAssessPauseBody,
          ),
          StepItem(
            Symbols.lock,
            l.onbAssessPrivateTitle,
            l.onbAssessPrivateBody,
          ),
        ],
      ),
      OnboardingStep(
        number: 14,
        kind: StepKind.choice,
        multi: true,
        eye: l.onbConsentEye,
        title: l.onbConsentTitle,
        body: l.onbConsentBody,
        cta: l.onbConsentCta,
        why: l.onbConsentWhy,
        options: [
          StepOption(
            l.onbConsentProcess,
            Symbols.assignment,
            on: true,
            note: l.onbConsentProcessNote,
          ),
          StepOption(
            l.onbConsentPersonalise,
            Symbols.tune,
            on: true,
            note: l.onbConsentPersonaliseNote,
          ),
          StepOption(
            l.onbConsentCompanion,
            Symbols.blur_on,
            note: l.onbOptional,
          ),
          StepOption(
            l.onbConsentResearch,
            Symbols.insights,
            note: l.onbOptional,
          ),
        ],
      ),
      // Questions and answers come from the wellbeing check itself
      // (`OnboardingNotifier.checkInstrument`), as in Assess.
      OnboardingStep(
        number: 15,
        kind: StepKind.choice,
        cta: l.onbNextQuestion,
        alt: l.onbPauseCheck,
      ),
      OnboardingStep(
        number: 16,
        kind: StepKind.wait,
        eye: l.onbCheckEye,
        title: l.onbAnalysingTitle,
        body: l.onbAnalysingBody,
        cta: l.onbAnalysingCta,
      ),
      OnboardingStep(
        number: 17,
        kind: StepKind.info,
        eye: l.onbProfileEye,
        title: l.onbProfileTitle,
        body: l.onbProfileBody,
        // The areas are the scored check's own (see the step view).
      ),
      OnboardingStep(
        number: 18,
        kind: StepKind.info,
        eye: l.onbRecsEye,
        title: l.onbRecsTitle,
        body: l.onbRecsBody,
        // Items: the goals chosen on step 7 (see the step view). The plan
        // itself is made by the server once onboarding is saved.
      ),
      OnboardingStep(
        number: 19,
        kind: StepKind.info,
        eye: l.onbRoutineEye,
        // Title: the daily time these choices add up to (see the step view).
        body: l.onbRoutineBody,
        cta: l.onbRoutineCta,
        alt: l.onbRoutineEdit,
        // Times of day and the minutes each adds to the daily time budget
        // (`daily_minutes`), which the server's planner keeps the day within.
        // Which practices fill the plan is the server's choice, not ours.
        items: [
          StepItem(
            Symbols.wb_sunny,
            l.commonSlotMorning,
            l.onbRoutineSlotBody(8),
            minutes: 8,
          ),
          StepItem(
            Symbols.light_mode,
            l.commonSlotMidday,
            l.onbRoutineSlotBody(3),
            minutes: 3,
          ),
          StepItem(
            Symbols.nights_stay,
            l.commonSlotEvening,
            l.onbRoutineSlotBody(12),
            minutes: 12,
          ),
        ],
      ),
      OnboardingStep(
        number: 20,
        kind: StepKind.done,
        eye: l.onbDoneEye,
        title: l.onbDoneTitleShort,
        body: l.onbDoneBody,
      ),
    ];
  }

  /// Step 5 · "Comfort and access" preferences (blueprint §4.1).
  static List<(String, String, IconData)> get access {
    final l = l10n;
    return [
      (l.onbAccessLargerText, l.onbAccessLargerTextBody, Symbols.format_size),
      (l.onbAccessReduceMotion, l.onbAccessReduceMotionBody, Symbols.animation),
      (l.onbAccessCaptions, l.onbAccessCaptionsBody, Symbols.closed_caption),
    ];
  }
}
