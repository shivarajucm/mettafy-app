import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../assessment/data/assessment_repository.dart'
    show assessInstrumentsProvider, assessSessionsProvider, instrumentProvider;
import '../../assessment/data/instrument_registry.dart';
import '../../assessment/domain/assessment_models.dart';
import 'onboarding_api.dart';
import '../../../core/flags/build_flags.dart';
import 'onboarding_steps.dart';

/// Everything the person has told us during onboarding. The account is
/// created on step 2 (`/auth/register`); the answers are saved as the
/// profile (`/me/onboarding`) and consents (`/consents`) when they finish.
@immutable
class OnboardingState {
  const OnboardingState({
    this.step = OnboardingSteps.account,
    this.firstName = '',
    this.email = '',
    this.password = '',
    this.accountAttempted = false,
    this.picks = const {},
    this.underage = false,
    this.access = const [false, false, true],
    this.mediaConsent = false,
    this.question = 0,
    this.answers = const [],
    this.checkDeferred = false,
    this.checkPaused = false,
    this.profileReady = false,
    this.checkRecord,
    this.checkError,
    this.routine = const [true, true, true],
    this.busy = false,
    this.accountError,
    this.emailServerError,
    this.emailAtError = '',
  });

  /// Board step number, 2–20 (1 is Welcome, 3 is Log in).
  final int step;
  final String firstName;
  final String email;
  final String password;

  /// Errors show only after the first attempt to continue.
  final bool accountAttempted;

  /// Selections per choice step, keyed by board step number.
  final Map<int, List<bool>> picks;

  /// Answered "No, I am under 18" and pressed Continue.
  final bool underage;

  /// Larger text · reduce motion · captions (see `OnboardingSteps.access`).
  final List<bool> access;

  /// Separate, revocable consent for optional voice and video check-ins.
  final bool mediaConsent;

  /// Index into the wellbeing check's questions.
  final int question;

  /// Answer per question (the response option's value) or null when
  /// skipped.
  final List<int?> answers;

  /// "Do this later" on the check introduction.
  final bool checkDeferred;

  /// "Pause and finish later" during the check.
  final bool checkPaused;

  /// The analysing step has finished (scored, or failed: [checkError]).
  final bool profileReady;

  /// The scored wellbeing check, as saved in Assess.
  final AssessmentRecord? checkRecord;

  /// Why the check could not be scored (offline …); null otherwise.
  final String? checkError;

  /// Which first-routine items are kept.
  final List<bool> routine;

  /// Creating the account or finishing is in flight.
  final bool busy;

  /// Server message for step 2 that isn't about one field (offline …).
  final String? accountError;

  /// Server message about the email (already taken), shown under the field
  /// until the email changes.
  final String? emailServerError;
  final String emailAtError;

  List<bool> picksFor(int step) =>
      picks[step] ?? [for (final o in OnboardingSteps.of(step).options) o.on];

  String? get nameError => !accountAttempted || firstName.trim().isNotEmpty
      ? null
      : l10n.onbNameError;
  String? get emailError {
    if (!accountAttempted) return null;
    final e = email.trim();
    if (e.isEmpty) return l10n.onbEmailRequired;
    if (!e.contains('@') || !e.contains('.')) {
      return l10n.onbEmailInvalid;
    }
    if (emailServerError != null && e == emailAtError) return emailServerError;
    return null;
  }

  String? get passwordError =>
      !accountAttempted || password.length >= 12 ? null : l10n.onbPasswordError;

  bool get accountValid =>
      firstName.trim().isNotEmpty &&
      email.contains('@') &&
      email.contains('.') &&
      password.length >= 12;

  /// The first two consent choices are needed for the check.
  bool get requiredConsentsGiven {
    final p = picksFor(OnboardingSteps.consent);
    return p[0] && p[1];
  }

  int get routineMinutes {
    final items = OnboardingSteps.of(OnboardingSteps.routine).items;
    var m = 0;
    for (var i = 0; i < items.length; i++) {
      if (routine[i]) m += items[i].minutes ?? 0;
    }
    return m;
  }

  int? answerFor(int q) => q < answers.length ? answers[q] : null;

