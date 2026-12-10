import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';
import '../domain/assessment_models.dart';
import 'instrument_registry.dart';

/// Talks to `/assessment` and maps JSON to the feature's models. The server
/// owns the instrument registry and every score; nothing is scored here.
class AssessmentApi {
  AssessmentApi(this._api);
  final ApiClient _api;

  // ── Instruments ──────────────────────────────────────────────────────────
  Future<(List<Instrument>, List<String>)> instruments() async {
    final j =
        await _api.get('/assessment/instruments', query: {'items': true})
            as Map<String, dynamic>;
    final list = [
      for (final i in j['instruments'] as List)
        parseInstrument(i as Map<String, dynamic>),
    ];
    return (list, [for (final c in j['catalogue'] as List) c as String]);
  }

  // ── Sessions ─────────────────────────────────────────────────────────────
  Future<List<AssessmentSession>> sessions() async {
    final j = await _api.get('/assessment/sessions') as Map<String, dynamic>;
    return [
      for (final s in j['sessions'] as List)
        _session(s as Map<String, dynamic>),
    ];
  }

  Future<AssessmentSession> start(
    String instrumentId, {
    bool share = false,
    String? shareWith,
  }) async {
    final j =
        await _api.post('/assessment/sessions', {
              'instrument_id': instrumentId,
              'consents': {
                'screening_ack': true,
                'processing': true,
                'share': share,
              },
              'share_with': ?shareWith,
            })
            as Map<String, dynamic>;
    return _session(j['session'] as Map<String, dynamic>);
  }

  /// Saves one answer. A safety response comes back on this same call.
  Future<(AssessmentSession, AssessSafety?)> answer(
    String sessionId,
    int index,
    int value, {
    int? position,
  }) async {
    final j =
        await _api.put('/assessment/sessions/$sessionId/answers/$index', {
              'value': value,
              'position': ?position,
            })
            as Map<String, dynamic>;
    final s = j['safety'] as Map<String, dynamic>?;
    return (
      _session(j['session'] as Map<String, dynamic>),
      s == null ? null : AssessSafety.fromJson(s),
    );
  }

  Future<AssessmentSession> skip(
    String sessionId,
    int index, {
    int? position,
  }) async {
    final j =
        await _api.post(
              '/assessment/sessions/$sessionId/skip/$index',
              position == null ? null : {'position': position},
            )
            as Map<String, dynamic>;
    return _session(j['session'] as Map<String, dynamic>);
  }

  Future<void> move(String sessionId, int position) =>
      _api.patch('/assessment/sessions/$sessionId', {'position': position});

  Future<void> discard(String sessionId) =>
      _api.delete('/assessment/sessions/$sessionId');

  Future<AssessmentRecord> finish(String sessionId) async => parseRecord(
    await _api.post('/assessment/sessions/$sessionId/finish')
        as Map<String, dynamic>,
  );

  // ── Results ──────────────────────────────────────────────────────────────
  Future<List<AssessmentRecord>> results({String? area}) async {
    final j =
        await _api.get('/assessment/results', query: {'area': area})
            as Map<String, dynamic>;
    return [
      for (final r in j['results'] as List)
        parseRecord(r as Map<String, dynamic>),
    ];
  }

  Future<void> deleteResult(String id) =>
      _api.delete('/assessment/results/$id');

  /// Records the explicit agreement as the `clinical_sharing` consent, then
  /// shares. [professionalId] null = the person's own professional.
  Future<AssessmentRecord> share(String id, {String? professionalId}) async {
    await allowSharing();
    return parseRecord(
      await _api.post('/assessment/results/$id/share', {
            'professional_id': professionalId,
            'confirm': true,
          })
          as Map<String, dynamic>,
    );
  }

  Future<AssessmentRecord> stopSharing(String id) async => parseRecord(
    await _api.delete('/assessment/results/$id/share') as Map<String, dynamic>,
  );

  Future<void> allowSharing() => _api.put('/consents/clinical_sharing', {
    'granted': true,
    'source': 'assessment',
  });

  Future<({String instrumentId, String reason})?> suggested() async {
    final j = await _api.get('/assessment/suggested') as Map<String, dynamic>;
    final s = j['suggestion'] as Map<String, dynamic>?;
    if (s == null) return null;
    return (
      instrumentId: s['instrument_id'] as String,
      reason: suggestionReason(s),
    );
  }

