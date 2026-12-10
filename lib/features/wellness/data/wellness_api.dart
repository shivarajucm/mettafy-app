import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/design_system/design_system.dart';
import '../../../shared/models/models.dart';

/// `/wellness` repository: maps the API's JSON to the shared [Activity] and
/// [RoutineItem] models. Screens read providers, never this class.
class WellnessApi {
  WellnessApi(this._api);
  final ApiClient _api;

  /// The person's local day, so "today" matches their clock.
  static String get today => DateFormat('yyyy-MM-dd').format(DateTime.now());

  // ── catalogue ────────────────────────────────────────────────────────────
  Future<List<Activity>> activities({
    String? q,
    ActivityCategory? category,
    int? minMinutes,
    int? maxMinutes,
    ActivityFormat? format,
    bool chair = false,
    bool eyesOpen = false,
  }) async {
    final j =
        await _api.get(
              '/wellness/activities',
              query: {
                if (q != null && q.trim().isNotEmpty) 'q': q.trim(),
                'category': category?.name,
                'min_minutes': minMinutes,
                'max_minutes': maxMinutes,
                'format': format?.name,
                if (chair) 'chair': true,
                if (eyesOpen) 'eyes_open': true,
              },
            )
            as Map<String, dynamic>;
    return _list(j['items']);
  }

  Future<ActivityDetail> activity(String slug) async {
    final j =
        await _api.get('/wellness/activities/${Uri.encodeComponent(slug)}')
            as Map<String, dynamic>;
    return ActivityDetail(
      activity: parseActivity(j),
      alternatives: _list(j['alternatives_detail']),
      saved: j['saved'] as bool? ?? false,
      suppressed: j['suppressed'] as bool? ?? false,
      transcript: j['transcript'] as String? ?? '',
    );
  }

  Future<FeedbackResult> feedback(
    String slug,
    String rating, {
    String? sessionId,
  }) async {
    final j =
        await _api.post('/wellness/activities/$slug/feedback', {
              'rating': rating,
              'session_id': ?sessionId,
            })
            as Map<String, dynamic>;
    final alt = j['alternative'];
    return FeedbackResult(
      message: j['message'] as String? ?? '',
      suppressed: j['suppressed'] as bool? ?? false,
      alternative: alt is Map<String, dynamic> ? parseActivity(alt) : null,
      resources: [
        for (final r
            in ((j['support'] as Map?)?['resources'] as List?) ?? const [])
          (
            name: (r as Map)['name'] as String,
            number: r['number'] as String,
            detail: r['detail'] as String? ?? '',
          ),
      ],
    );
  }

  // ── saved ────────────────────────────────────────────────────────────────
  Future<List<Activity>> saved() async =>
      _list((await _api.get('/wellness/saved') as Map)['items']);
  Future<void> save(String slug) => _api.put('/wellness/saved/$slug');
  Future<void> unsave(String slug) => _api.delete('/wellness/saved/$slug');

  // ── routine ──────────────────────────────────────────────────────────────
  Future<RoutineDay> routineToday() async => RoutineDay.fromJson(
    await _api.get('/wellness/routine/today', query: {'day': today})
        as Map<String, dynamic>,
  );

  Future<RoutineDay> itemAction(String id, String action) async =>
      RoutineDay.fromJson(
        await _api.patch('/wellness/routine/items/$id', {'action': action})
            as Map<String, dynamic>,
      );

  Future<RoutineDay> swap(String id, {String? slug}) async =>
      RoutineDay.fromJson(
        await _api.post('/wellness/routine/items/$id/swap', {
              'activity_slug': slug,
            })
            as Map<String, dynamic>,
      );

  Future<RoutineDay> setSlot(RoutineSlot slot, String? slug) async =>
      RoutineDay.fromJson(
        await _api.put('/wellness/routine/slots/${slotName(slot)}', {
              'activity_slug': slug,
              'day': today,
            })
            as Map<String, dynamic>,
      );

  Future<RoutineDay> minimumDay(bool on) async => RoutineDay.fromJson(
    await _api.put('/wellness/routine/minimum', {'on': on, 'day': today})
        as Map<String, dynamic>,
  );

