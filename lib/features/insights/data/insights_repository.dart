import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import '../../care/data/care_api.dart' show proExtras;
import '../../care/data/care_repository.dart' show careAppointmentsProvider;
import '../../wellness/data/wellness_api.dart' show parseActivity;
import 'insights_api.dart';

// ── Ranges ─────────────────────────────────────────────────────────────────

enum InsightsRange {
  week(7),
  month(28),
  quarter(91);

  const InsightsRange(this.days);
  final int days;

  String get label => switch (this) {
    week => l10n.insRangeWeek,
    month => l10n.insRangeMonth,
    quarter => l10n.insRangeQuarter,
  };

  /// Used inside sentences ("Mood over this week").
  String get phrase => switch (this) {
    week => l10n.insRangeWeekPhrase,
    month => l10n.insRangeMonthPhrase,
    quarter => l10n.insRangeQuarterPhrase,
  };

  /// "30 November to 6 December", ending today.
  String get period {
    final end = DateTime.now();
    final start = end.subtract(Duration(days: days - 1));
    final f = localDate('d MMMM');
    return l10n.insPeriod(f.format(start), f.format(end));
  }
}

class InsightsRangeNotifier extends Notifier<InsightsRange> {
  @override
  InsightsRange build() => InsightsRange.week;
  void set(InsightsRange r) => state = r;
}

/// Range on the overview. The detail page keeps its own (it opens on Month,
/// as on MOB / Insights / Detailed Trend).
final insightsRangeProvider =
    NotifierProvider<InsightsRangeNotifier, InsightsRange>(
      InsightsRangeNotifier.new,
    );

class DetailRangeNotifier extends Notifier<InsightsRange> {
  @override
  InsightsRange build() => InsightsRange.month;
  void set(InsightsRange r) => state = r;
}

final detailRangeProvider =
    NotifierProvider<DetailRangeNotifier, InsightsRange>(
      DetailRangeNotifier.new,
    );

/// Re-reads per-person data whenever someone else signs in (or out).
String? _who(Ref ref) => ref.watch(sessionProvider.select((s) => s.userId));

// ── Metrics ────────────────────────────────────────────────────────────────

enum ChartKind { line, bars }

enum InsightMetric {
  mood('mood', Symbols.mood, ChartKind.line, 1, 5),
  sleep('sleep', Symbols.bedtime, ChartKind.line, 4, 9),
  stress('stress', Symbols.airwave, ChartKind.line, 1, 5),
  energy('energy', Symbols.bolt, ChartKind.line, 1, 5),
  practice('practice', Symbols.self_improvement, ChartKind.bars, 0, 0),
  checkins('checkins', Symbols.event_available, ChartKind.bars, 0, 0);

  const InsightMetric(this.id, this.icon, this.kind, this.min, this.max);
  final String id;

  String get label => switch (this) {
    mood => l10n.insMetricMood,
    sleep => l10n.insMetricSleep,
    stress => l10n.insMetricStress,
    energy => l10n.insMetricEnergy,
    practice => l10n.insMetricPractice,
    checkins => l10n.insMetricCheckins,
  };

  /// Chart legend: the metric and its unit.
  String get legend => switch (this) {
    mood => l10n.insLegendMood,
    sleep => l10n.insLegendSleep,
    stress => l10n.insLegendStress,
    energy => l10n.insLegendEnergy,
    practice => l10n.insLegendPractice,
    checkins => l10n.insLegendCheckins,
  };
  final IconData icon;
  final ChartKind kind;
  final double min;
  final double max;

  static InsightMetric fromId(String id) =>
      values.firstWhere((m) => m.id == id, orElse: () => InsightMetric.mood);

  static InsightMetric? tryId(String? id) {
    for (final m in values) {
      if (m.id == id) return m;
    }
    return null;
  }

  /// Formats one value in this metric's unit.
  String format(double v, InsightsRange r) => switch (this) {
    mood || stress || energy => v.toStringAsFixed(1),
    sleep => hoursText(v),
    practice => l10n.insMinutes(v.round()),
    checkins =>
      r == InsightsRange.week
          ? (v > 0 ? l10n.insCheckedIn : l10n.insNoCheckIn)
          : l10n.insDaysOfTotal(v.round(), 7),
  };

  static String hoursText(double h) {
    var hh = h.floor();
    var mm = ((h - hh) * 60).round();
    if (mm == 60) {
      hh += 1;
      mm = 0;
    }
    return l10n.insHoursMinutes(hh, mm.toString().padLeft(2, '0'));
  }