  /// The reason in the app's language, from the server's rule; the server's
  /// English text for a rule this version does not know.
  @visibleForTesting
  static String suggestionReason(Map<String, dynamic> s) {
    final since = DateTime.tryParse(s['since'] as String? ?? '')?.toLocal();
    return switch (s['rule']) {
      'no_wellbeing_result' => l10n.assessSuggestStart,
      'wellbeing_area_stood_out' when since != null =>
        l10n.assessSuggestAreaStoodOut(
          assessDomainLabel(s['area'] as String? ?? '').toLowerCase(),
          localDate('d MMM y').format(since),
        ),
      'recheck_due' when since != null => l10n.assessSuggestRecheck(
        localDate('d MMM y').format(since),
      ),
      _ => s['reason'] as String,
    };
  }

  // ── Mapping ──────────────────────────────────────────────────────────────
  static List<ResponseOption>? _options(Object? j) => j == null
      ? null
      : [
          for (final o in j as List)
            ResponseOption(
              (o as Map)['label'] as String,
              (o['value'] as num).toInt(),
            ),
        ];

  static AssessArea _area(String a) => AssessArea.values.firstWhere(
    (e) => e.name == a,
    orElse: () => AssessArea.wellbeing,
  );

  @visibleForTesting
  static Instrument parseInstrument(Map<String, dynamic> j) {
    final id = j['id'] as String;
    final cuts = [for (final c in j['cuts'] as List) c as num];
    final licensed = j['licensed'] as bool? ?? true;
    // The server registry is English for now. When the app shows another
    // language and the bundled registry has the same instrument version, its
    // translated wording wins; structure, scoring and licensed item text
    // always come from the server.
    final bundled = InstrumentRegistry.byId(id);
    final local =
        bundled != null &&
            bundled.version == j['version'] &&
            (j['language'] as String? ?? 'en') != currentLanguage.code
        ? bundled
        : null;
    String text(String key, String? Function(Instrument) pick) =>
        (local == null ? null : pick(local)) ?? j[key] as String? ?? '';
    final items = j['items'] as List? ?? const [];
    final localQs = local != null && local.questions.length == items.length
        ? local.questions
        : null;
    return Instrument(
      id: id,
      title: text('title', (i) => i.title),
      shortTitle: local?.shortTitle ?? j['short_title'] as String?,
      area: _area(j['area'] as String),
      // Icons are presentation only; they stay in the bundled registry.
      icon: InstrumentRegistry.byId(id)?.icon ?? Symbols.assignment,
      code: j['code'] as String,
      minutes: (j['minutes'] as num).toInt(),
      timeframe: j['timeframe'] as String,
      stem: text('stem', (i) => i.stem),
      summary: text('summary', (i) => i.summary),
      concern: text('concern', (i) => i.concern),
      why: text('why', (i) => i.why),
      version: j['version'] as String,
      scoringVersion: j['scoring_version'] as String,
      interpretationVersion: j['interpretation_version'] as String,
      language: j['language'] as String? ?? 'en',
      licensed: licensed,
      locked: j['locked'] as bool? ?? false,
      report: ScoreUnit.parse(j['report']),
      attribution: j['attribution'] as String? ?? '',
      wordingLoaded: j['wording_loaded'] as bool? ?? false,
      higherIsBetter: j['higher_is_better'] as bool? ?? false,
      cuts: cuts.length == 2 ? cuts : const [0, 0],
      reviewAt: (j['review_at'] as num?)?.toInt(),
      domains: [for (final d in j['domains'] as List? ?? const []) d as String],
      scale:
          (licensed ? null : local?.scale) ?? _options(j['scale']) ?? const [],
      questionCount: j['items'] == null
          ? (j['question_count'] as num?)?.toInt()
          : null,
      questions: [
        for (final (n, q) in items.indexed)
          AssessQuestion(
            // Licensed wording only ever comes from the server.
            // Licensed checks take the question and answer wording from the
            // server only: the approved text or validated translation it
            // holds. Our own topic and "why" lines may be translated here.
            text: (localQs == null || licensed)
                ? (q as Map)['text'] as String
                : localQs[n].text,
            topic: localQs?[n].topic ?? (q as Map)['topic'] as String?,
            why: localQs?[n].why ?? (q as Map)['why'] as String?,
            skippable: q['skippable'] as bool? ?? false,
            safety: q['safety'] as bool? ?? false,
            reverse: q['reverse'] as bool? ?? false,
            domain: q['domain'] as String?,
            gate: q['gate'] as bool? ?? false,
            threshold: (q['threshold'] as num?)?.toInt(),
            scored: q['scored'] as bool? ?? true,
            askIfAny: q['ask_if_any'] as bool? ?? false,
            options:
                (licensed ? null : localQs?[n].options) ??
                _options((q as Map)['options']),
          ),
      ],
    );
  }

  static Map<int, int> _intMap(Object? j) => {
    for (final e in (j as Map? ?? const {}).entries)
      int.parse(e.key as String): (e.value as num).toInt(),
  };

