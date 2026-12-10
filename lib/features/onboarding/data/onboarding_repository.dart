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
import '../../../core/accessibility/a11y_prefs.dart';
import '../../../core/flags/build_flags.dart';
import 'onboarding_steps.dart';

/// The parts of setting up that live on Home after "Get started" (age and
/// account). Each runs a slice of the board steps and saves on its own.
enum SetupPart {
  about(OnboardingSteps.language, OnboardingSteps.preferences),
  check(OnboardingSteps.assessIntro, OnboardingSteps.profile),
  routine(OnboardingSteps.recommendations, OnboardingSteps.routine);

  const SetupPart(this.first, this.last);
  final int first, last;

  bool holds(int step) => step >= first && step <= last;

  static SetupPart? byName(String? name) =>
      values.where((p) => p.name == name).firstOrNull;
}

/// How far a person has got with the Home setup card, from `profile.setup`.
@immutable
class SetupStatus {
  const SetupStatus(this.parts, {this.acknowledged = false});

  /// Part → 'done', 'paused' or 'deferred' (absent: not started).
  final Map<String, String> parts;

  /// The "You're all set" card was dismissed.
  final bool acknowledged;

  bool done(SetupPart p) => parts[p.name] == 'done';

  factory SetupStatus.of(Map<String, dynamic> profile) {
    final raw = profile['setup'];
    if (raw is Map) {
      return SetupStatus({
        for (final e in raw.entries)
          if (e.value is String) e.key.toString(): e.value as String,
      }, acknowledged: raw['acknowledged'] == true);
    }
    // Finished the old all-in-one onboarding: nothing left to set up.
    if (profile.containsKey('goals')) {
      return SetupStatus({
        for (final p in SetupPart.values) p.name: 'done',
      }, acknowledged: true);
    }
    return const SetupStatus({});
  }
}