  /// Points the server sends for this metric over [r].
  int points(InsightsRange r) => switch (r) {
    InsightsRange.week => 7,
    InsightsRange.month => kind == ChartKind.bars ? 4 : 28,
    InsightsRange.quarter => 13,
  };
}

/// A day the person added a note, drawn on the chart as a marker. Only the
/// fact of a note is shown here, never its text.
@immutable
class TrendEvent {
  const TrendEvent(this.index, this.tip, this.note);
  final int index;
  final String tip;
  final String note;
}

List<String> _strings(Object? v) => [
  for (final e in (v as List?) ?? const []) '$e',
];

double? _num(Object? v) => v is num ? v.toDouble() : null;

/// One metric over one range, compared with the person's own baseline.
@immutable
class MetricTrend {
  const MetricTrend({
    required this.metric,
    required this.range,
    required this.values,
    required this.pointLabels,
    required this.axisLabels,
    required this.baseline,
    required this.headline,
    required this.headlineCaption,
    required this.reading,
    required this.entries,
    this.events = const [],
    this.highlight,
    this.baselineReady = true,
    this.baselineProgress = '',
    this.baselineLow,
    this.baselineHigh,
    this.comparison,
  });

  factory MetricTrend.fromJson(
    InsightMetric metric,
    InsightsRange range,
    Map<String, dynamic> j,
  ) {
    final b = j['baseline'] as Map<String, dynamic>? ?? const {};
    return MetricTrend(
      metric: metric,
      range: range,
      values: [for (final v in (j['values'] as List?) ?? const []) _num(v)],
      pointLabels: _strings(j['point_labels']),
      axisLabels: _strings(j['axis_labels']),
      baseline: _num(b['median']) ?? 0,
      baselineLow: _num(b['low']),
      baselineHigh: _num(b['high']),
      baselineReady: b['ready'] == true,
      baselineProgress: b['progress'] as String? ?? '',
      headline: j['headline'] as String? ?? '–',
      headlineCaption: j['headline_caption'] as String? ?? '',
      reading: j['reading'] as String? ?? '',
      comparison: j['comparison'] as String?,
      entries: (j['entries'] as num?)?.toInt() ?? 0,
      highlight: (j['highlight'] as num?)?.toInt(),
      events: [
        for (final m in (j['markers'] as List?) ?? const [])
          TrendEvent(
            ((m as Map)['index'] as num).toInt(),
            m['label'] as String? ?? '',
            m['text'] == null ? l10n.insYouAddedNote : '${m['text']}.',
          ),
      ],
    );
  }

  /// Blank chart while the numbers load (never estimated values).
  factory MetricTrend.placeholder(InsightMetric metric, InsightsRange range) {
    final n = metric.points(range);
    return MetricTrend(
      metric: metric,
      range: range,
      values: List<double?>.filled(n, metric.kind == ChartKind.bars ? 0 : null),
      pointLabels: List.filled(n, ''),
      axisLabels: const [],
      baseline: 0,
      headline: '–',
      headlineCaption: '',
      reading: '',
      entries: 0,
      baselineReady: false,
      baselineProgress: l10n.insDaysOfTotal(0, 14),
    );
  }

  final InsightMetric metric;
  final InsightsRange range;
  final List<double?> values;

  /// A label for every point (table view, screen readers).
  final List<String> pointLabels;

  /// A few labels spread under the chart.
  final List<String> axisLabels;

  /// The person's usual value: the middle of their own entries over the four
  /// weeks before this week (per week for practice and check-ins).
  final double baseline;
  final double? baselineLow;
  final double? baselineHigh;
  final String headline;
  final String headlineCaption;

  /// One-sentence reading shown under the chart.
  final String reading;

  /// How many of the person's own entries the chart uses.
  final int entries;
  final List<TrendEvent> events;

  /// Point drawn as a dot (the tip refers to it).
  final int? highlight;

  /// False while there is too little history to set a usual range.
  final bool baselineReady;
  final String baselineProgress;

  /// The server's neutral comparison with the usual range.
  final String? comparison;

  List<double> get present => values.whereType<double>().toList();

  double get average {
    final p = present;
    return p.isEmpty ? 0 : p.reduce((a, b) => a + b) / p.length;
  }

