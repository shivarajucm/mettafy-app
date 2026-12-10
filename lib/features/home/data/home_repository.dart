import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_client.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import '../../care/data/care_repository.dart';
import '../../wellness/data/routine_repository.dart' show todayRoutineProvider;
import 'home_api.dart';
import '../../../core/i18n/i18n.dart';

/// The lead card on Home changes with what the person most needs next;
/// everything below it stays where they left it (MOB / Home / States).
enum HomeLead {
  newUser,
  returning,
  incomplete,
  completed,
  appointment,
  inactive,
  review;

  /// Name in the design-review state picker.
  String get label => switch (this) {
    HomeLead.newUser => l10n.homeLeadNewUser,
    HomeLead.returning => l10n.homeLeadReturning,
    HomeLead.incomplete => l10n.homeLeadIncomplete,
    HomeLead.completed => l10n.homeLeadCompleted,
    HomeLead.appointment => l10n.homeLeadAppointment,
    HomeLead.inactive => l10n.homeLeadInactive,
    HomeLead.review => l10n.homeLeadReview,
  };

  static HomeLead? tryParse(String? name) {
    for (final v in values) {
      if (v.name == name) return v;
    }
    return null;
  }
}

/// Re-reads per-person data whenever someone else signs in (or out).
String? _who(Ref ref) => ref.watch(sessionProvider.select((s) => s.userId));

/// `GET /home/summary`: which lead card applies (server rule) and the
/// numbers for the week overview.
@immutable
class HomeSummary {
  const HomeSummary({
    required this.lead,
    required this.rule,
    required this.week,
    this.todayMood,
  });

  factory HomeSummary.fromJson(Map<String, dynamic> j) => HomeSummary(
    lead: HomeLead.tryParse(j['lead'] as String?) ?? HomeLead.returning,
    rule: j['rule'] as String? ?? '',
    week: WeekOverview.fromJson(j['week'] as Map<String, dynamic>),
    todayMood: _mood(j['today_mood']),
  );

  final HomeLead lead;

  /// Which server rule chose the lead (for design review and debugging).
  final String rule;
  final WeekOverview week;
  final Mood? todayMood;
}

final homeSummaryProvider = FutureProvider<HomeSummary>((ref) async {
  if (_who(ref) == null) throw ApiException(401, l10n.homeSignInToContinue);
  // The server works out the appointment and assessment signals itself.
  return HomeSummary.fromJson(await ref.watch(homeApiProvider).summary());
});

/// Design-review override from the state picker; null = follow the server.
class _LeadOverride extends Notifier<HomeLead?> {
  @override
  HomeLead? build() {
    _who(ref);
    return null;
  }

  void set(HomeLead? v) => state = v;
}

final _leadOverrideProvider = NotifierProvider<_LeadOverride, HomeLead?>(
  _LeadOverride.new,
);

/// The lead card to show: the state picker's choice, else the server's.
class HomeLeadNotifier extends Notifier<HomeLead> {
  @override
  HomeLead build() =>
      ref.watch(_leadOverrideProvider) ??
      ref.watch(homeSummaryProvider).value?.lead ??
      HomeLead.returning;

  /// Used by the design-review picker and by "Not now" on the review card.
  void set(HomeLead v) => ref.read(_leadOverrideProvider.notifier).set(v);
}

final homeLeadProvider = NotifierProvider<HomeLeadNotifier, HomeLead>(
  HomeLeadNotifier.new,
);

Mood? _mood(Object? score) =>
    score is int && score >= 1 && score <= 5 ? Mood.values[score - 1] : null;

/// A saved daily check-in. Scales are option indexes (null = not answered);
/// the note is private to the person.
@immutable
class CheckInEntry {
  const CheckInEntry({
    required this.at,
    required this.mood,
    this.energy,
    this.sleep,
    this.stress,
    this.note = '',
  });

  factory CheckInEntry.fromJson(Map<String, dynamic> j) => CheckInEntry(
    at: DateTime.parse(j['saved_at'] as String).toLocal(),
    mood: _mood(j['mood']) ?? Mood.okay,
    energy: j['energy'] as int?,
    sleep: j['sleep'] as int?,
    stress: j['stress'] as int?,
    note: j['note'] as String? ?? '',
  );

  final DateTime at;
  final Mood mood;
  final int? energy;
  final int? sleep;
  final int? stress;
  final String note;

  Map<String, dynamic> toJson() => {
    'mood': mood.score,
    'energy': energy,
    'sleep': sleep,
    'stress': stress,
    'note': note,
  };
}

/// Crisis contact returned with a check-in whose note tripped the safety
/// screen (tier 1). Shown before anything else.
@immutable
class SupportContact {
  const SupportContact(this.name, this.number, this.detail);
  final String name;
  final String number;
  final String detail;
}