/// Everything the person has told us. "Get started" asks age, then creates
/// the account (`/auth/register`) and marks it ready (`/me/onboarding`).
/// The rest is the [SetupPart]s, each saved with `PATCH /me` (and
/// `/consents`) as it is finished.
@immutable
class OnboardingState {
  const OnboardingState({
    this.step = OnboardingSteps.age,
    this.part,
    this.partEnded = false,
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

  /// The Home setup part being run; null during "Get started".
  final SetupPart? part;

  /// The part's last step moved on (or it was left early): time to save.
  final bool partEnded;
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
    SetupPart? Function()? part,
    bool? partEnded,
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
    part: part == null ? this.part : part(),
    partEnded: partEnded ?? this.partEnded,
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

  /// The profile keys each Home setup part saves.
  static const partKeys = {
    SetupPart.about: [
      'goals',
      'concerns',
      'day',
      'sleep_pattern',
      'experience',
      'preferences',
      'language',
      'prefer_chair',
      'access',
    ],
    SetupPart.check: ['privacy', 'initial_check'],
    SetupPart.routine: [
      'daily_minutes',
      'routine',
      'routine_times',
      'reminders',
    ],
  };

  Map<String, dynamic> profileFor(SetupPart part) {
    final all = toProfile();
    return {for (final k in partKeys[part]!) k: all[k]};
  }

  /// Status of [part] once its last step is passed or it is left early.
  String statusOf(SetupPart part) => switch (part) {
    SetupPart.check =>
      checkRecord != null
          ? 'done'
          : checkPaused
          ? 'paused'
          : 'deferred',
    _ => 'done',
  };

  /// Picks and toggles as saved earlier, so a part opened later (e.g. the
  /// routine, which lists the goals) shows what the person already chose.
  OnboardingState hydrated(Map<String, dynamic> profile) {
    List<bool> mark(int step, List<String> keys, Object? saved) {
      final chosen = switch (saved) {
        final List<dynamic> l => l.map((e) => '$e').toSet(),
        final String one => {one},
        _ => null,
      };
      if (chosen == null) return picksFor(step);
      return [for (final k in keys) chosen.contains(k)];
    }

    final access = profile['access'];
    final times = profile['routine_times'];
    final privacy = profile['privacy'];
    return copyWith(
      picks: {
        ...picks,
        OnboardingSteps.goals: mark(
          OnboardingSteps.goals,
          _goalKeys,
          profile['goals'],
        ),
        OnboardingSteps.concerns: mark(
          OnboardingSteps.concerns,
          _concernKeys,
          profile['concerns'],
        ),
        OnboardingSteps.lifestyle: mark(
          OnboardingSteps.lifestyle,
          _dayKeys,
          profile['day'],
        ),
        OnboardingSteps.sleep: mark(
          OnboardingSteps.sleep,
          _sleepKeys,
          profile['sleep_pattern'],
        ),
        OnboardingSteps.experience: mark(
          OnboardingSteps.experience,
          _experienceKeys,
          profile['experience'],
        ),
        OnboardingSteps.preferences: mark(
          OnboardingSteps.preferences,
          _preferenceKeys,
          profile['preferences'],
        ),
        if (privacy is Map)
          OnboardingSteps.consent: [
            privacy['process_results'] == true,
            privacy['personalise'] == true,
            privacy['companion_uses_results'] == true,
            privacy['research'] == true,
          ],
      },
      access: access is Map
          ? [
              access['larger_text'] == true,
              access['reduce_motion'] == true,
              access['captions'] != false,
            ]
          : null,
      routine: times is List
          ? [for (final slot in _routineSlots) times.contains(slot)]
          : null,
      mediaConsent: privacy is Map ? privacy['voice_video'] == true : null,
    );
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
    // Signing out (or the session expiring) forgets the answers.
    ref.listen(sessionProvider.select((s) => s.signedIn), (was, now) {
      if (was == true && !now) state = const OnboardingState();
    });
    return const OnboardingState();
  }

  /// Get started · the account step. Server errors show in the step: an
  /// email already in use under the email field, anything else above the
  /// form. Returns true once the account exists and is ready.
  Future<bool> createAccount() async {
    state = state.copyWith(accountAttempted: true, accountError: () => null);
    if (!state.accountValid || state.busy) return false;
    // Came back here after the account was created: just finish.
    if (ref.read(sessionProvider).signedIn) return _completeGetStarted();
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
    return _completeGetStarted();
  }

  /// Marks the account ready (the person said they are 18 or over) with
  /// the language they use. Everything else is the Home setup card.
  Future<bool> _completeGetStarted() async {
    state = state.copyWith(busy: true, accountError: () => null);
    try {
      final name = state.firstName.trim();
      await ref
          .read(sessionProvider.notifier)
          .completeOnboarding(
            firstName: name.isEmpty ? null : name,
            profile: {
              'language': currentLanguage.code,
              'adult_confirmed': true,
              'setup': <String, dynamic>{},
            },
          );
      return true;
    } on ApiException catch (e) {
      if (ref.mounted) state = state.copyWith(accountError: () => e.message);
      return false;
    } finally {
      if (ref.mounted) state = state.copyWith(busy: false);
    }
  }

  /// Opens a Home setup part at its first step, with what was saved before.
  void startPart(SetupPart part) {
    final profile = ref.read(sessionProvider).profile;
    state = OnboardingState(
      step: part.first,
      part: part,
      firstName: ref.read(sessionProvider).firstName,
    ).hydrated(profile);
    // Never say "you chose this" about goals nobody chose: until "About
    // you" is saved, the plan starts from no goals.
    if (part != SetupPart.about && profile['goals'] is! List) {
      final none = [
        for (final _ in OnboardingSteps.of(OnboardingSteps.goals).options)
          false,
      ];
      state = state.copyWith(
        picks: {...state.picks, OnboardingSteps.goals: none},
      );
    }
  }

  /// Saves the part that just ended (profile, consents, comfort settings)
  /// and records it on the setup card. Throws [ApiException].
  Future<void> savePart() async {
    final part = state.part;
    if (part == null || state.busy) return;
    state = state.copyWith(busy: true);
    try {
      final session = ref.read(sessionProvider);
      final setup = {
        ...?(session.profile['setup'] as Map?)?.cast<String, dynamic>(),
        part.name: state.statusOf(part),
      };
      if (part == SetupPart.check &&
          state.picks.containsKey(OnboardingSteps.consent)) {
        await ref.read(onboardingApiProvider).saveConsents(state.toConsents());
      }
      await ref
          .read(sessionProvider.notifier)
          .updateProfile(profile: {...state.profileFor(part), 'setup': setup});
      if (part == SetupPart.about) {
        // Comfort choices become the app-wide accessibility settings.
        final access = state.access;
        ref
            .read(a11yPrefsProvider.notifier)
            .update(
              (p) => p.copyWith(
                textScale: access[0] ? 1.15 : 1.0,
                reduceMotion: access[1],
                captions: access[2],
              ),
            );
      }
    } finally {
      if (ref.mounted) state = state.copyWith(busy: false);
    }
  }

  /// A save failed: stay on the part's last screen.
  void resumePart() => state = state.copyWith(partEnded: false);

  /// Step 20 · the old all-in-one finish, kept for design previews.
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

  /// Age is asked before the account, so normally nothing exists yet. Only
  /// someone already signed in (an account from before this flow) has
  /// one, and we may not keep a minor's details: delete it now, as the
  /// stop screen promises. Deleting signs out, which resets the answers,
  /// so the stop screen is set again after.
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
    if (!designPreviews) return;
    final part = SetupPart.values.where((p) => p.holds(step)).firstOrNull;
    state = state.copyWith(part: () => part, step: step.clamp(2, 20));
  }

  /// Moves to [step]. Inside a setup part, a step outside the part ends it
  /// (the screen then saves and returns Home).
  void _go(int step) {
    final part = state.part;
    if (part != null && !part.holds(step)) {
      state = state.copyWith(partEnded: true);
      return;
    }
    state = state.copyWith(step: step.clamp(2, 20));
  }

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
        // Signed in already (an older account): nothing more to create.
        if (ref.read(sessionProvider).signedIn) {
          _completeGetStarted();
          return false;
        }
        _go(OnboardingSteps.account);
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
    // From the Home card, "later" simply goes back Home.
    if (state.part == SetupPart.check) {
      state = state.copyWith(partEnded: true);
      return;
    }
    _go(OnboardingSteps.consent);
  }

  /// False on age for someone already signed in: Welcome would only send
  /// them back here. The back arrow is hidden then.
  bool get canGoBack =>
      state.underage ||
      state.part != null ||
      state.step != OnboardingSteps.age ||
      !ref.read(sessionProvider).signedIn;

  /// Returns false when there is nowhere to go back to inside the flow
  /// (the caller leaves to Welcome).
  bool back() {
    if (state.underage) {
      clearUnderage();
      return true;
    }
    // The first step of a part goes back Home; of Get started, to Welcome.
    if (state.part case final part? when state.step == part.first) {
      return false;
    }
    switch (state.step) {
      case OnboardingSteps.age when !canGoBack:
        return true;
      case OnboardingSteps.age:
        return false;
      case OnboardingSteps.account:
        _go(OnboardingSteps.age);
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