  OnboardingState copyWith({
    int? step,
    String? firstName,
    String? email,
    String? password,
    bool? accountAttempted,
    Map<int, List<bool>>? picks,
    bool? underage,
    List<bool>? access,
    bool? mediaConsent,
    int? question,
    List<int?>? answers,
    bool? checkDeferred,
    bool? checkPaused,
    bool? profileReady,
    AssessmentRecord? Function()? checkRecord,
    String? Function()? checkError,
    List<bool>? routine,
    bool? busy,
    String? Function()? accountError,
    String? Function()? emailServerError,
    String? emailAtError,
  }) => OnboardingState(
    step: step ?? this.step,
    firstName: firstName ?? this.firstName,
    email: email ?? this.email,
    password: password ?? this.password,
    accountAttempted: accountAttempted ?? this.accountAttempted,
    picks: picks ?? this.picks,
    underage: underage ?? this.underage,
    access: access ?? this.access,
    mediaConsent: mediaConsent ?? this.mediaConsent,
    question: question ?? this.question,
    answers: answers ?? this.answers,
    checkDeferred: checkDeferred ?? this.checkDeferred,
    checkPaused: checkPaused ?? this.checkPaused,
    profileReady: profileReady ?? this.profileReady,
    checkRecord: checkRecord == null ? this.checkRecord : checkRecord(),
    checkError: checkError == null ? this.checkError : checkError(),
    routine: routine ?? this.routine,
    busy: busy ?? this.busy,
    accountError: accountError == null ? this.accountError : accountError(),
    emailServerError: emailServerError == null
        ? this.emailServerError
        : emailServerError(),
    emailAtError: emailAtError ?? this.emailAtError,
  );

  // ── What gets saved when onboarding finishes ────────────────────────────

  static const _goalKeys = [
    'sleep',
    'calm',
    'stress',
    'mood',
    'focus',
    'habit',
  ];
  static const _concernKeys = [
    'winding_down',
    'worry',
    'low_energy_or_mood',
    'loneliness',
    'work_or_study_pressure',
  ];
  static const _dayKeys = ['desk', 'on_feet', 'shifts', 'caring', 'studying'];
  static const _sleepKeys = [
    'falls_asleep_easily',
    'slow_to_fall_asleep',
    'wakes_in_night',
    'wakes_early',
    'varies',
  ];
  static const _experienceKeys = [
    'new',
    'some_yoga',
    'some_meditation',
    'regular',
    'prefers_chair',
  ];
  static const _preferenceKeys = [
    'breathing',
    'meditation',
    'yoga',
    'sleep_audio',
    'journalling',
    'walks',
  ];
  static const _routineSlots = ['morning', 'midday', 'evening'];

  List<String> _chosen(int step, List<String> keys) {
    final p = picksFor(step);
    return [
      for (var i = 0; i < keys.length && i < p.length; i++)
        if (p[i]) keys[i],
    ];
  }

  String? _one(int step, List<String> keys) {
    final c = _chosen(step, keys);
    return c.isEmpty ? null : c.first;
  }

  /// Preferences only (`users.profile`): never the wellbeing-check answers,
  /// which belong to the assessment service.
  Map<String, dynamic> toProfile() {
    final routineDef = OnboardingSteps.of(OnboardingSteps.routine).items;
    final consent = picksFor(OnboardingSteps.consent);
    return {
      'goals': _chosen(OnboardingSteps.goals, _goalKeys),
      'concerns': _chosen(OnboardingSteps.concerns, _concernKeys),
      'day': _one(OnboardingSteps.lifestyle, _dayKeys),
      'sleep_pattern': _one(OnboardingSteps.sleep, _sleepKeys),
      'experience': _chosen(OnboardingSteps.experience, _experienceKeys),
      'preferences': _chosen(OnboardingSteps.preferences, _preferenceKeys),
      // Chosen on the language step (MfLanguageList switches it live).
      'language': currentLanguage.code,
      // Read by the daily planner (backend wellness/recommender.py).
      'prefer_chair': _chosen(
        OnboardingSteps.experience,
        _experienceKeys,
      ).contains('prefers_chair'),
      'daily_minutes': [
        for (var i = 0; i < routineDef.length; i++)
          if (routine[i]) routineDef[i].minutes,
      ].fold<int>(0, (a, m) => a + (m ?? 0)),
      'access': {
        'larger_text': access[0],
        'reduce_motion': access[1],
        'captions': access[2],
      },
      'routine': [
        for (var i = 0; i < routineDef.length; i++)
          if (routine[i])
            {'slot': _routineSlots[i], 'minutes': routineDef[i].minutes},
      ],
      'routine_times': [
        for (var i = 0; i < _routineSlots.length; i++)
          if (routine[i]) _routineSlots[i],
      ],
      'reminders': {
        'routine': routine.any((r) => r),
        'slots': [
          for (var i = 0; i < _routineSlots.length; i++)
            if (routine[i]) _routineSlots[i],
        ],
      },
      'privacy': {
        'process_results': consent[0],
        'personalise': consent[1],
        'companion_uses_results': consent[2],
        'research': consent[3],
        'voice_video': mediaConsent,
      },
      'initial_check': checkDeferred
          ? 'deferred'
          : checkPaused
          ? 'paused'
          : 'answered',
    };
  }