  /// Middle and half-width of the usual-range band on line charts.
  double get bandCenter => baselineLow != null && baselineHigh != null
      ? (baselineLow! + baselineHigh!) / 2
      : baseline;
  double? get bandSpread => baselineLow != null && baselineHigh != null
      ? ((baselineHigh! - baselineLow!) / 2).clamp(.12, 10).toDouble()
      : null;

  /// Neutral comparison with the person's usual, never a judgement.
  String get baselineSentence {
    if (!baselineReady) return l10n.insUsualForming;
    if (comparison != null) return comparison!;
    final unit = metric.format(baseline, range);
    final diff = average - baseline;
    if (diff.abs() <= .2) return l10n.insUsualClose(unit);
    return diff < 0 ? l10n.insUsualLower(unit) : l10n.insUsualHigher(unit);
  }

  /// Text alternative for the chart.
  String get semantic {
    final p = <(int, double)>[
      for (var i = 0; i < values.length; i++)
        if (values[i] != null) (i, values[i]!),
    ];
    if (p.isEmpty || pointLabels.length != values.length) {
      return l10n.insChartNoEntries(metric.label, range.phrase);
    }
    final lo = p.reduce((a, b) => a.$2 <= b.$2 ? a : b);
    final hi = p.reduce((a, b) => a.$2 >= b.$2 ? a : b);
    final f = metric.format;
    final summary = l10n.insChartSummary(
      metric.label,
      range.phrase,
      f(lo.$2, range),
      pointLabels[lo.$1],
      f(hi.$2, range),
      pointLabels[hi.$1],
      baselineSentence,
    );
    if (events.isEmpty) return summary;
    final marked = events.map((e) => l10n.insChartEvent(e.tip, e.note));
    return l10n.insChartWithMarkers(summary, marked.join(' '));
  }
}

/// Server route keys (`next_step.route`) to app routes.
String routeFor(String? key) {
  if (key == null) return Routes.insights;
  if (key.startsWith('activity:')) return Routes.activity(key.substring(9));
  if (key.startsWith('insight:')) return Routes.insightDetail(key.substring(8));
  return switch (key) {
    'routine' => Routes.routine,
    'care' => Routes.care,
    'checkin' => Routes.checkIn,
    'companion' => Routes.companion,
    _ => Routes.insights,
  };
}

/// What a metric is, where it comes from and what it cannot tell (§9.4),
/// from `GET /insights/metrics/{metric}`.
@immutable
class MetricInfo {
  const MetricInfo({
    required this.source,
    required this.scale,
    required this.cannotShow,
    required this.related,
    required this.nextStep,
    this.nextRoute = Routes.insights,
    this.compareWith,
    this.mayMean = '',
    this.dataUsed = '',
    this.collectedWhen = '',
    this.compareSource,
    this.compareNote,
  });

  factory MetricInfo.fromJson(InsightMetric metric, Map<String, dynamic> j) {
    final ex = j['explain'] as Map<String, dynamic>? ?? const {};
    final next = ex['next_step'] as Map<String, dynamic>? ?? const {};
    final cmp = j['compare'] as Map<String, dynamic>?;
    return MetricInfo(
      source: j['source'] as String? ?? '',
      scale: j['scale'] as String? ?? '',
      cannotShow: ex['cannot_tell'] as String? ?? '',
      related: [
        for (final a in (j['related'] as List?) ?? const [])
          parseActivity(a as Map<String, dynamic>),
      ],
      nextStep: next['label'] as String? ?? '',
      nextRoute: routeFor(next['route'] as String?),
      compareWith: InsightMetric.tryId(cmp?['metric'] as String?),
      mayMean: ex['may_mean'] as String? ?? '',
      dataUsed: ex['data_used'] as String? ?? '',
      collectedWhen: ex['collected_when'] as String? ?? '',
      compareSource: cmp?['source'] as String?,
      compareNote: cmp?['note'] as String?,
    );
  }

  final String source;
  final String scale;
  final String cannotShow;
  final List<Activity> related;
  final String nextStep;
  final String nextRoute;
  final InsightMetric? compareWith;
  final String mayMean;
  final String dataUsed;
  final String collectedWhen;
  final String? compareSource;

  /// Both units named, since the compared line is drawn on this scale.
  final String? compareNote;
}

// ── Insight cards with explainability (§9.4) ───────────────────────────────

@immutable
class Insight {
  const Insight({
    required this.id,
    required this.metric,
    required this.title,
    required this.body,
    required this.used,
    required this.when,
    required this.mayIndicate,
    required this.cannotEstablish,
    required this.nextLabel,
    required this.nextRoute,
    this.aiWritten = false,
  });