  static AssessmentSession _session(Map<String, dynamic> j) {
    final consents = j['consents'] as Map? ?? const {};
    return AssessmentSession(
      sessionId: j['id'] as String,
      instrumentId: j['instrument_id'] as String,
      answers: _intMap(j['answers']),
      skipped: {for (final i in j['skipped'] as List) (i as num).toInt()},
      index: (j['position'] as num).toInt(),
      updatedAt: DateTime.parse(j['updated_at'] as String).toLocal(),
      shareConsent: consents['share'] == true,
      safetyFlag: j['safety_flag'] as bool? ?? false,
    );
  }

  static ScreeningBand? _band(Object? b) =>
      b == null ? null : ScreeningBand.values.byName(b as String);

  static ResultGuidance? _guidance(Object? g) {
    if (g is! Map) return null;
    final c = g['change'];
    DateTime? day(Object? v) =>
        v is String ? DateTime.tryParse(v) : null; // a calendar day
    return ResultGuidance(
      supportLevel: SupportLevel.parse(g['support_level']),
      recheckOn: day(g['recheck_on']),
      change: c is Map && day(c['previous_on']) != null
          ? ResultChange(
              previousId: c['previous_id'] as String,
              previousOn: day(c['previous_on'])!,
              direction: ChangeDirection.parse(c['direction']),
              meaningful: c['meaningful'] as bool? ?? false,
            )
          : null,
    );
  }

  static ReportedScore? _reported(Object? r) {
    if (r is! Map) return null;
    return ReportedScore(
      value: r['value'] as num,
      min: r['min'] as num,
      max: r['max'] as num,
      unit: ScoreUnit.parse(r['unit']),
    );
  }

  @visibleForTesting
  static AssessmentRecord parseRecord(Map<String, dynamic> j) {
    final shared = j['shared_with'] as Map<String, dynamic>?;
    final skippedItems = {
      for (final i in j['skipped_items'] as List? ?? const [])
        (i as num).toInt(),
    };
    return AssessmentRecord(
      id: j['id'] as String,
      instrumentId: j['instrument_id'] as String,
      instrumentVersion: j['instrument_version'] as String,
      scoringVersion: j['scoring_version'] as String,
      interpretationVersion: j['interpretation_version'] as String,
      language: j['language'] as String? ?? 'en',
      completedAt: DateTime.parse(j['completed_at'] as String).toLocal(),
      responses: _intMap(j['raw_responses']),
      skipped: skippedItems,
      // A share addressed to "my professional" has no name: it reaches
      // whichever professional the person books, so say exactly that.
      sharedWith: shared == null
          ? null
          : (shared['name'] as String? ?? l10n.assessYourProfessional),
      guidance: _guidance(j['guidance']),
      result: ScoreResult(
        answered: (j['answered'] as num).toInt(),
        total: (j['question_count'] as num).toInt(),
        skipped: (j['skipped'] as num?)?.toInt() ?? skippedItems.length,
        complete: j['complete'] as bool? ?? true,
        score: (j['score'] as num?)?.toInt(),
        maxScore: (j['max_score'] as num?)?.toInt(),
        minScore: (j['min_score'] as num?)?.toInt() ?? 0,
        band: _band(j['band']),
        reviewRecommended: j['review_recommended'] as bool? ?? false,
        safetyFlag: j['safety_flag'] as bool? ?? false,
        reported: _reported(j['reported']),
        dailyLife: switch (j['functional_difficulty']) {
          {'value': final num v, 'max': final num m} && final Map f => (
            value: v.toInt(),
            max: m.toInt(),
            label: f['label'] as String? ?? '',
          ),
          _ => null,
        },
        criteria: [
          for (final c in j['criteria'] as List? ?? const []) c as String,
        ],
        domains: [
          for (final d in j['domains'] as List? ?? const [])
            DomainResult(
              (d as Map)['name'] as String,
              _band(d['band']),
              answered: (d['answered'] as num?)?.toInt() ?? 0,
            ),
        ],
      ),
    );
  }
}

/// Crisis support returned with a safety response (tier 1).
@immutable
class AssessSafety {
  const AssessSafety({required this.tier, required this.resources});

  factory AssessSafety.fromJson(Map<String, dynamic> j) => AssessSafety(
    tier: (j['tier'] as num).toInt(),
    resources: [
      for (final r in j['resources'] as List? ?? const [])
        (
          name: (r as Map)['name'] as String,
          number: r['number'] as String,
          detail: r['detail'] as String? ?? '',
        ),
    ],
  );

  final int tier;
  final List<({String name, String number, String detail})> resources;
}

final assessmentApiProvider = Provider<AssessmentApi>(
  (ref) => AssessmentApi(ref.watch(apiClientProvider)),
);