  Future<List<Activity>> slotChoices(RoutineSlot slot) async => _list(
    (await _api.get('/wellness/routine/slots/${slotName(slot)}/choices')
        as Map)['items'],
  );

  // ── sessions ─────────────────────────────────────────────────────────────
  Future<String> startSession(String slug) async =>
      (await _api.post('/wellness/sessions', {
                'activity_slug': slug,
                'day': today,
              })
              as Map)['id']
          as String;

  Future<void> completeSession(
    String id, {
    required int seconds,
    required bool completed,
    bool? countIt,
  }) => _api.post('/wellness/sessions/$id/complete', {
    'seconds': seconds,
    'completed': completed,
    'count_it': ?countIt,
  });

  /// How the person felt before and after a practice (1–5, either may be
  /// null). Lets Mettafy learn which practices help this person.
  Future<void> sessionMood(String id, {int? before, int? after}) => _api.put(
    '/wellness/sessions/$id/mood',
    {'before': before, 'after': after},
  );

  /// Minutes practised per day, oldest first, ending today.
  Future<List<({DateTime day, int minutes})>> practice({int days = 7}) async {
    final j =
        await _api.get(
              '/wellness/practice',
              query: {'days': days, 'end': today},
            )
            as Map<String, dynamic>;
    return [
      for (final d in j['days'] as List)
        (
          day: DateTime.parse((d as Map)['day'] as String),
          minutes: d['minutes'] as int,
        ),
    ];
  }

  // ── wind-down and sleep ──────────────────────────────────────────────────
  Future<WindDownState> windDown() async => WindDownState.fromJson(
    await _api.get('/wellness/wind-down', query: {'day': today})
        as Map<String, dynamic>,
  );

  Future<WindDownState> setWindDown({String? start, String? lightsOut}) async =>
      WindDownState.fromJson(
        await _api.put('/wellness/wind-down', {
              'start': ?start,
              'lights_out': ?lightsOut,
            })
            as Map<String, dynamic>,
      );

  Future<WindDownState> setChecks(List<bool> checks) async =>
      WindDownState.fromJson(
        await _api.put('/wellness/wind-down/checks', {
              'checks': checks,
              'day': today,
            })
            as Map<String, dynamic>,
      );

  Future<List<SleepNight>> sleep({int days = 14}) async => [
    for (final r
        in (await _api.get('/wellness/sleep', query: {'days': days})
                as Map)['items']
            as List)
      SleepNight.fromJson(r as Map<String, dynamic>),
  ];

  Future<void> rateSleep(DateTime night, String rating) => _api.put(
    '/wellness/sleep/${DateFormat('yyyy-MM-dd').format(night)}',
    {'rating': rating},
  );

  /// Wide images for the practice screens, by name; null = keep gradient.
  Future<Map<String, String?>> banners() async {
    final j = await _api.get('/wellness/banners') as Map;
    return {
      for (final e in j.entries)
        e.key as String: switch (e.value) {
          final String v when v.isNotEmpty => mediaUrl(v),
          _ => null,
        },
    };
  }

  List<Activity> _list(Object? items) => [
    for (final a in (items as List?) ?? const [])
      parseActivity(a as Map<String, dynamic>),
  ];
}

final wellnessApiProvider = Provider<WellnessApi>(
  (ref) => WellnessApi(ref.watch(apiClientProvider)),
);

/// Banner image URLs (hero-explore, hero-breathing, hero-sleep). Any failure
/// just means gradients: never an error state for decoration.
final wellnessBannersProvider = FutureProvider<Map<String, String?>>((
  ref,
) async {
  try {
    return await ref.watch(wellnessApiProvider).banners();
  } catch (_) {
    return const {};
  }
});

String? bannerImage(WidgetRef ref, String name) =>
    ref.watch(wellnessBannersProvider).value?[name];

// ── JSON → models ─────────────────────────────────────────────────────────

String slotName(RoutineSlot s) =>
    s == RoutineSlot.beforeSleep ? 'before_sleep' : s.name;

RoutineSlot slotFrom(String s) => s == 'before_sleep'
    ? RoutineSlot.beforeSleep
    : RoutineSlot.values.byName(s);