/// What saving a check-in returned.
@immutable
class CheckInSaved {
  const CheckInSaved(
    this.entry, {
    this.safetyTier = 0,
    this.resources = const [],
  });
  final CheckInEntry entry;
  final int safetyTier;
  final List<SupportContact> resources;
  bool get needsSupport => safetyTier == 1;
}

/// Today's saved check-in, if any (`GET /checkins/today`). Saving again
/// replaces it.
class TodayCheckInNotifier extends AsyncNotifier<CheckInEntry?> {
  HomeApi get _api => ref.read(homeApiProvider);

  @override
  Future<CheckInEntry?> build() async {
    if (_who(ref) == null) return null;
    final j = await ref.watch(homeApiProvider).todayCheckIn();
    return j == null ? null : CheckInEntry.fromJson(j);
  }

  /// Saves the full check-in. Throws [ApiException] on failure.
  Future<CheckInSaved> save(CheckInEntry e) async {
    final j = await _api.saveCheckIn(e.toJson());
    final saved = CheckInEntry.fromJson(j);
    state = AsyncData(saved);
    ref.invalidate(homeSummaryProvider);
    final safety = j['safety'] as Map<String, dynamic>?;
    return CheckInSaved(
      saved,
      safetyTier: safety?['tier'] as int? ?? 0,
      resources: [
        for (final r in (safety?['resources'] as List? ?? const []))
          SupportContact(
            r['name'] as String,
            r['number'] as String,
            r['detail'] as String? ?? '',
          ),
      ],
    );
  }

  /// Quick mood from Home: keeps today's other answers.
  Future<void> saveMood(Mood m) async {
    final cur = state.value;
    await save(
      CheckInEntry(
        at: DateTime.now(),
        mood: m,
        energy: cur?.energy,
        sleep: cur?.sleep,
        stress: cur?.stress,
        note: cur?.note ?? '',
      ),
    );
  }
}

final todayCheckInProvider =
    AsyncNotifierProvider<TodayCheckInNotifier, CheckInEntry?>(
      TodayCheckInNotifier.new,
    );

/// Today's quick mood. Null until the person checks in.
class TodayMoodNotifier extends Notifier<Mood?> {
  @override
  Mood? build() => ref.watch(todayCheckInProvider).value?.mood;

  /// Optimistic: shows the mood at once and saves it. On failure the mood
  /// rolls back and the error is rethrown for the caller's toast.
  Future<void> set(Mood m) async {
    final before = state;
    state = m;
    try {
      await ref.read(todayCheckInProvider.notifier).saveMood(m);
    } on ApiException {
      if (ref.mounted) state = before;
      rethrow;
    }
  }
}

final todayMoodProvider = NotifierProvider<TodayMoodNotifier, Mood?>(
  TodayMoodNotifier.new,
);

/// The next session that is still ahead, from the care appointments list,
/// so a booking, cancel or reschedule in Care shows on Home straight away.
/// The practice suggested on the phone home: the next open item of today's
/// routine, as the server planned it (with its reason). Null when the
/// routine is empty, still loading, or everything is done or skipped.
final homeSuggestionProvider = Provider<Activity?>((ref) {
  for (final r in ref.watch(todayRoutineProvider)) {
    if (!r.done && !r.skipped) return r.activity;
  }
  return null;
});

final nextAppointmentProvider = Provider<Appointment?>((ref) {
  final now = ref.watch(careNowProvider);
  final upcoming =
      ref
          .watch(careAppointmentsProvider)
          .where(
            (a) =>
                a.status != AppointmentStatus.cancelled &&
                a.status != AppointmentStatus.completed &&
                a.start.add(Duration(minutes: a.minutes)).isAfter(now),
          )
          .toList()
        ..sort((a, b) => a.start.compareTo(b.start));
  return upcoming.isEmpty ? null : upcoming.first;
});

/// Weekly overview numbers shown on the hero and the week cards: the seven
/// days ending today, oldest first.
class WeekOverview {
  const WeekOverview({
    required this.checkIns,
    required this.days,
    required this.practiceMinutes,
    required this.averageSleep,
    this.moodWeek = const [null, null, null, null, null, null, null],
    this.sleepWeek = const [0, 0, 0, 0, 0, 0, 0],
    this.labels = const ['', '', '', '', '', '', ''],
  });

  factory WeekOverview.fromJson(Map<String, dynamic> j) {
    final mood = (j['mood'] as List).cast<Map<String, dynamic>>();
    final sleep = (j['sleep_hours'] as List).cast<Map<String, dynamic>>();
    return WeekOverview(
      checkIns: j['check_ins'] as int,
      days: j['days'] as int,
      practiceMinutes: j['practice_minutes'] as int,
      averageSleep: j['average_sleep'] as String? ?? '–',
      moodWeek: [for (final m in mood) (m['mood'] as num?)?.toDouble()],
      sleepWeek: [for (final s in sleep) (s['hours'] as num?)?.toDouble() ?? 0],
      labels: [
        for (final m in mood)
          DateFormat('EEE').format(DateTime.parse(m['day'] as String)),
      ],
    );
  }