  /// Consent step → `/consents/{purpose}`. "Process my answers" has no
  /// separate purpose (it is part of using the check) and stays in the
  /// profile's privacy choices.
  Map<String, bool> toConsents() {
    final p = picksFor(OnboardingSteps.consent);
    return {
      'trends': p[1],
      'ai_processing': p[2],
      'research': p[3],
      'audio': mediaConsent,
      'video': mediaConsent,
    };
  }
}

class OnboardingNotifier extends Notifier<OnboardingState> {
  /// The starting check is Assess's own wellbeing check: the same wording,
  /// scoring and versioning, and the result is kept in Assess.
  static const checkInstrument = 'wellbeing';

  /// False when the server has said it doesn't offer the starting check
  /// (in production, until its thresholds are clinically signed off): the
  /// check steps are then skipped rather than asked and left unscored.
  bool get checkOffered {
    final c = ref.read(assessInstrumentsProvider);
    return !c.fromServer || c.byId.containsKey(checkInstrument);
  }

  /// The check as Assess has it (the server's wording once loaded).
  Instrument get check =>
      ref.read(instrumentProvider(checkInstrument)) ??
      InstrumentRegistry.wellbeing;
  @override
  OnboardingState build() {
    // Signing out (or the session expiring) forgets the answers. Signing in
    // (someone who left onboarding part-way and came back) skips the
    // account step: the account already exists.
    ref.listen(sessionProvider.select((s) => s.signedIn), (was, now) {
      if (was == true && !now) state = const OnboardingState();
      if (now && state.step == OnboardingSteps.account) {
        _go(OnboardingSteps.age);
      }
    });
    return ref.read(sessionProvider).signedIn
        ? const OnboardingState(step: OnboardingSteps.age)
        : const OnboardingState();
  }

  /// Step 2 · creates the account. Server errors show in the step: an
  /// email already in use under the email field, anything else above the
  /// form. Returns true when the flow moved on.
  Future<bool> createAccount() async {
    state = state.copyWith(accountAttempted: true, accountError: () => null);
    if (!state.accountValid || state.busy) return false;
    final session = ref.read(sessionProvider);
    // Came back to this step after creating the account: just carry on.
    if (session.signedIn) {
      _go(OnboardingSteps.age);
      return true;
    }
    state = state.copyWith(busy: true);
    try {
      await ref
          .read(sessionProvider.notifier)
          .register(
            email: state.email,
            password: state.password,
            firstName: state.firstName,
          );
      state = state.copyWith(busy: false, emailServerError: () => null);
      _go(OnboardingSteps.age);
      return true;
    } on ApiException catch (e) {
      state = e.status == 409
          ? state.copyWith(
              busy: false,
              emailServerError: () => e.message,
              emailAtError: state.email.trim(),
            )
          : state.copyWith(busy: false, accountError: () => e.message);
      return false;
    }
  }

  /// Step 20 · saves consents and the profile, and marks the account
  /// ready. Throws [ApiException] (the caller shows a toast).
  Future<void> finish({String? firstName}) async {
    if (state.busy) return;
    state = state.copyWith(busy: true);
    try {
      await ref.read(onboardingApiProvider).saveConsents(state.toConsents());
      await ref
          .read(sessionProvider.notifier)
          .completeOnboarding(firstName: firstName, profile: state.toProfile());
    } finally {
      if (ref.mounted) state = state.copyWith(busy: false);
    }
  }

