import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import 'routine_repository.dart';
import 'wellness_api.dart';
import 'wellness_catalog.dart';

/// Members only: wellness endpoints refuse other roles.
bool _isMember(Ref ref) => ref.watch(
  sessionProvider.select((s) => s.signedIn && s.role == AppRole.consumer),
);

// ── Saved sessions ─────────────────────────────────────────────────────────

/// Saved (bookmarked) practices. Toggling is instant and rolls back if the
/// server can't save it.
class SavedActivitiesNotifier extends Notifier<Set<String>> {
  @override
  Set<String> build() {
    if (_isMember(ref)) Future.microtask(_load);
    return const {};
  }

  Future<void> _load() async {
    try {
      final items = await ref.read(wellnessApiProvider).saved();
      if (ref.mounted) state = {for (final a in items) a.id};
    } on ApiException {
      // Keep the empty set; the sheet shows its empty state.
    }
  }

  /// Returns true when the activity is now saved.
  bool toggle(String id) {
    final before = state;
    final next = {...state};
    final added = next.add(id);
    if (!added) next.remove(id);
    state = next;
    final api = ref.read(wellnessApiProvider);
    (added ? api.save(id) : api.unsave(id)).catchError((Object _) {
      if (ref.mounted) state = before;
    });
    return added;
  }
}

final savedActivitiesProvider =
    NotifierProvider<SavedActivitiesNotifier, Set<String>>(
      SavedActivitiesNotifier.new,
    );

// ── Library search and filters ─────────────────────────────────────────────

enum DurationFilter {
  any(null, null),
  short(null, 4),
  medium(5, 15),
  long(16, null);

  const DurationFilter(this.min, this.max);
  String get label => switch (this) {
    any => l10n.wellDurationAny,
    short => l10n.wellDurationShort,
    medium => l10n.wellDurationMedium,
    long => l10n.wellDurationLong,
  };
  final int? min;
  final int? max;

  bool matches(int m) =>
      (min == null || m >= min!) && (max == null || m <= max!);
}

enum FormatFilter {
  any(null),
  video(ActivityFormat.video),
  audio(ActivityFormat.audio),
  guided(ActivityFormat.guided),
  read(ActivityFormat.text);

  const FormatFilter(this.format);
  String get label => switch (this) {
    any => l10n.wellFormatAny,
    video => l10n.wellFormatVideo,
    audio => l10n.wellFormatAudio,
    guided => l10n.wellFormatGuided,
    read => l10n.wellFormatRead,
  };
  final ActivityFormat? format;

  bool matches(Activity a) => format == null || a.formats.contains(format);
}

/// Categories offered as chips in the library.
const libraryCategories = [
  ActivityCategory.yoga,
  ActivityCategory.meditation,
  ActivityCategory.breathing,
  ActivityCategory.sleep,
  ActivityCategory.stress,
  ActivityCategory.activation,
  ActivityCategory.reflection,
  ActivityCategory.learning,
];

ActivityCategory? categoryFromQuery(String? q) {
  if (q == null) return null;
  for (final c in ActivityCategory.values) {
    if (c.name == q || c.label.toLowerCase() == q.toLowerCase()) return c;
  }
  return null;
}

class LibraryQuery {
  const LibraryQuery({
    this.category,
    this.text = '',
    this.duration = DurationFilter.any,
    this.format = FormatFilter.any,
    this.chairOnly = false,
    this.eyesOpenOnly = false,
  });

  final ActivityCategory? category;
  final String text;
  final DurationFilter duration;
  final FormatFilter format;
  final bool chairOnly;
  final bool eyesOpenOnly;

  /// Filters beyond category and search (shown as a count on "Filters").
  int get filterCount =>
      (duration != DurationFilter.any ? 1 : 0) +
      (format != FormatFilter.any ? 1 : 0) +
      (chairOnly ? 1 : 0) +
      (eyesOpenOnly ? 1 : 0);

  bool get isFiltered => filterCount > 0 || text.trim().isNotEmpty;

  LibraryQuery copyWith({
    ActivityCategory? Function()? category,
    String? text,
    DurationFilter? duration,
    FormatFilter? format,
    bool? chairOnly,
    bool? eyesOpenOnly,
  }) => LibraryQuery(
    category: category == null ? this.category : category(),
    text: text ?? this.text,
    duration: duration ?? this.duration,
    format: format ?? this.format,
    chairOnly: chairOnly ?? this.chairOnly,
    eyesOpenOnly: eyesOpenOnly ?? this.eyesOpenOnly,
  );

