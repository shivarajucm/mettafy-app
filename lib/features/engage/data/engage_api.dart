import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/session/app_session.dart';
import '../../home/data/home_api.dart' show localDay;

/// Engagement extras from `/engage`. Every text the person reads comes
/// from the server, already in their language. None of it is guilt-based:
/// no streaks, nothing that can be lost.

@immutable
class WelcomeStep {
  const WelcomeStep({
    required this.key,
    required this.title,
    required this.detail,
    required this.done,
    required this.route,
  });

  factory WelcomeStep.fromJson(Map<String, dynamic> j) => WelcomeStep(
    key: j['key'] as String,
    title: j['title'] as String? ?? '',
    detail: j['detail'] as String? ?? '',
    done: j['done'] == true,
    route: j['route'] as String? ?? '/home',
  );

  final String key, title, detail, route;
  final bool done;
}

@immutable
class WelcomePath {
  const WelcomePath({
    required this.day,
    required this.ofDays,
    required this.done,
    required this.total,
    required this.title,
    required this.note,
    required this.steps,
  });

  factory WelcomePath.fromJson(Map<String, dynamic> j) => WelcomePath(
    day: (j['day'] as num).toInt(),
    ofDays: (j['of_days'] as num).toInt(),
    done: (j['done'] as num).toInt(),
    total: (j['total'] as num).toInt(),
    title: j['title'] as String? ?? '',
    note: j['note'] as String? ?? '',
    steps: [
      for (final s in (j['steps'] as List? ?? const []))
        WelcomeStep.fromJson(s as Map<String, dynamic>),
    ],
  );

  final int day, ofDays, done, total;
  final String title, note;
  final List<WelcomeStep> steps;
}

@immutable
class MilestoneNote {
  const MilestoneNote({
    required this.key,
    required this.title,
    required this.body,
  });

  factory MilestoneNote.fromJson(Map<String, dynamic> j) => MilestoneNote(
    key: j['key'] as String,
    title: j['title'] as String? ?? '',
    body: j['body'] as String? ?? '',
  );

  final String key, title, body;
}

@immutable
class WeeklyRecap {
  const WeeklyRecap({
    required this.start,
    required this.end,
    required this.title,
    required this.lines,
    required this.note,
  });

  factory WeeklyRecap.fromJson(Map<String, dynamic> j) => WeeklyRecap(
    start: DateTime.parse(j['week_start'] as String),
    end: DateTime.parse(j['week_end'] as String),
    title: j['title'] as String? ?? '',
    lines: [for (final l in (j['lines'] as List? ?? const [])) l as String],
    note: j['note'] as String? ?? '',
  );

  final DateTime start, end;
  final String title, note;
  final List<String> lines;
}

@immutable
class CompanionFollowUp {
  const CompanionFollowUp({required this.topic, required this.text});

  factory CompanionFollowUp.fromJson(Map<String, dynamic> j) =>
      CompanionFollowUp(
        topic: j['topic'] as String? ?? '',
        text: j['text'] as String? ?? '',
      );

  final String topic, text;
}

@immutable
class ProgrammeToday {
  const ProgrammeToday({
    required this.programme,
    required this.programmeTitle,
    required this.day,
    required this.ofDays,
    required this.title,
    required this.intro,
    required this.label,
  });

  factory ProgrammeToday.fromJson(Map<String, dynamic> j) => ProgrammeToday(
    programme: j['programme'] as String,
    programmeTitle: j['programme_title'] as String? ?? '',
    day: (j['day'] as num).toInt(),
    ofDays: (j['of_days'] as num).toInt(),
    title: j['title'] as String? ?? '',
    intro: j['intro'] as String? ?? '',
    label: j['label'] as String? ?? '',
  );

  final String programme, programmeTitle, title, intro, label;
  final int day, ofDays;
}

/// Every counted practice and check-in is a star. Total effort only: it
/// never goes down. [next] is where the next constellation forms.
@immutable
class CareSky {
  const CareSky({required this.moments, required this.next});

  factory CareSky.fromJson(Map<String, dynamic> j) => CareSky(
    moments: (j['moments'] as num?)?.toInt() ?? 0,
    next: (j['next'] as num?)?.toInt() ?? 10,
  );

  final int moments, next;
}

/// How close the first personal pattern is (needs the `trends` consent).
@immutable
class PatternProgress {
  const PatternProgress({
    required this.days,
    required this.needed,
    required this.ready,
  });

  factory PatternProgress.fromJson(Map<String, dynamic> j) => PatternProgress(
    days: (j['days'] as num?)?.toInt() ?? 0,
    needed: (j['needed'] as num?)?.toInt() ?? 14,
    ready: j['ready'] == true,
  );

  final int days, needed;
  final bool ready;
  int get remaining => (needed - days).clamp(0, needed);
}