  /// Shown while loading or offline.
  static const empty = WeekOverview(
    checkIns: 0,
    days: 7,
    practiceMinutes: 0,
    averageSleep: '–',
  );

  final int checkIns;
  final int days;
  final int practiceMinutes;
  final String averageSleep;
  final List<double?> moodWeek;

  /// Hours per night from the sleep answers (0 = not answered).
  final List<double> sleepWeek;
  final List<String> labels;

  bool get hasSleep => sleepWeek.any((h) => h > 0);
}

final weekOverviewProvider = Provider<WeekOverview>(
  (ref) => ref.watch(homeSummaryProvider).value?.week ?? WeekOverview.empty,
);

/// Mood over the last five weeks (weekly averages) for the "Month" view.
class MoodMonth {
  const MoodMonth(this.series, this.labels);
  final List<double?> series;
  final List<String> labels;
}

final moodMonthProvider = FutureProvider<MoodMonth>((ref) async {
  if (_who(ref) == null) return const MoodMonth([], []);
  final items = await ref.watch(homeApiProvider).checkIns(days: 35);
  final end = DateTime.now();
  final today = DateTime(end.year, end.month, end.day);
  final series = <double?>[];
  final labels = <String>[];
  for (var w = 4; w >= 0; w--) {
    final last = today.subtract(Duration(days: 7 * w));
    final first = last.subtract(const Duration(days: 6));
    final moods = [
      for (final i in items)
        if (!DateTime.parse(i['day'] as String).isBefore(first) &&
            !DateTime.parse(i['day'] as String).isAfter(last))
          (i['mood'] as num).toDouble(),
    ];
    series.add(
      moods.isEmpty ? null : moods.reduce((a, b) => a + b) / moods.length,
    );
    labels.add(localDate('d MMM').format(last));
  }
  return MoodMonth(series, labels);
});

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
    required this.kind,
    this.unread = false,
    this.route,
  });

  factory AppNotification.fromJson(Map<String, dynamic> j) => AppNotification(
    id: j['id'] as String,
    title: j['title'] as String,
    body: j['body'] as String? ?? '',
    createdAt: DateTime.parse(j['created_at'] as String).toLocal(),
    kind: j['kind'] as String? ?? 'system',
    unread: j['unread'] as bool? ?? false,
    route: j['route'] as String?,
  );

  final String id;
  final String title;
  final String body;
  final DateTime createdAt;
  final String kind; // routine | care | assess | insight | system
  final bool unread;
  final String? route;

  AppNotification read() => AppNotification(
    id: id,
    title: title,
    body: body,
    createdAt: createdAt,
    kind: kind,
    route: route,
  );

  /// "Just now", "2 h ago", "Yesterday", "Fri", "1 Dec".
  String get when {
    final now = DateTime.now();
    final d = now.difference(createdAt);
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(createdAt.year, createdAt.month, createdAt.day);
    final daysAgo = today.difference(day).inDays;
    if (d.inMinutes < 1) return l10n.homeJustNow;
    if (d.inMinutes < 60) return l10n.homeMinutesAgo(d.inMinutes);
    if (daysAgo == 0) return l10n.homeHoursAgo(d.inHours);
    if (daysAgo == 1) return l10n.homeYesterday;
    if (daysAgo < 7) return DateFormat('EEE').format(createdAt);
    return localDate('d MMM').format(createdAt);
  }
}

/// `GET /notifications`, newest first. Marking read is optimistic.
class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  HomeApi get _api => ref.read(homeApiProvider);

  @override
  Future<List<AppNotification>> build() async {
    if (_who(ref) == null) return const [];
    final items = await ref.watch(homeApiProvider).notifications();
    return [for (final j in items) AppNotification.fromJson(j)];
  }

  Future<void> markRead(String id) async {
    final before = state.value;
    if (before == null) return;
    state = AsyncData([for (final n in before) n.id == id ? n.read() : n]);
    try {
      await _api.markRead(id);
    } on ApiException {
      if (ref.mounted) state = AsyncData(before);
      rethrow;
    }
  }

  Future<void> markAllRead() async {
    final before = state.value;
    if (before == null) return;
    state = AsyncData([for (final n in before) n.read()]);
    try {
      await _api.markAllRead();
    } on ApiException {
      if (ref.mounted) state = AsyncData(before);
      rethrow;
    }
  }
}

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
      NotificationsNotifier.new,
    );

/// Unread count for the bell badge.
final unreadNotificationsProvider = Provider<int>(
  (ref) =>
      ref.watch(notificationsProvider).value?.where((n) => n.unread).length ??
      0,
);