  void reset() => state = const OnboardingState();

  void setFirstName(String v) => state = state.copyWith(firstName: v);
  void setEmail(String v) => state = state.copyWith(email: v);
  void setPassword(String v) => state = state.copyWith(password: v);

  /// Single choice selects one; multi choice toggles.
  void pick(int step, int index) {
    final def = OnboardingSteps.of(step);
    final cur = state.picksFor(step);
    final next = [
      for (var j = 0; j < cur.length; j++)
        def.multi ? (j == index ? !cur[j] : cur[j]) : j == index,
    ];
    state = state.copyWith(picks: {...state.picks, step: next});
  }

  void setAccess(int index, bool v) {
    final a = [...state.access]..[index] = v;
    state = state.copyWith(access: a);
  }

  void setMediaConsent(bool v) => state = state.copyWith(mediaConsent: v);

  void setRoutineItem(int index, bool v) {
    final r = [...state.routine]..[index] = v;
    state = state.copyWith(routine: r);
  }

  void answer(int option) {
    final a = [...state.answers];
    while (a.length <= state.question) {
      a.add(null);
    }
    a[state.question] = option;
    // A changed answer needs scoring again.
    state = state.copyWith(answers: a, checkRecord: () => null);
  }

  /// Sends the answers to questions before [upTo] to an Assess session for
  /// the check; unanswered ones before [skipBefore] (default: all of them)
  /// are recorded as skipped.
  Future<void> _sendAnswers(int upTo, {int? skipBefore}) async {
    final sessions = ref.read(assessSessionsProvider.notifier);
    await sessions.start(checkInstrument);
    for (var i = 0; i < upTo; i++) {
      final v = state.answerFor(i);
      if (v != null) {
        await sessions.answer(checkInstrument, i, v);
      } else if (i < (skipBefore ?? upTo)) {
        await sessions.skip(checkInstrument, i);
      }
    }
  }

  /// Step 16 · scores the check on the server. The result is the person's
  /// own (shown on step 17 and kept in Assess); on failure step 17 says so.
  Future<void> submitCheck() async {
    if (state.checkRecord != null) {
      state = state.copyWith(profileReady: true);
      return;
    }
    state = state.copyWith(profileReady: false, checkError: () => null);
    try {
      await _sendAnswers(check.count);
      final r = await ref
          .read(assessSessionsProvider.notifier)
          .complete(checkInstrument);
      if (ref.mounted) {
        state = state.copyWith(profileReady: true, checkRecord: () => r);
      }
    } on ApiException catch (e) {
      if (ref.mounted) {
        state = state.copyWith(profileReady: true, checkError: () => e.message);
      }
    }
  }