const _icons = <String, IconData>{
  'self_improvement': Symbols.self_improvement,
  'accessibility_new': Symbols.accessibility_new,
  'air': Symbols.air,
  'visibility': Symbols.visibility,
  'bedtime': Symbols.bedtime,
  'favorite': Symbols.favorite,
  'directions_walk': Symbols.directions_walk,
  'edit_note': Symbols.edit_note,
  'menu_book': Symbols.menu_book,
  'sports_gymnastics': Symbols.sports_gymnastics,
  'chair': Symbols.chair,
  'timer': Symbols.timer,
  'headphones': Symbols.headphones,
  'pause_circle': Symbols.pause_circle,
};

T _enum<T extends Enum>(List<T> values, Object? name, T fallback) {
  for (final v in values) {
    if (v.name == name) return v;
  }
  return fallback;
}

/// Parses an activity and remembers the player/detail extras (stages,
/// breathing pace, what you need, tags) that the shared model doesn't carry.
Activity parseActivity(Map<String, dynamic> j, {String? reason}) {
  final slug = j['slug'] as String;
  final breath = j['breath'] as Map?;
  ActivityExtras.remember(
    slug,
    ActivityExtras(
      stages: [
        for (final s in (j['stages'] as List?) ?? const [])
          (title: (s as Map)['title'] as String, line: s['line'] as String),
      ],
      needs: j['needs'] as String?,
      tags: {for (final t in (j['tags'] as List?) ?? const []) t as String},
      inhale: breath?['inhale'] as int?,
      exhale: breath?['exhale'] as int?,
      suppressed: j['suppressed'] as bool?,
    ),
  );
  return Activity(
    id: slug,
    title: j['title'] as String,
    category: _enum(
      ActivityCategory.values,
      j['category'],
      ActivityCategory.meditation,
    ),
    minutes: j['minutes'] as int,
    art: _enum(MfArt.values, j['art'], MfArt.brand),
    icon: _icons[j['icon']] ?? Symbols.self_improvement,
    formats: [
      for (final f in (j['formats'] as List?) ?? const [])
        _enum(ActivityFormat.values, f, ActivityFormat.audio),
    ],
    level: j['level'] as String? ?? 'Beginner',
    reason: reason ?? j['reason'] as String?,
    description: j['description'] as String? ?? '',
    steps: [for (final s in (j['steps'] as List?) ?? const []) s as String],
    alternatives: [
      for (final s in (j['alternatives'] as List?) ?? const []) s as String,
    ],
    stopIf:
        j['stop_if'] as String? ??
        'Stop if you feel pain, dizziness, breathlessness or more distressed.',
    instructor: j['instructor'] as String? ?? 'Mettafy practice team',
    reviewedBy: j['reviewed_by'] as String? ?? '',
    pro: j['pro'] == true,
    locked: j['locked'] == true,
    chairFriendly: j['chair_friendly'] as bool? ?? false,
    eyesOpen: j['eyes_open'] as bool? ?? false,
    cover: switch (j['cover']) {
      final String c when c.isNotEmpty => mediaUrl(c),
      _ => null,
    },
  );
}

/// What the player and detail need beyond the shared [Activity] model.
/// Filled whenever an activity is parsed, keyed by slug.
class ActivityExtras {
  const ActivityExtras({
    this.stages = const [],
    this.needs,
    this.tags = const {},
    this.inhale,
    this.exhale,
    this.suppressed,
  });

  final List<({String title, String line})> stages;
  final String? needs;
  final Set<String> tags;
  final int? inhale;
  final int? exhale;
  final bool? suppressed;

  static final _bySlug = <String, ActivityExtras>{};

  static ActivityExtras? of(String slug) => _bySlug[slug];

  /// Keeps richer data (stages from the detail) when a later list response
  /// for the same slug carries less.
  static void remember(String slug, ActivityExtras x) {
    final old = _bySlug[slug];
    _bySlug[slug] = old == null
        ? x
        : ActivityExtras(
            stages: x.stages.isNotEmpty ? x.stages : old.stages,
            needs: x.needs ?? old.needs,
            tags: x.tags.isNotEmpty ? x.tags : old.tags,
            inhale: x.inhale ?? old.inhale,
            exhale: x.exhale ?? old.exhale,
            suppressed: x.suppressed ?? old.suppressed,
          );
  }
}