  factory Insight.fromJson(Map<String, dynamic> j) {
    final next = j['next_step'] as Map<String, dynamic>? ?? const {};
    return Insight(
      id: j['id'] as String,
      metric: InsightMetric.fromId(j['metric'] as String? ?? 'mood'),
      title: j['title'] as String? ?? '',
      body: j['body'] as String? ?? '',
      used: j['data_used'] as String? ?? '',
      when: j['collected_when'] as String? ?? '',
      mayIndicate: j['may_mean'] as String? ?? '',
      cannotEstablish: j['cannot_tell'] as String? ?? '',
      nextLabel: next['label'] as String? ?? l10n.insSeeTrend,
      nextRoute: routeFor(next['route'] as String?),
      aiWritten: j['headline_source'] == 'ai',
    );
  }

  final String id;
  final InsightMetric metric;
  final String title;
  final String body;
  final String used;
  final String when;
  final String mayIndicate;
  final String cannotEstablish;
  final String nextLabel;
  final String nextRoute;

  /// The headline was re-worded by the local AI (the facts are the rule's).
  final bool aiWritten;
}

/// "Want to talk it through with someone?" (§9.3), from a screening result
/// that suggests it or a long run of short sleep.
@immutable
class ReviewPrompt {
  const ReviewPrompt({
    required this.id,
    required this.title,
    required this.body,
    required this.note,
    required this.nextLabel,
    required this.nextRoute,
  });

  factory ReviewPrompt.fromJson(Map<String, dynamic> j) {
    final next = j['next_step'] as Map<String, dynamic>? ?? const {};
    return ReviewPrompt(
      id: j['id'] as String,
      title: j['title'] as String? ?? '',
      body: j['body'] as String? ?? '',
      note: j['note'] as String? ?? '',
      nextLabel: next['label'] as String? ?? l10n.insFindProfessional,
      nextRoute: routeFor(next['route'] as String?),
    );
  }

  final String id;
  final String title;
  final String body;
  final String note;
  final String nextLabel;
  final String nextRoute;
}

@immutable
class InsightGoal {
  const InsightGoal(this.title, this.progress, this.caption);
  final String title;
  final double progress;
  final String caption;
}

/// Overview figures (report and web summary tiles).
@immutable
class InsightsSummary {
  const InsightsSummary(this.checkIns, this.practice, this.sleep, this.mood);

  factory InsightsSummary.fromJson(Map<String, dynamic> j) {
    final sleep = _num(j['average_sleep_hours']);
    final mood = _num(j['average_mood']);
    return InsightsSummary(
      l10n.insCountOfTotal(
        (j['checkin_days'] as num?)?.toInt() ?? 0,
        (j['days'] as num?)?.toInt() ?? 0,
      ),
      l10n.insMinutes((j['practice_minutes'] as num?)?.toInt() ?? 0),
      sleep == null ? '–' : InsightMetric.hoursText(sleep),
      mood == null ? '–' : mood.toStringAsFixed(1),
    );
  }

  static const loading = InsightsSummary('–', '–', '–', '–');

  final String checkIns;
  final String practice;
  final String sleep;
  final String mood;
}

// ── Overview (GET /insights/overview) ──────────────────────────────────────

@immutable
class InsightsOverview {
  const InsightsOverview({
    required this.range,
    required this.state,
    required this.checkinsTotal,
    required this.minForLine,
    required this.summary,
    required this.trends,
    required this.heatmaps,
    required this.insights,
    required this.reviewPrompt,
    required this.goals,
  });

  factory InsightsOverview.fromJson(
    InsightsRange range,
    Map<String, dynamic> j,
  ) {
    final metrics = j['metrics'] as Map<String, dynamic>? ?? const {};
    final heat = j['heatmaps'] as Map<String, dynamic>? ?? const {};
    final prompt = j['review_prompt'] as Map<String, dynamic>?;
    return InsightsOverview(
      range: range,
      state: j['state'] as String? ?? 'ready',
      checkinsTotal: (j['checkins_total'] as num?)?.toInt() ?? 0,
      minForLine: (j['min_checkins_for_line'] as num?)?.toInt() ?? 3,
      summary: InsightsSummary.fromJson(
        j['summary'] as Map<String, dynamic>? ?? const {},
      ),
      trends: {
        for (final m in InsightMetric.values)
          if (metrics[m.id] case final Map<String, dynamic> t)
            m: MetricTrend.fromJson(m, range, t),
      },
      heatmaps: {
        for (final m in InsightMetric.values)
          if (heat[m.id] case final List<dynamic> levels)
            m: [for (final v in levels) (v as num).toInt()],
      },
      insights: [
        for (final c in (j['cards'] as List?) ?? const [])
          Insight.fromJson(c as Map<String, dynamic>),
      ],
      reviewPrompt: prompt == null ? null : ReviewPrompt.fromJson(prompt),
      goals: [
        for (final g in (j['goals'] as List?) ?? const [])
          InsightGoal(
            (g as Map)['title'] as String? ?? '',
            _num(g['progress']) ?? 0,
            g['caption'] as String? ?? '',
          ),
      ],
    );
  }