  @override
  bool operator ==(Object other) =>
      other is LibraryQuery &&
      other.category == category &&
      other.text == text &&
      other.duration == duration &&
      other.format == format &&
      other.chairOnly == chairOnly &&
      other.eyesOpenOnly == eyesOpenOnly;

  @override
  int get hashCode =>
      Object.hash(category, text, duration, format, chairOnly, eyesOpenOnly);
}

class LibraryQueryNotifier extends Notifier<LibraryQuery> {
  @override
  LibraryQuery build() => const LibraryQuery();

  void setCategory(ActivityCategory? c) =>
      state = state.copyWith(category: () => c);
  void setText(String t) => state = state.copyWith(text: t);
  void setDuration(DurationFilter d) => state = state.copyWith(duration: d);
  void setFormat(FormatFilter f) => state = state.copyWith(format: f);
  void setChair(bool v) => state = state.copyWith(chairOnly: v);
  void setEyesOpen(bool v) => state = state.copyWith(eyesOpenOnly: v);

  /// Clears filters and search; keeps the chosen category.
  void clearFilters() => state = LibraryQuery(category: state.category);
}

final libraryQueryProvider =
    NotifierProvider<LibraryQueryNotifier, LibraryQuery>(
      LibraryQueryNotifier.new,
    );

const _typingPause = Duration(milliseconds: 300);

/// Library results from the server: filters plus text search (and meaning-
/// based matches when the local model has indexed the catalogue).
final libraryResultsAsyncProvider = FutureProvider<List<Activity>>((ref) async {
  final q = ref.watch(libraryQueryProvider);
  final api = ref.watch(wellnessApiProvider);
  if (q.text.trim().isNotEmpty) {
    await Future<void>.delayed(_typingPause); // wait for typing to settle
    if (!ref.mounted) return const [];
  }
  return api.activities(
    q: q.text,
    category: q.category,
    minMinutes: q.duration.min,
    maxMinutes: q.duration.max,
    format: q.format.format,
    chair: q.chairOnly,
    eyesOpen: q.eyesOpenOnly,
  );
});

/// The latest results as a plain list (previous results stay while the
/// next search loads).
final libraryResultsProvider = Provider<List<Activity>>(
  (ref) => ref.watch(libraryResultsAsyncProvider).value ?? const [],
);

/// Free-text search (Explore's search field).
final activitySearchProvider = FutureProvider.family<List<Activity>, String>((
  ref,
  text,
) async {
  final api = ref.watch(wellnessApiProvider);
  await Future<void>.delayed(_typingPause);
  if (!ref.mounted) return const [];
  return api.activities(q: text);
});

// ── Practice sessions ──────────────────────────────────────────────────────

/// The session that is open in a player, so finishing and "count it" reach
/// the server. Starting never blocks the player: if the server is slow or
/// unreachable the practice still runs.
class TrackedSession {
  const TrackedSession({
    required this.activityId,
    required this.id,
    this.counted = false,
  });
  final String activityId;
  final Future<String?> id;
  final bool counted;
}

class SessionTrackerNotifier extends Notifier<TrackedSession?> {
  @override
  TrackedSession? build() => null;

  WellnessApi get _api => ref.read(wellnessApiProvider);

  void start(String activityId) {
    final id = _api
        .startSession(activityId)
        .then<String?>((v) => v)
        .catchError((Object _) => null);
    state = TrackedSession(activityId: activityId, id: id);
  }

  /// Player closed: [completed] false means stopped early (never a failure).
  /// A completed session counts toward practice minutes automatically.
  Future<void> finish({required int seconds, required bool completed}) async {
    final s = state;
    if (s == null) return;
    state = TrackedSession(
      activityId: s.activityId,
      id: s.id,
      counted: completed,
    );
    final id = await s.id;
    if (id == null) return;
    try {
      await _api.completeSession(id, seconds: seconds, completed: completed);
      if (ref.mounted) ref.invalidate(practiceWeekProvider);
    } on ApiException {
      // The routine item is still marked on the done screen.
    }
  }