  /// "Pause and finish later": keeps the answers so far as an unfinished
  /// check in Assess, then carries on. Returns the error message when the
  /// answers could not be saved, else null.
  Future<String?> pauseCheck() async {
    state = state.copyWith(checkPaused: true);
    _go(OnboardingSteps.recommendations);
    try {
      // The question on screen keeps its answer if it has one, but is not
      // marked skipped: the check resumes there.
      await _sendAnswers(state.question + 1, skipBefore: state.question);
      await ref
          .read(assessSessionsProvider.notifier)
          .goTo(checkInstrument, state.question);
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  void clearUnderage() => state = state.copyWith(underage: false);

  /// Step 2 already created an account, but we may not keep a minor's
  /// details: delete it now, as the stop screen promises. Deleting signs
  /// out, which resets the answers, so the stop screen is set again after.
  /// "I chose the wrong answer" then starts again from the account step.
  Future<void> _removeUnderAgeAccount() async {
    if (!ref.read(sessionProvider).signedIn) return;
    try {
      await ref
          .read(sessionProvider.notifier)
          .deleteAccount(reason: 'under_age');
    } on ApiException {
      // Offline: sign out here anyway; the server keeps an unfinished
      // account with no data, which the admin purge removes.
      await ref.read(sessionProvider.notifier).signOut();
    }
    if (ref.mounted) state = state.copyWith(underage: true);
  }

  /// Design review only (`/onboarding?step=N` with [designPreviews]).
  void previewStep(int step) {
    if (designPreviews) _go(step);
  }

  void _go(int step) => state = state.copyWith(step: step.clamp(2, 20));

  /// Advances from the current step, following the flow's branches.
  /// Returns false when the step could not advance (validation).
  bool next() {
    final s = state.step;
    switch (s) {
      case OnboardingSteps.account:
        // Needs the server: see [createAccount].
        createAccount();
        return false;
      case OnboardingSteps.age:
        if (state.picksFor(s)[1]) {
          state = state.copyWith(underage: true);
          _removeUnderAgeAccount();
          return false;
        }
        _go(OnboardingSteps.language);
      case OnboardingSteps.preferences:
        if (checkOffered) {
          _go(OnboardingSteps.assessIntro);
        } else {
          state = state.copyWith(checkDeferred: true);
          _go(OnboardingSteps.consent);
        }
      case OnboardingSteps.assessIntro:
        state = state.copyWith(checkDeferred: false, checkPaused: false);
        _go(OnboardingSteps.consent);
      case OnboardingSteps.consent:
        if (state.checkDeferred && !state.requiredConsentsGiven) {
          _go(OnboardingSteps.recommendations);
        } else if (!state.requiredConsentsGiven) {
          return false;
        } else {
          _go(
            state.checkDeferred
                ? OnboardingSteps.recommendations
                : OnboardingSteps.question,
          );
        }
      case OnboardingSteps.question:
        if (state.question < check.count - 1) {
          state = state.copyWith(question: state.question + 1);
        } else {
          state = state.copyWith(profileReady: false);
          _go(OnboardingSteps.analysing);
        }
      default:
        _go(s + 1);
    }
    return true;
  }

  /// Skip on optional steps: move on without changing the answers.
  void skip() {
    // Preferences → the check, unless the check isn't offered (see [next]).
    if (state.step == OnboardingSteps.preferences) {
      next();
    } else {
      _go(state.step + 1);
    }
  }

  /// "Do this later" on the check introduction.
  void deferCheck() {
    state = state.copyWith(checkDeferred: true);
    _go(OnboardingSteps.consent);
  }

  /// False on the first step a signed-in person sees (age): the account
  /// exists, and Welcome would only send them back here. The back arrow
  /// is hidden then.
  bool get canGoBack =>
      state.underage ||
      state.step != OnboardingSteps.age ||
      !ref.read(sessionProvider).signedIn;

  /// Returns false when there is nowhere to go back to inside the flow
  /// (the caller leaves to Welcome).
  bool back() {
    if (state.underage) {
      clearUnderage();
      return true;
    }
    switch (state.step) {
      case OnboardingSteps.account:
        return false;
      // Once signed in, the account step is behind the person: its form
      // could not change the account. Age is then the first step.
      case OnboardingSteps.age when !canGoBack:
        return true;
      case OnboardingSteps.age:
        _go(OnboardingSteps.account);
      case OnboardingSteps.question when state.question > 0:
        state = state.copyWith(question: state.question - 1);
      case OnboardingSteps.analysing || OnboardingSteps.profile:
        _go(OnboardingSteps.question);
      case OnboardingSteps.consent when !checkOffered:
        _go(OnboardingSteps.preferences);
      case OnboardingSteps.recommendations
          when state.checkDeferred || state.checkPaused:
        _go(
          state.checkPaused
              ? OnboardingSteps.question
              : OnboardingSteps.consent,
        );
        state = state.copyWith(checkPaused: false);
      default:
        _go(state.step - 1);
    }
    return true;
  }
}

final onboardingProvider =
    NotifierProvider<OnboardingNotifier, OnboardingState>(
      OnboardingNotifier.new,
    );

/// Where a person with a session restored from a previous visit belongs,
/// or null when nobody is signed in (Welcome and Splash use this).
String? restoredSessionRoute(Ref ref) {
  final s = ref.watch(sessionProvider);
  if (!s.signedIn || !ref.read(onboardingApiProvider).hasStoredSession) {
    return null;
  }
  return switch (s.role) {
    AppRole.professional => Routes.pro,
    AppRole.admin => Routes.admin,
    AppRole.consumer => s.onboarded ? Routes.home : Routes.onboarding,
  };
}

final restoredSessionRouteProvider = Provider.autoDispose<String?>(
  restoredSessionRoute,
);