  final InsightsRange range;

  /// empty · building_baseline · ready
  final String state;
  final int checkinsTotal;
  final int minForLine;
  final InsightsSummary summary;
  final Map<InsightMetric, MetricTrend> trends;
  final Map<InsightMetric, List<int>> heatmaps;
  final List<Insight> insights;
  final ReviewPrompt? reviewPrompt;
  final List<InsightGoal> goals;
}

final insightsOverviewProvider =
    FutureProvider.family<InsightsOverview, InsightsRange>((ref, r) async {
      if (_who(ref) == null) {
        throw ApiException(401, l10n.insSignInToContinue);
      }
      final j = await ref.watch(insightsApiProvider).overview(r.name);
      return InsightsOverview.fromJson(r, j);
    });

// ── Data state (InsightsFlow board) ────────────────────────────────────────

enum InsightsDataState {
  ready,
  loading,
  empty,
  insufficient,
  consent,
  upgrade,
  error;

  /// Name in the design-review state picker.
  String get label => switch (this) {
    ready => l10n.insStateReady,
    loading => l10n.insStateLoading,
    empty => l10n.insStateEmpty,
    insufficient => l10n.insStateInsufficient,
    consent => l10n.insStateConsent,
    upgrade => l10n.insStateUpgrade,
    error => l10n.insStateError,
  };
}

bool _consentError(Object? e) => e is ApiException && e.status == 403;

/// HTTP 402: the range needs Mettafy Pro (week and month stay free).
bool isUpgradeError(Object? e) => e is ApiException && e.status == 402;

InsightsDataState _stateOf({
  required bool loading,
  Object? error,
  String? state,
  int checkins = 0,
  int minForLine = 3,
}) {
  if (state != null) {
    if (state == 'empty') return InsightsDataState.empty;
    if (state != 'ready' && checkins < minForLine) {
      return InsightsDataState.insufficient;
    }
    return InsightsDataState.ready;
  }
  if (error != null) {
    if (isUpgradeError(error)) return InsightsDataState.upgrade;
    return _consentError(error)
        ? InsightsDataState.consent
        : InsightsDataState.error;
  }
  return InsightsDataState.loading;
}

/// Design-review override from the state picker; null = follow the server.
class _StateOverride extends Notifier<InsightsDataState?> {
  @override
  InsightsDataState? build() {
    _who(ref);
    return null;
  }

  void set(InsightsDataState? v) => state = v;
}

final _stateOverrideProvider =
    NotifierProvider<_StateOverride, InsightsDataState?>(_StateOverride.new);

/// Which overview state to show. Changing the range keeps the page (cards
/// show blank charts until the numbers arrive) instead of the skeleton.
class InsightsDataNotifier extends Notifier<InsightsDataState> {
  @override
  InsightsDataState build() {
    final o = ref.watch(_stateOverrideProvider);
    if (o != null) return o;
    final range = ref.watch(insightsRangeProvider);
    final v = ref.watch(insightsOverviewProvider(range));
    final d = v.value;
    final s = _stateOf(
      loading: v.isLoading,
      error: v.hasError ? v.error : null,
      state: d?.state,
      checkins: d?.checkinsTotal ?? 0,
      minForLine: d?.minForLine ?? 3,
    );
    if (s != InsightsDataState.loading) return s;
    // Another range already showed data: keep the page while this one loads.
    for (final r in InsightsRange.values) {
      if (r == range || !ref.exists(insightsOverviewProvider(r))) continue;
      final other = ref.read(insightsOverviewProvider(r)).value;
      if (other != null && other.state != 'empty') {
        return InsightsDataState.ready;
      }
    }
    return s;
  }

  void set(InsightsDataState s) =>
      ref.read(_stateOverrideProvider.notifier).set(s);