/// A line the person wrote last night for this morning, and whether one is
/// already saved for tomorrow.
@immutable
class TomorrowNote {
  const TomorrowNote({
    this.text,
    this.writtenAt,
    this.savedForTomorrow = false,
  });

  factory TomorrowNote.fromJson(Map<String, dynamic> j) {
    final r = j['read'] as Map<String, dynamic>?;
    return TomorrowNote(
      text: r?['text'] as String?,
      writtenAt: DateTime.tryParse(
        r?['written_at'] as String? ?? '',
      )?.toLocal(),
      savedForTomorrow: j['saved_for_tomorrow'] == true,
    );
  }

  final String? text;
  final DateTime? writtenAt;
  final bool savedForTomorrow;
  bool get hasRead => (text ?? '').trim().isNotEmpty;
}

/// What saving a note returned: the safety screen runs on it, as on
/// check-in notes.
@immutable
class NoteSaved {
  const NoteSaved({this.safetyTier = 0, this.resources = const []});
  final int safetyTier;
  final List<({String name, String number, String detail})> resources;
  bool get needsSupport => safetyTier == 1;
}

@immutable
class EngageHome {
  const EngageHome({
    this.welcome,
    this.milestone,
    this.recap,
    this.companion,
    this.programme,
    this.tomorrow,
    this.sky,
    this.pattern,
    this.note,
    this.company,
  });

  factory EngageHome.fromJson(Map<String, dynamic> j) {
    T? opt<T>(String k, T Function(Map<String, dynamic>) f) =>
        j[k] is Map<String, dynamic> ? f(j[k] as Map<String, dynamic>) : null;
    return EngageHome(
      welcome: opt('welcome', WelcomePath.fromJson),
      milestone: opt('milestone', MilestoneNote.fromJson),
      recap: opt('recap', WeeklyRecap.fromJson),
      companion: opt('companion', CompanionFollowUp.fromJson),
      programme: opt('programme', ProgrammeToday.fromJson),
      tomorrow: opt('tomorrow', ProgrammeToday.fromJson),
      sky: opt('sky', CareSky.fromJson),
      pattern: opt('pattern', PatternProgress.fromJson),
      note: opt('note', TomorrowNote.fromJson),
      company: (j['company'] as Map?)?['count'] as int?,
    );
  }

  static const empty = EngageHome();

  final WelcomePath? welcome;
  final MilestoneNote? milestone;
  final WeeklyRecap? recap;
  final CompanionFollowUp? companion;
  final ProgrammeToday? programme;

  /// After today's programme day is done: the next day, waiting.
  final ProgrammeToday? tomorrow;
  final CareSky? sky;
  final PatternProgress? pattern;
  final TomorrowNote? note;

  /// People who practised in the last hour; null when the number is small.
  final int? company;
}

@immutable
class Reflection {
  const Reflection({
    required this.title,
    required this.lines,
    this.suggestionSlug,
    this.suggestionTitle = '',
    this.suggestionReason = '',
  });

  factory Reflection.fromJson(Map<String, dynamic> j) {
    final s = j['suggestion'] as Map<String, dynamic>?;
    return Reflection(
      title: j['title'] as String? ?? '',
      lines: [for (final l in (j['lines'] as List? ?? const [])) l as String],
      suggestionSlug: s?['slug'] as String?,
      suggestionTitle: s?['title'] as String? ?? '',
      suggestionReason: s?['reason'] as String? ?? '',
    );
  }

  final String title;
  final List<String> lines;
  final String? suggestionSlug;
  final String suggestionTitle, suggestionReason;
}

enum ProgrammeWhy { check, goal }

@immutable
class ProgrammeDay {
  const ProgrammeDay({
    required this.day,
    required this.title,
    required this.intro,
    required this.activity,
    required this.reflect,
    required this.done,
    required this.open,
    this.proLocked = false,
  });

  factory ProgrammeDay.fromJson(Map<String, dynamic> j) => ProgrammeDay(
    day: (j['day'] as num).toInt(),
    title: j['title'] as String? ?? '',
    intro: j['intro'] as String? ?? '',
    activity: j['activity'] as String? ?? '',
    reflect: j['reflect'] as String? ?? '',
    done: j['done'] == true,
    open: j['open'] == true,
    proLocked: j['locked'] == true,
  );

  final int day;
  final String title, intro, activity, reflect;
  final bool done, open;

  /// Past the free preview on the free plan: title only, opens with Pro.
  final bool proLocked;
}

@immutable
class Programme {
  const Programme({
    required this.id,
    required this.title,
    required this.summary,
    required this.days,
    required this.minutesADay,
    required this.draft,
    this.why,
    this.status,
    this.doneCount = 0,
    this.nextDay,
    this.dayList = const [],
    this.locked = false,
    this.waitingForPro = false,
  });