class ActivityDetail {
  const ActivityDetail({
    required this.activity,
    required this.alternatives,
    required this.saved,
    required this.suppressed,
    this.transcript = '',
  });
  final Activity activity;
  final List<Activity> alternatives;
  final bool saved;
  final bool suppressed;
  final String transcript;
}

class FeedbackResult {
  const FeedbackResult({
    required this.message,
    required this.suppressed,
    this.alternative,
    this.resources = const [],
  });
  final String message;
  final bool suppressed;
  final Activity? alternative;
  final List<({String name, String number, String detail})> resources;
}

/// One day's plan as the server returns it. [items] are the visible items
/// (only the kept one on a minimum-effort day).
class RoutineDay {
  const RoutineDay({
    required this.items,
    required this.ids,
    required this.minimumDay,
    required this.hidden,
  });

  factory RoutineDay.fromJson(Map<String, dynamic> j) {
    final items = <RoutineItem>[];
    final ids = <RoutineSlot, String>{};
    for (final raw in j['items'] as List) {
      final i = raw as Map<String, dynamic>;
      final slot = slotFrom(i['slot'] as String);
      ids[slot] = i['id'] as String;
      items.add(
        RoutineItem(
          activity: parseActivity(
            i['activity'] as Map<String, dynamic>,
            reason: i['reason'] as String?,
          ),
          slot: slot,
          done: i['done'] as bool? ?? false,
          skipped: i['skipped'] as bool? ?? false,
        ),
      );
    }
    return RoutineDay(
      items: items,
      ids: ids,
      minimumDay: j['minimum_day'] as bool? ?? false,
      hidden: j['hidden'] as int? ?? 0,
    );
  }

  final List<RoutineItem> items;
  final Map<RoutineSlot, String> ids;
  final bool minimumDay;
  final int hidden;
}

String _clock(String hhmm, {bool suffix = true}) {
  final p = hhmm.split(':');
  final h = int.parse(p[0]);
  final m = p[1];
  final h12 = h % 12 == 0 ? 12 : h % 12;
  return suffix ? '$h12:$m ${h < 12 ? 'am' : 'pm'}' : '$h12:$m';
}

/// Tonight's wind-down plan and today's checklist ticks.
class WindDownState {
  const WindDownState({
    required this.startHm,
    required this.lightsOutHm,
    required this.minutes,
    required this.steps,
    required this.checks,
    this.enabled = true,
  });

  factory WindDownState.fromJson(Map<String, dynamic> j) => WindDownState(
    startHm: j['start'] as String,
    lightsOutHm: j['lights_out'] as String,
    minutes: j['minutes'] as int,
    steps: [for (final s in j['steps'] as List) s as String],
    checks: [for (final c in j['checks'] as List) c as bool],
    enabled: j['enabled'] as bool? ?? true,
  );

  /// 24-hour "22:15" as stored.
  final String startHm;
  final String lightsOutHm;
  final int minutes;
  final List<String> steps;
  final List<bool> checks;
  final bool enabled;

  /// "10:15 pm" and "10:45", as the design shows them.
  String get start => _clock(startHm);
  String get lightsOut => _clock(lightsOutHm, suffix: false);

  WindDownState copyWith({
    String? startHm,
    String? lightsOutHm,
    List<bool>? checks,
  }) => WindDownState(
    startHm: startHm ?? this.startHm,
    lightsOutHm: lightsOutHm ?? this.lightsOutHm,
    minutes: minutes,
    steps: steps,
    checks: checks ?? this.checks,
    enabled: enabled,
  );
}

class SleepNight {
  const SleepNight({required this.night, required this.rating, this.hours});

  factory SleepNight.fromJson(Map<String, dynamic> j) => SleepNight(
    night: DateTime.parse(j['night'] as String),
    rating: j['rating'] as String,
    hours: (j['hours'] as num?)?.toDouble(),
  );

  /// The evening the night started.
  final DateTime night;

  /// restless | okay | rested
  final String rating;
  final double? hours;
}