  /// "Try again" from the error state: shows the skeleton, then the data.
  Future<void> retry() async {
    ref.read(_stateOverrideProvider.notifier).set(null);
    ref.invalidate(insightsOverviewProvider);
    ref.invalidate(metricDetailProvider);
    ref.invalidate(reportDataProvider);
  }

  /// The consent prompt's button: `PUT /consents/trends`, then reload.
  Future<void> allowTrends() async {
    await ref.read(insightsApiProvider).allowTrends();
    await retry();
  }
}

final insightsDataProvider =
    NotifierProvider<InsightsDataNotifier, InsightsDataState>(
      InsightsDataNotifier.new,
    );

/// Check-ins so far (the building-baseline message counts them).
final insightsCheckinCountProvider = Provider<(int, int)>((ref) {
  final o = ref
      .watch(insightsOverviewProvider(ref.watch(insightsRangeProvider)))
      .value;
  return (o?.checkinsTotal ?? 0, o?.minForLine ?? 3);
});

InsightsOverview? _overview(Ref ref, InsightsRange r) =>
    ref.watch(insightsOverviewProvider(r)).value;

/// Trend for one metric over one range (blank while loading).
final metricTrendProvider =
    Provider.family<MetricTrend, (InsightMetric, InsightsRange)>(
      (ref, key) =>
          _overview(ref, key.$2)?.trends[key.$1] ??
          MetricTrend.placeholder(key.$1, key.$2),
    );

/// Daily levels 0…4, oldest first. Check-ins use 0 or 3 (done / not done).
final heatmapProvider =
    Provider.family<List<int>, (InsightMetric, InsightsRange)>(
      (ref, key) =>
          _overview(ref, key.$2)?.heatmaps[key.$1] ??
          List.filled(switch (key.$2) {
            InsightsRange.week => 7,
            InsightsRange.month => 28,
            InsightsRange.quarter => 84,
          }, 0),
    );

/// Insight cards ("What we noticed").
final insightsProvider = Provider<List<Insight>>(
  (ref) =>
      _overview(ref, ref.watch(insightsRangeProvider))?.insights ?? const [],
);

final goalsProvider = Provider<List<InsightGoal>>(
  (ref) => _overview(ref, ref.watch(insightsRangeProvider))?.goals ?? const [],
);

final summaryProvider = Provider.family<InsightsSummary, InsightsRange>(
  (ref, r) => _overview(ref, r)?.summary ?? InsightsSummary.loading,
);

// ── Review prompt (§9.3) ───────────────────────────────────────────────────

/// The prompt to show, if any. "Not now" hides it at once and is stored on
/// the server; if that fails it comes back.
class ReviewPromptNotifier extends Notifier<ReviewPrompt?> {
  final _hidden = <String>{};

  @override
  ReviewPrompt? build() {
    final p = _overview(ref, ref.watch(insightsRangeProvider))?.reviewPrompt;
    return p == null || _hidden.contains(p.id) ? null : p;
  }

  Future<void> dismiss() async {
    final p = state;
    if (p == null) return;
    _hidden.add(p.id);
    state = null;
    try {
      await ref.read(insightsApiProvider).dismissCard(p.id);
    } on ApiException {
      _hidden.remove(p.id);
      if (ref.mounted) state = p;
    }
  }
}

final reviewPromptProvider =
    NotifierProvider<ReviewPromptNotifier, ReviewPrompt?>(
      ReviewPromptNotifier.new,
    );

// ── Detailed trend (GET /insights/metrics/{metric}) ────────────────────────

@immutable
class MetricDetail {
  const MetricDetail({
    required this.trend,
    required this.info,
    required this.state,
    this.compare,
  });

  factory MetricDetail.fromJson(
    InsightMetric metric,
    InsightsRange range,
    Map<String, dynamic> j,
  ) {
    final cmp = j['compare'] as Map<String, dynamic>?;
    final other = InsightMetric.tryId(cmp?['metric'] as String?);
    return MetricDetail(
      trend: MetricTrend.fromJson(metric, range, j),
      info: MetricInfo.fromJson(metric, j),
      state: _stateOf(
        loading: false,
        state: j['state'] as String? ?? 'ready',
        checkins: (j['checkins_total'] as num?)?.toInt() ?? 0,
      ),
      // Raw values in the compared metric's own unit; the chart rescales.
      compare: other == null
          ? null
          : MetricTrend.fromJson(other, range, {
              ...j,
              'values': cmp!['values'],
              'markers': const [],
              'highlight': null,
              'baseline': const {'ready': false},
            }),
    );
  }