  /// "Count it for today" after stopping early.
  Future<void> countIt(String activityId, int seconds) async {
    final s = state;
    if (s == null || s.activityId != activityId || s.counted) return;
    state = TrackedSession(activityId: s.activityId, id: s.id, counted: true);
    final id = await s.id;
    if (id == null) return;
    try {
      await _api.completeSession(
        id,
        seconds: seconds,
        completed: false,
        countIt: true,
      );
      if (ref.mounted) ref.invalidate(practiceWeekProvider);
    } on ApiException {
      // Counting is a nicety; nothing else depends on it.
    }
  }

  Future<String?> idFor(String activityId) async {
    final s = state;
    return s != null && s.activityId == activityId ? s.id : null;
  }
}

final sessionTrackerProvider =
    NotifierProvider<SessionTrackerNotifier, TrackedSession?>(
      SessionTrackerNotifier.new,
    );

/// Minutes practised per day this week (oldest first), from counted
/// sessions. Home and Insights can read this.
final practiceWeekProvider =
    FutureProvider<List<({DateTime day, int minutes})>>((ref) {
      if (!_isMember(ref)) return const [];
      return ref.watch(wellnessApiProvider).practice();
    });

// ── Session feedback (blueprint §5.5) ──────────────────────────────────────

enum SessionFeedback {
  helpful('helpful'),
  notHelpful('not_helpful'),
  uncomfortable('uncomfortable'),
  worse('made_worse');

  const SessionFeedback(this.apiName);
  String get label => switch (this) {
    helpful => l10n.wellFeedbackHelpful,
    notHelpful => l10n.wellFeedbackNotHelpful,
    uncomfortable => l10n.wellFeedbackUncomfortable,
    worse => l10n.wellFeedbackWorse,
  };
  final String apiName;
}

class SessionFeedbackNotifier extends Notifier<Map<String, SessionFeedback>> {
  @override
  Map<String, SessionFeedback> build() => const {};

  /// Shows the answer straight away and records it. Returns false (and
  /// takes the answer back) if it couldn't be saved.
  Future<bool> set(String activityId, SessionFeedback f) async {
    final before = state;
    state = {...state, activityId: f};
    try {
      final sid = await ref
          .read(sessionTrackerProvider.notifier)
          .idFor(activityId);
      await ref
          .read(wellnessApiProvider)
          .feedback(activityId, f.apiName, sessionId: sid);
      if (!ref.mounted) return true;
      if (f == SessionFeedback.uncomfortable || f == SessionFeedback.worse) {
        // The server stops suggesting it and swaps it out of today's plan.
        ref.invalidate(wellnessCatalogAsyncProvider);
        ref.invalidate(activityDetailProvider(activityId));
        ref.read(todayRoutineProvider.notifier).refresh();
      }
      return true;
    } on ApiException {
      if (ref.mounted) state = before;
      return false;
    }
  }
}

final sessionFeedbackProvider =
    NotifierProvider<SessionFeedbackNotifier, Map<String, SessionFeedback>>(
      SessionFeedbackNotifier.new,
    );

/// Activities that are no longer suggested after "uncomfortable" or
/// "made me feel worse". They stay findable in the library.
final suppressedActivitiesProvider = Provider<Set<String>>(
  (ref) => {
    ...ref.watch(serverSuppressedProvider),
    for (final e in ref.watch(sessionFeedbackProvider).entries)
      if (e.value == SessionFeedback.uncomfortable ||
          e.value == SessionFeedback.worse)
        e.key,
  },
);

// ── Last session outcome (player → completion) ─────────────────────────────

class SessionOutcome {
  const SessionOutcome({
    required this.activityId,
    required this.elapsed,
    required this.completed,
  });
  final String activityId;
  final Duration elapsed;

  /// False when the person stopped early. Stopping is never a failure.
  final bool completed;
}

class LastSessionNotifier extends Notifier<SessionOutcome?> {
  @override
  SessionOutcome? build() => null;

  /// Records the outcome and closes the tracked session on the server.
  void set(SessionOutcome o) {
    state = o;
    ref
        .read(sessionTrackerProvider.notifier)
        .finish(seconds: o.elapsed.inSeconds, completed: o.completed);
  }
}

final lastSessionProvider =
    NotifierProvider<LastSessionNotifier, SessionOutcome?>(
      LastSessionNotifier.new,
    );

// ── Sleep and wind-down ────────────────────────────────────────────────────

/// Shown until the plan loads, and if it can't.
const _defaultWindDown = WindDownState(
  startHm: '22:15',
  lightsOutHm: '22:45',
  minutes: 20,
  steps: [
    'Dim the lights',
    'Set the phone to Do Not Disturb',
    'Body scan for sleep · 12 min',
  ],
  checks: [false, false, false],
);