  factory Programme.fromJson(Map<String, dynamic> j) {
    final e = j['enrolment'] as Map<String, dynamic>?;
    return Programme(
      id: j['id'] as String,
      title: j['title'] as String? ?? '',
      summary: j['summary'] as String? ?? '',
      days: (j['days'] as num).toInt(),
      minutesADay: j['minutes_a_day'] as String? ?? '',
      draft: j['review_status'] != 'approved',
      why: switch (j['recommended_because']) {
        'check' => ProgrammeWhy.check,
        'goal' => ProgrammeWhy.goal,
        _ => null,
      },
      status: e?['status'] as String?,
      doneCount: (e?['done'] as num?)?.toInt() ?? 0,
      nextDay: (e?['next_day'] as num?)?.toInt(),
      locked: j['locked'] == true,
      waitingForPro: e?['waiting_for_pro'] == true,
      dayList: [
        for (final d in (j['day_list'] as List? ?? const []))
          ProgrammeDay.fromJson(d as Map<String, dynamic>),
      ],
    );
  }

  final String id, title, summary, minutesADay;
  final int days, doneCount;
  final int? nextDay;

  /// Content still waiting for clinical review (shown in development only).
  final bool draft;
  final ProgrammeWhy? why;

  /// active | finished | null (not started).
  final String? status;
  final List<ProgrammeDay> dayList;

  /// Free plan: day 1 is open as a preview, the rest needs Pro.
  final bool locked;

  /// Started, the free day is done and the next day needs Pro.
  final bool waitingForPro;

  bool get active => status == 'active';
  bool get finished => status == 'finished';
}

class EngageApi {
  EngageApi(this._api);

  final ApiClient _api;

  Future<EngageHome> home() async => EngageHome.fromJson(
    await _api.get(
          '/engage/home',
          query: {
            'day': localDay(),
            'utc_offset': DateTime.now().timeZoneOffset.inMinutes,
          },
        )
        as Map<String, dynamic>,
  );

  /// Saves tonight's note for tomorrow morning (safety-screened).
  Future<NoteSaved> saveNote(String text) async {
    final j =
        await _api.post('/engage/note', {'text': text, 'day': localDay()})
            as Map<String, dynamic>;
    final safety = j['safety'] as Map<String, dynamic>?;
    return NoteSaved(
      safetyTier: safety?['tier'] as int? ?? 0,
      resources: [
        for (final r in (safety?['resources'] as List? ?? const []))
          (
            name: r['name'] as String,
            number: r['number'] as String,
            detail: r['detail'] as String? ?? '',
          ),
      ],
    );
  }

  Future<void> deleteNote() => _api.delete('/engage/note');

  Future<void> milestoneSeen(String key) =>
      _api.post('/engage/milestones/seen', {'key': key});

  Future<Reflection> reflection() async => Reflection.fromJson(
    await _api.get('/engage/reflection', query: {'day': localDay()})
        as Map<String, dynamic>,
  );

  Future<List<Programme>> programmes() async {
    final j =
        await _api.get('/engage/programmes', query: {'day': localDay()})
            as Map<String, dynamic>;
    return [
      for (final p in (j['items'] as List))
        Programme.fromJson(p as Map<String, dynamic>),
    ];
  }

  Future<Programme> programme(String id) async => Programme.fromJson(
    await _api.get('/engage/programmes/$id') as Map<String, dynamic>,
  );

  Future<Programme> start(String id) async => Programme.fromJson(
    await _api.post('/engage/programmes/$id/start') as Map<String, dynamic>,
  );

  Future<Programme> dayDone(String id, int day) async => Programme.fromJson(
    await _api.post('/engage/programmes/$id/days', {
          'day': day,
          'on': localDay(),
        })
        as Map<String, dynamic>,
  );

  Future<Programme> leave(String id) async => Programme.fromJson(
    await _api.post('/engage/programmes/$id/leave') as Map<String, dynamic>,
  );
}

final engageApiProvider = Provider<EngageApi>(
  (ref) => EngageApi(ref.watch(apiClientProvider)),
);

/// Home extras. Never blocks Home: on any error it is simply empty.
final engageHomeProvider = FutureProvider<EngageHome>((ref) async {
  if (ref.watch(sessionProvider.select((s) => s.userId)) == null) {
    return EngageHome.empty;
  }
  try {
    return await ref.watch(engageApiProvider).home();
  } on ApiException {
    return EngageHome.empty;
  }
});

final programmesProvider = FutureProvider<List<Programme>>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.watch(engageApiProvider).programmes();
});

final programmeProvider = FutureProvider.family<Programme, String>((
  ref,
  id,
) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.watch(engageApiProvider).programme(id);
});