  final MetricTrend trend;
  final MetricTrend? compare;
  final MetricInfo info;
  final InsightsDataState state;
}

final metricDetailProvider =
    FutureProvider.family<MetricDetail, (InsightMetric, InsightsRange)>((
      ref,
      key,
    ) async {
      if (_who(ref) == null) {
        throw ApiException(401, l10n.insSignInToContinue);
      }
      final j = await ref
          .watch(insightsApiProvider)
          .metric(key.$1.id, key.$2.name);
      return MetricDetail.fromJson(key.$1, key.$2, j);
    });

/// The detail page's state (loading, consent, error, empty or ready).
final detailStateProvider = Provider.family<InsightsDataState, InsightMetric>((
  ref,
  metric,
) {
  final o = ref.watch(_stateOverrideProvider);
  if (o != null) return o;
  final v = ref.watch(
    metricDetailProvider((metric, ref.watch(detailRangeProvider))),
  );
  if (v.value case final d?) return d.state;
  return _stateOf(loading: v.isLoading, error: v.hasError ? v.error : null);
});

// ── Report for a professional ──────────────────────────────────────────────

enum ReportSection {
  moodStress('mood_stress', true),
  sleep('sleep', true),
  practice('practice', true),
  checkins('checkins', true),
  notes('notes', false),
  screenings('screenings', false);

  const ReportSection(this.key, this.byDefault);
  final String key;
  final bool byDefault;

  String get label => switch (this) {
    moodStress => l10n.insSectionMoodStress,
    sleep => l10n.insSectionSleep,
    practice => l10n.insSectionPractice,
    checkins => l10n.insSectionCheckins,
    notes => l10n.insSectionNotes,
    screenings => l10n.insSectionScreenings,
  };

  String get description => switch (this) {
    moodStress => l10n.insSectionMoodStressDesc,
    sleep => l10n.insSectionSleepDesc,
    practice => l10n.insSectionPracticeDesc,
    checkins => l10n.insSectionCheckinsDesc,
    notes => l10n.insSectionNotesDesc,
    screenings => l10n.insSectionScreeningsDesc,
  };
}

/// `GET /insights/report`: what went well, what is worth noticing, one
/// suggestion, and a one-line preview per section.
@immutable
class ReportData {
  const ReportData({
    required this.summary,
    required this.wentWell,
    required this.notice,
    required this.suggestionTitle,
    required this.suggestionBody,
    required this.suggestionRoute,
    required this.previews,
    required this.periodLabel,
  });

  factory ReportData.fromJson(Map<String, dynamic> j) {
    final s = j['suggestion'] as Map<String, dynamic>? ?? const {};
    return ReportData(
      summary: InsightsSummary.fromJson(
        j['summary'] as Map<String, dynamic>? ?? const {},
      ),
      wentWell: j['went_well'] as String? ?? '',
      notice: j['worth_noticing'] as String? ?? '',
      suggestionTitle: s['title'] as String? ?? '',
      suggestionBody: s['body'] as String? ?? '',
      suggestionRoute: routeFor(s['route'] as String?),
      periodLabel: j['period_label'] as String? ?? '',
      previews: {
        for (final x in (j['sections'] as List?) ?? const [])
          if ((x as Map)['preview'] case final String p) x['key'] as String: p,
      },
    );
  }

  final InsightsSummary summary;
  final String wentWell;
  final String notice;
  final String suggestionTitle;
  final String suggestionBody;
  final String suggestionRoute;
  final String periodLabel;

  /// Section key → the line a professional would read.
  final Map<String, String> previews;
}

final reportDataProvider = FutureProvider.family<ReportData, InsightsRange>((
  ref,
  r,
) async {
  if (_who(ref) == null) throw ApiException(401, l10n.insSignInToContinue);
  return ReportData.fromJson(
    await ref.watch(insightsApiProvider).report(r.name),
  );
});

@immutable
class ReportDraft {
  const ReportDraft({
    this.range = InsightsRange.week,
    required this.sections,
    this.recipient,
    this.consent = false,
    this.status = ReportStatus.draft,
    this.suggestionDismissed = false,
    this.shareId,
  });

  final InsightsRange range;
  final Set<ReportSection> sections;

  /// Null means "download only, share with nobody".
  final Professional? recipient;
  final bool consent;
  final ReportStatus status;
  final bool suggestionDismissed;