class WindDownNotifier extends AsyncNotifier<WindDownState> {
  WellnessApi get _api => ref.read(wellnessApiProvider);

  @override
  Future<WindDownState> build() async {
    if (!_isMember(ref)) return _defaultWindDown;
    return ref.watch(wellnessApiProvider).windDown();
  }

  WindDownState get _current => state.value ?? _defaultWindDown;

  Future<void> _save(
    WindDownState optimistic,
    Future<WindDownState> Function() call,
  ) async {
    final before = state;
    state = AsyncData(optimistic);
    try {
      final saved = await call();
      if (ref.mounted) state = AsyncData(saved);
    } on ApiException {
      if (ref.mounted) state = before;
    }
  }

  /// [startHm] / [lightsOutHm] are 24-hour "22:15".
  Future<void> setTimes(String startHm, String lightsOutHm) => _save(
    _current.copyWith(startHm: startHm, lightsOutHm: lightsOutHm),
    () => _api.setWindDown(start: startHm, lightsOut: lightsOutHm),
  );

  Future<void> toggleCheck(int i) {
    final checks = [..._current.checks];
    if (i >= checks.length) return Future.value();
    checks[i] = !checks[i];
    return _save(
      _current.copyWith(checks: checks),
      () => _api.setChecks(checks),
    );
  }
}

final windDownProvider = AsyncNotifierProvider<WindDownNotifier, WindDownState>(
  WindDownNotifier.new,
);

/// Tonight's plan (the default plan until it loads).
final windDownPlanProvider = Provider<WindDownState>(
  (ref) => ref.watch(windDownProvider).value ?? _defaultWindDown,
);

/// True once the person starts wind-down: surfaces dim and nothing that
/// seeks attention moves (Motion · "After wind-down starts").
class WindDownActiveNotifier extends Notifier<bool> {
  @override
  bool build() => false;
  void set(bool v) => state = v;
}

final windDownActiveProvider = NotifierProvider<WindDownActiveNotifier, bool>(
  WindDownActiveNotifier.new,
);

/// Rating values (sent to the server lowercased); show [sleepRatingLabel].
const sleepRatings = ['Restless', 'Okay', 'Rested'];

String sleepRatingLabel(String rating) => switch (rating) {
  'Restless' => l10n.wellSleepRestless,
  'Okay' => l10n.wellSleepOkay,
  'Rested' => l10n.wellSleepRested,
  _ => rating,
};

/// The person's nightly ratings (last two weeks), oldest first.
final sleepNightsProvider = FutureProvider<List<SleepNight>>((ref) {
  if (!_isMember(ref)) return const [];
  return ref.watch(wellnessApiProvider).sleep();
});

DateTime get _lastNight {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day - 1);
}

String _label(String api) => '${api[0].toUpperCase()}${api.substring(1)}';

/// How last night felt ("Restless" / "Okay" / "Rested"), or null.
class SleepRatingNotifier extends Notifier<String?> {
  @override
  String? build() {
    final nights = ref.watch(sleepNightsProvider).value ?? const [];
    final last = _lastNight;
    for (final n in nights) {
      if (n.night == last) return _label(n.rating);
    }
    return null;
  }

  Future<void> set(String v) async {
    final before = state;
    state = v;
    try {
      await ref
          .read(wellnessApiProvider)
          .rateSleep(_lastNight, v.toLowerCase());
    } on ApiException {
      if (ref.mounted) state = before;
    }
  }
}

final sleepRatingProvider = NotifierProvider<SleepRatingNotifier, String?>(
  SleepRatingNotifier.new,
);

/// Stress tools shown on Sleep & stress.
final stressToolsProvider = Provider<List<Activity>>((ref) {
  final all = ref.watch(wellnessCatalogProvider);
  const ids = [
    'five-senses',
    'mindful-pause',
    'muscle-relaxation',
    'worry-parking',
  ];
  return [for (final id in ids) ...all.where((a) => a.id == id)];
});

/// Sleep practices shown on Sleep & stress.
final sleepPracticesProvider = Provider<List<Activity>>((ref) {
  final all = ref.watch(wellnessCatalogProvider);
  const ids = ['body-scan-sleep', 'wind-down', 'sleep-story', 'sleep-basics'];
  return [for (final id in ids) ...all.where((a) => a.id == id)];
});