  /// The server's share id once shared (for withdrawing).
  final String? shareId;

  bool get canShare =>
      sections.isNotEmpty &&
      recipient != null &&
      consent &&
      status == ReportStatus.draft;

  ReportDraft copyWith({
    InsightsRange? range,
    Set<ReportSection>? sections,
    Professional? Function()? recipient,
    bool? consent,
    ReportStatus? status,
    bool? suggestionDismissed,
    String? Function()? shareId,
  }) => ReportDraft(
    range: range ?? this.range,
    sections: sections ?? this.sections,
    recipient: recipient == null ? this.recipient : recipient(),
    consent: consent ?? this.consent,
    status: status ?? this.status,
    suggestionDismissed: suggestionDismissed ?? this.suggestionDismissed,
    shareId: shareId == null ? this.shareId : shareId(),
  );
}

enum ReportStatus { draft, sharing, shared }

class ReportNotifier extends Notifier<ReportDraft> {
  @override
  ReportDraft build() {
    _who(ref);
    final people = ref.read(reportRecipientsProvider);
    return ReportDraft(
      sections: {
        for (final s in ReportSection.values)
          if (s.byDefault) s,
      },
      recipient: people.isEmpty ? null : people.first,
    );
  }

  void setRange(InsightsRange r) => state = state.copyWith(range: r);

  void toggle(ReportSection s) {
    final next = {...state.sections};
    next.contains(s) ? next.remove(s) : next.add(s);
    // Changing what is shared asks for consent again.
    state = state.copyWith(sections: next, consent: false);
  }

  void setRecipient(Professional? p) =>
      state = state.copyWith(recipient: () => p, consent: false);

  void setConsent(bool v) => state = state.copyWith(consent: v);

  void dismissSuggestion() => state = state.copyWith(suggestionDismissed: true);

  List<String> get _keys => [
    for (final s in ReportSection.values)
      if (state.sections.contains(s)) s.key,
  ];

  /// Shares a snapshot of the chosen sections. Returns a message to show
  /// when it could not be shared (e.g. sharing consent is off), else null.
  Future<String?> share() async {
    if (!state.canShare) return null;
    final uid = proExtras[state.recipient!.id]?.userId;
    state = state.copyWith(status: ReportStatus.sharing);
    try {
      final j = await ref
          .read(insightsApiProvider)
          .share(
            period: state.range.name,
            sections: _keys,
            professionalUserId: uid == null || uid.isEmpty ? null : uid,
          );
      if (ref.mounted) {
        state = state.copyWith(
          status: ReportStatus.shared,
          shareId: () => j['id'] as String?,
        );
      }
      return null;
    } on ApiException catch (e) {
      if (ref.mounted) state = state.copyWith(status: ReportStatus.draft);
      return e.message;
    }
  }

  /// Withdraws access. Returns an error message, or null when done.
  Future<String?> withdraw() async {
    final id = state.shareId;
    try {
      if (id != null) await ref.read(insightsApiProvider).withdraw(id);
    } on ApiException catch (e) {
      return e.message;
    }
    if (ref.mounted) {
      state = state.copyWith(
        status: ReportStatus.draft,
        consent: false,
        shareId: () => null,
      );
    }
    return null;
  }

  /// The chosen sections as JSON (PDF export comes later).
  Future<Map<String, dynamic>> export() =>
      ref.read(insightsApiProvider).export(state.range.name, _keys);
}

final reportProvider = NotifierProvider<ReportNotifier, ReportDraft>(
  ReportNotifier.new,
);

/// People the summary can go to: professionals from the person's
/// appointments (their care team).
final reportRecipientsProvider = Provider<List<Professional>>((ref) {
  final seen = <String>{};
  return [
    for (final a in ref.watch(careAppointmentsProvider))
      if (seen.add(a.professional.id)) a.professional,
  ];
});

// ── Detail view options ────────────────────────────────────────────────────

class ToggleNotifier extends Notifier<bool> {
  ToggleNotifier(this._initial);
  final bool _initial;
  @override
  bool build() => _initial;
  void toggle() => state = !state;
}

/// Show the related metric as a dashed second line (MOB / Insights /
/// Detailed Trend shows stress with sleep).
final compareProvider = NotifierProvider<ToggleNotifier, bool>(
  () => ToggleNotifier(true),
);

/// "View as table": the text alternative to the chart.
final tableViewProvider = NotifierProvider<ToggleNotifier, bool>(
  () => ToggleNotifier(false),
);
