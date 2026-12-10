import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../shared/models/models.dart';
import '../../care/data/care_api.dart'
    show modeFromApi, modeToApi, parseIst, parseIstOrNull, professionalFromJson;
import '../domain/pro_models.dart';

/// Talks to `/professional` and maps JSON to the workspace models. The
/// server decides what the professional may see; this only reflects it.

Map<String, dynamic> _m(Object? j) => (j as Map).cast<String, dynamic>();
List<String> _strings(Object? v) =>
    (v as List? ?? const []).map((e) => '$e').toList();

SessionType sessionTypeFromApi(String? s) => switch (s) {
  'initial' => SessionType.initial,
  'review' => SessionType.review,
  'brief' => SessionType.brief,
  _ => SessionType.followUp,
};

String sessionTypeToApi(SessionType t) => switch (t) {
  SessionType.initial => 'initial',
  SessionType.followUp => 'follow_up',
  SessionType.review => 'review',
  SessionType.brief => 'brief',
};

ShareScope? scopeFromApi(String c) => switch (c) {
  'screening_results' => ShareScope.screening,
  'trends' => ShareScope.trends,
  'check_ins' => ShareScope.checkIns,
  'ai_summary' => ShareScope.aiSummary,
  _ => null,
};

ConsentStatus consentFromApi(String? s) => switch (s) {
  'active' => ConsentStatus.active,
  'expiring' => ConsentStatus.expiring,
  'paused' => ConsentStatus.paused,
  'ended' => ConsentStatus.ended,
  _ => ConsentStatus.pending,
};

ClientStatus clientStatusFromApi(String? s) => switch (s) {
  'new' => ClientStatus.newReferral,
  'follow_up_due' => ClientStatus.followUpDue,
  'on_hold' => ClientStatus.onHold,
  _ => ClientStatus.active,
};

ProClient clientFromJson(Map<String, dynamic> j) {
  final consent = _m(j['consent']);
  // Present only on the client record, and only under a trends share.
  final trends = _m(_m(j['shared'] ?? const {})['trends'] ?? const {});
  List<double> nums(Object? l) => [
    for (final v in (l as List? ?? const [])) (v as num?)?.toDouble() ?? 0,
  ];
  final status = consentFromApi(consent['status'] as String?);
  return ProClient(
    id: j['id'] as String,
    name: j['name'] as String? ?? '',
    initials: j['initials'] as String? ?? '',
    age: (j['age'] as num?)?.toInt(),
    since: parseIstOrNull(j['since']) ?? DateTime(2026),
    languages: _strings(j['languages']),
    consent: SharingConsent(
      status: status,
      scopes: [
        for (final c in _strings(consent['categories'])) ?scopeFromApi(c),
      ],
      grantedOn: parseIstOrNull(consent['granted_on']),
      expiresOn: parseIstOrNull(consent['expires_on']),
      changedOn: parseIstOrNull(consent['changed_on']),
      purpose: consent['purpose'] as String? ?? 'Consultations with you',
    ),
    status: clientStatusFromApi(j['status'] as String?),
    reason: j['reason'] as String? ?? '',
    prefers: modeFromApi(j['prefers'] as String?),
    city: j['city'] as String? ?? '',
    nextSession: parseIstOrNull(j['next_session']),
    lastSharedUpdate: parseIstOrNull(j['last_shared_update']),
    lastSharedWhat: switch (status) {
      ConsentStatus.paused => 'Sharing paused',
      ConsentStatus.ended => 'Sharing ended',
      _ => 'Sharing updated',
    },
    sharedChanged: j['shared_changed'] == true,
    mood4w: [
      for (final v in (trends['mood_4w'] as List? ?? const []))
        (v as num?)?.toDouble(),
    ],
    sleep4w: nums(trends['sleep_4w']),
    practiceWeeks: nums(trends['practice_weeks']),
  );
}

ResultRange _range(String? band) => switch (band) {
  'elevated' => ResultRange.elevated,
  'mild' => ResultRange.somewhatElevated,
  _ => ResultRange.typical,
};

ReviewStatus reviewFromApi(String? s) => switch (s) {
  'reviewed' => ReviewStatus.reviewed,
  'discussed' => ReviewStatus.discussed,
  _ => ReviewStatus.needsReview,
};

String reviewToApi(ReviewStatus s) => switch (s) {
  ReviewStatus.needsReview => 'needs_review',
  ReviewStatus.reviewed => 'reviewed',
  ReviewStatus.discussed => 'discussed',
};

/// Shared screening results; the change against the previous result of the
/// same check is worked out here.
List<ScreeningRecord> screeningFromJson(List<dynamic> rows) {
  final raw = [
    for (final r in rows)
      (
        j: _m(r),
        date:
            parseIstOrNull(_m(r)['completed_at'] ?? _m(r)['date']) ??
            DateTime(2026),
      ),
  ]..sort((a, b) => a.date.compareTo(b.date));
  final last = <String, ({DateTime date, ResultRange range})>{};
  final out = <ScreeningRecord>[];
  for (final r in raw) {
    final j = r.j;
    final client = j['client_id'] as String? ?? '';
    final title =
        j['instrument_title'] as String? ??
        j['instrument'] as String? ??
        'Screening check';
    final range = _range(j['band'] as String?);
    final key = '$client/$title';
    final prev = last[key];
    final pd = prev == null
        ? ''
        : '${prev.date.day} ${_month(prev.date.month)}';
    // The server's guidance compares with the previous shared result using
    // the check's minimal important difference; without it, compare ranges.
    final g = _m(j['guidance'] ?? const {});
    final sc = g['change'] is Map ? _m(g['change']) : null;
    final ChangeDirection change;
    final String changeText;
    if (sc != null) {
      final on = parseIstOrNull(sc['previous_on']);
      final when = on == null ? pd : '${on.day} ${_month(on.month)}';
      final meaningful = sc['meaningful'] == true;
      change = switch (sc['direction']) {
        'better' => ChangeDirection.lower,
        'worse' => ChangeDirection.higher,
        _ => ChangeDirection.same,
      };
      final by = sc['basis'] == 'points' && sc['by'] is num
          ? ' (${_num(sc['by'] as num)} ${sc['unit'] == 'percent' ? 'percentage points' : 'points'}, '
                'threshold ${_num(sc['threshold'] as num? ?? 0)})'
          : '';
      changeText = switch (change) {
        ChangeDirection.lower when meaningful =>
          'Meaningfully better than $when$by',
        ChangeDirection.higher when meaningful =>
          'Meaningfully harder than $when$by',
        _ => 'No meaningful change since $when$by',
      };
    } else {
      change = prev == null
          ? ChangeDirection.first
          : range.index < prev.range.index
          ? ChangeDirection.lower
          : range.index > prev.range.index
          ? ChangeDirection.higher
          : ChangeDirection.same;
      changeText = switch (change) {
        ChangeDirection.first => 'First result',
        ChangeDirection.lower => 'Lower than $pd',
        ChangeDirection.higher => 'Higher than $pd',
        ChangeDirection.same => 'Same range as $pd',
      };
    }
    final daily = j['functional_difficulty'] is Map
        ? _m(j['functional_difficulty'])['label'] as String?
        : null;
    out.add(
      ScreeningRecord(
        id: j['id'] as String,
        clientId: client,
        date: r.date,
        instrument: title,
        range: range,
        change: change,
        changeText: changeText,
        supportLevel: ProSupportLevel.parse(g['support_level']),
        scoreText: _scoreText(j),
        dailyLife: daily,
        recheckOn: parseIstOrNull(g['recheck_on']),
        code: j['instrument_code'] as String?,
        review: reviewFromApi(j['review'] as String?),
        sharedOn: parseIstOrNull((j['shared_with'] as Map?)?['since']),
      ),
    );
    last[key] = (date: r.date, range: range);
  }
  return out;
}

String _num(num v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

/// The score as the instrument reports it.
String? _scoreText(Map<String, dynamic> j) {
  final r = j['reported'];
  if (r is! Map) {
    final s = j['score'];
    return s is num
        ? '${_num(s)} (${j['min_score'] ?? 0}–${j['max_score']})'
        : null;
  }
  final v = r['value'] as num, lo = r['min'] as num, hi = r['max'] as num;
  return switch (r['unit']) {
    'mean' => '${v.toStringAsFixed(2)} average (${_num(lo)}–${_num(hi)})',
    'percent' => '${_num(v)}% (raw ${j['score']} of ${j['max_score']})',
    'count' => '${_num(v)} of ${_num(hi)} screening criteria',
    _ => '${_num(v)} (${_num(lo)}–${_num(hi)})',
  };
}

String _month(int m) => const [
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
][m - 1];

DataSource sourceFromApi(String? s) => switch (s) {
  'validated_score' => DataSource.questionnaire,
  'ai_summary' => DataSource.aiSummary,
  'machine_feature' => DataSource.machineFeature,
  'clinician_observed' => DataSource.clinicianObservation,
  'clinician_diagnosis' => DataSource.clinicianDiagnosis,
  _ => DataSource.userReported,
};

List<TimelineEvent> timelineFromJson(String clientId, List<dynamic> rows) => [
  for (final r in rows)
    if (_m(r)['when'] case final String w when w.isNotEmpty)
      TimelineEvent(
        clientId: clientId,
        source: sourceFromApi(_m(r)['source'] as String?),
        title: _m(r)['title'] as String? ?? '',
        when: parseIst(w),
        body: _m(r)['body'] as String? ?? '',
      ),
];

ProAppointment appointmentFromJson(Map<String, dynamic> j) => ProAppointment(
  id: j['id'] as String,
  clientId: j['client_id'] as String,
  start: parseIst(j['start'] as String),
  type: sessionTypeFromApi(j['session_type'] as String?),
  mode: modeFromApi(j['mode'] as String?),
  status: switch (j['status'] as String?) {
    'completed' => ProAppointmentStatus.completed,
    'no_show' => ProAppointmentStatus.noShow,
    'cancelled' => ProAppointmentStatus.cancelled,
    'live' => ProAppointmentStatus.ready,
    _ =>
      j['join_open'] == true
          ? ProAppointmentStatus.ready
          : ProAppointmentStatus.upcoming,
  },
  clientNote: j['client_note'] as String?,
);

NoteSection? sectionFromApi(String s) => switch (s) {
  'subjective' => NoteSection.subjective,
  'observation' => NoteSection.observation,
  'assessment' => NoteSection.assessment,
  'diagnosis' => NoteSection.diagnosis,
  'plan' => NoteSection.plan,
  _ => null,
};

EncounterNote noteFromJson(Map<String, dynamic> j) {
  final sections = <NoteSection, String>{};
  final ai = <NoteSection>{};
  for (final e in _m(j['sections'] ?? const {}).entries) {
    final s = sectionFromApi(e.key);
    if (s == null) continue;
    final v = _m(e.value);
    sections[s] = v['text'] as String? ?? '';
    if (v['ai_unconfirmed'] == true) ai.add(s);
  }
  return EncounterNote(
    id: j['id'] as String,
    clientId: j['client_id'] as String,
    date: parseIst(j['date'] as String),
    type: sessionTypeFromApi(j['session_type'] as String?),
    status: j['status'] == 'signed' ? NoteStatus.signed : NoteStatus.draft,
    sections: sections,
    aiDraft: j['ai_draft'] as String?,
    aiAcceptedInto: ai,
    signedAt: parseIstOrNull(j['signed_at']),
    addenda: [
      for (final a in (j['addenda'] as List? ?? const []))
        _m(a)['text'] as String,
    ],
  );
}

/// (plan id, plan)
(String, CarePlan) planFromJson(Map<String, dynamic> j) => (
  j['id'] as String,
  CarePlan(
    clientId: j['client_id'] as String,
    title: j['title'] as String? ?? 'Care plan',
    updated: parseIstOrNull(j['updated_at']) ?? DateTime(2026),
    shared: j['shared'] == true,
    reviewOn: j['review_on'] == null
        ? null
        : DateTime.tryParse(j['review_on'] as String),
    goals: [
      for (final g in (j['goals'] as List? ?? const []))
        CareGoal(
          id: _m(g)['id'] as String,
          title: _m(g)['title'] as String,
          measure: _m(g)['measure'] as String? ?? '',
          progress: (_m(g)['progress'] as num?)?.toDouble() ?? 0,
        ),
    ],
    tasks: [
      for (final t in (j['tasks'] as List? ?? const []))
        CareTask(
          id: _m(t)['id'] as String,
          title: _m(t)['title'] as String,
          owner: _m(t)['owner'] == 'clinician'
              ? TaskOwner.clinician
              : TaskOwner.client,
          due: _m(t)['due'] as String? ?? '',
          done: _m(t)['done'] == true,
          visibleToClient: _m(t)['visible_to_client'] != false,
        ),
    ],
  ),
);

MessageThread threadFromJson(Map<String, dynamic> j) => MessageThread(
  clientId: j['client_id'] as String,
  messages: [
    for (final m in (j['messages'] as List? ?? const []))
      ProMessage(
        fromClinician: _m(m)['from_professional'] == true,
        text: _m(m)['text'] as String? ?? '',
        at: parseIst(_m(m)['at'] as String),
        read: _m(m)['read'] == true || _m(m)['from_professional'] == true,
      ),
  ],
);

AvailabilityState availabilityFromJson(Map<String, dynamic> j) {
  TimeRange r(Object? x) =>
      TimeRange((_m(x)['start'] as num).toInt(), (_m(x)['end'] as num).toInt());
  final week = [
    for (final d in (j['week'] as List)) [for (final x in d as List) r(x)],
  ];
  return AvailabilityState(
    week: week,
    exceptions: [
      for (final e in (j['exceptions'] as List? ?? const []))
        AvailabilityException(
          date: DateTime.parse(_m(e)['date'] as String),
          reason: _m(e)['reason'] as String? ?? '',
          range: _m(e)['start'] == null ? null : r(e),
        ),
    ],
    offerings: [
      for (final o in (j['offerings'] as List? ?? const []))
        SessionOffering(
          type: sessionTypeFromApi(_m(o)['type'] as String?),
          feeInr: (_m(o)['fee_inr'] as num?)?.toInt() ?? 0,
          modes: [for (final m in _strings(_m(o)['modes'])) modeFromApi(m)],
          enabled: _m(o)['enabled'] != false,
        ),
    ],
    bufferMinutes: (j['buffer_minutes'] as num?)?.toInt() ?? 10,
    noticeHours: (j['notice_hours'] as num?)?.toInt() ?? 12,
    windowWeeks: (j['window_weeks'] as num?)?.toInt() ?? 6,
  );
}

Map<String, dynamic> availabilityToJson(AvailabilityState s) => {
  'week': [
    for (final d in s.week)
      [
        for (final r in d) {'start': r.startMinutes, 'end': r.endMinutes},
      ],
  ],
  'exceptions': [
    for (final e in s.exceptions)
      {
        'date':
            '${e.date.year}-${e.date.month.toString().padLeft(2, '0')}-${e.date.day.toString().padLeft(2, '0')}',
        'reason': e.reason,
        'start': e.range?.startMinutes,
        'end': e.range?.endMinutes,
      },
  ],
  'offerings': [
    for (final o in s.offerings)
      {
        'type': sessionTypeToApi(o.type),
        'fee_inr': o.feeInr,
        'modes': [for (final m in o.modes) modeToApi(m)],
        'enabled': o.enabled,
      },
  ],
  'buffer_minutes': s.bufferMinutes,
  'notice_hours': s.noticeHours,
  'window_weeks': s.windowWeeks,
};

Credential credentialFromJson(Map<String, dynamic> j) => Credential(
  name: j['name'] as String? ?? '',
  issuer: j['issuer'] as String? ?? '',
  reference: j['reference'] as String? ?? '',
  status: switch (j['status'] as String?) {
    'expiring' => CredentialStatus.expiring,
    'pending' => CredentialStatus.pending,
    _ => CredentialStatus.verified,
  },
  checkedOn: j['checked_on'] == null
      ? null
      : DateTime.tryParse(j['checked_on'] as String),
  expiresOn: j['expires_on'] == null
      ? null
      : DateTime.tryParse(j['expires_on'] as String),
);

AuditEntry auditFromJson(Map<String, dynamic> j) => AuditEntry(
  at: parseIst(j['at'] as String),
  action: switch (j['action'] as String?) {
    'edited' => AuditAction.edited,
    'signed' => AuditAction.signed,
    'exported' => AuditAction.exported,
    'break_glass' => AuditAction.breakGlass,
    _ => AuditAction.viewed,
  },
  record: j['record'] as String? ?? '',
  clientName: j['client_name'] as String? ?? '',
  purpose: j['purpose'] as String? ?? '',
  device: 'Mettafy workspace',
  justification: j['justification'] as String?,
);

/// Aggregated counts for Reports.
class ProReport {
  const ProReport({
    required this.completed,
    required this.dnaRate,
    required this.followUpDays,
    required this.signedIn24h,
    required this.series,
    required this.seriesStarts,
  });
  final int completed;
  final int? dnaRate;
  final int? followUpDays;
  final int? signedIn24h;
  final List<double> series;
  final List<DateTime> seriesStarts;
}

/// Client record as the server assembled it for this professional.
class ClientDetail {
  const ClientDetail({
    required this.client,
    required this.canSee,
    this.message,
    this.emergencyUntil,
    this.timeline = const [],
    this.results = const [],
  });
  final ProClient client;
  final bool canSee;
  final String? message;
  final DateTime? emergencyUntil;
  final List<TimelineEvent> timeline;
  final List<ScreeningRecord> results;
}

class ProApi {
  ProApi(this._c);
  final ApiClient _c;

  Future<List<Map<String, dynamic>>> _list(String path) async => [
    for (final j in await _c.get(path) as List) _m(j),
  ];

  Future<Professional> me() async =>
      professionalFromJson(_m(await _c.get('/professional/me')), nextSlot: '');

  Future<List<ProClient>> clients() async => [
    for (final j in await _list('/professional/clients')) clientFromJson(j),
  ];

  Future<ClientDetail> client(String id) async {
    final j = _m(await _c.get('/professional/clients/$id'));
    final access = _m(j['access']);
    final shared = _m(j['shared'] ?? const {});
    return ClientDetail(
      client: clientFromJson(j),
      canSee: access['can_see'] == true,
      message: access['message'] as String?,
      emergencyUntil: parseIstOrNull(access['emergency_until']),
      timeline: timelineFromJson(id, j['timeline'] as List? ?? const []),
      results: screeningFromJson([
        for (final r in (shared['screening_results'] as List? ?? const []))
          {..._m(r), 'client_id': id},
      ]),
    );
  }

  Future<List<ScreeningRecord>> results() async =>
      screeningFromJson(await _c.get('/professional/results') as List);

  Future<void> review(String resultId, String clientId, ReviewStatus s) =>
      _c.put('/professional/results/$resultId/review', {
        'client_id': clientId,
        'status': reviewToApi(s),
      });

  Future<void> breakGlass(String clientId, String reason) => _c.post(
    '/professional/clients/$clientId/break-glass',
    {'reason': reason},
  );

  Future<List<ProAppointment>> appointments() async => [
    for (final j in await _list('/professional/appointments'))
      appointmentFromJson(j),
  ];

  Future<List<EncounterNote>> notes() async => [
    for (final j in await _list('/professional/notes')) noteFromJson(j),
  ];

  Future<EncounterNote> _note(Future<dynamic> f) async =>
      noteFromJson(_m(await f));

  Future<EncounterNote> createNote(String clientId, SessionType type) => _note(
    _c.post('/professional/notes', {
      'client_id': clientId,
      'session_type': sessionTypeToApi(type),
    }),
  );

  Future<EncounterNote> saveSections(
    String id,
    Map<NoteSection, String> sections,
  ) => _note(
    _c.patch('/professional/notes/$id', {
      'sections': {
        for (final e in sections.entries) e.key.name: {'text': e.value},
      },
    }),
  );

  Future<EncounterNote> acceptAi(String id, NoteSection s) => _note(
    _c.post('/professional/notes/$id/ai-draft/accept', {'section': s.name}),
  );

  Future<EncounterNote> dismissAi(String id) =>
      _note(_c.post('/professional/notes/$id/ai-draft/dismiss'));

  Future<EncounterNote> confirmAi(String id, NoteSection s) =>
      _note(_c.post('/professional/notes/$id/confirm', {'section': s.name}));

  Future<EncounterNote> sign(String id) =>
      _note(_c.post('/professional/notes/$id/sign'));

  Future<EncounterNote> addendum(String id, String text) =>
      _note(_c.post('/professional/notes/$id/addenda', {'text': text}));

  Future<List<(String, CarePlan)>> plans() async => [
    for (final j in await _list('/professional/care-plans')) planFromJson(j),
  ];

  Future<(String, CarePlan)> _plan(Future<dynamic> f) async =>
      planFromJson(_m(await f));

  Future<(String, CarePlan)> createPlan(String clientId) =>
      _plan(_c.post('/professional/clients/$clientId/care-plan', {}));

  Future<(String, CarePlan)> patchPlan(String id, Map<String, Object?> body) =>
      _plan(_c.patch('/professional/care-plans/$id', body));

  Future<(String, CarePlan)> addGoal(String id, CareGoal g) => _plan(
    _c.post('/professional/care-plans/$id/goals', {
      'title': g.title,
      'measure': g.measure,
      'progress': g.progress,
    }),
  );

  Future<(String, CarePlan)> removeGoal(String id, String goalId) =>
      _plan(_c.delete('/professional/care-plans/$id/goals/$goalId'));

  Future<(String, CarePlan)> addTask(String id, CareTask t) => _plan(
    _c.post('/professional/care-plans/$id/tasks', {
      'title': t.title,
      'owner': t.owner == TaskOwner.clinician ? 'clinician' : 'client',
      'due': t.due,
      'visible_to_client': t.visibleToClient,
    }),
  );

  Future<(String, CarePlan)> patchTask(
    String id,
    String taskId,
    Map<String, Object?> body,
  ) => _plan(_c.patch('/professional/care-plans/$id/tasks/$taskId', body));

  Future<(String, CarePlan)> removeTask(String id, String taskId) =>
      _plan(_c.delete('/professional/care-plans/$id/tasks/$taskId'));

  Future<List<MessageThread>> threads() async => [
    for (final j in await _list('/professional/threads')) threadFromJson(j),
  ];

  Future<void> send(String clientId, String text) =>
      _c.post('/professional/threads/$clientId', {'text': text});

  Future<void> markRead(String clientId) =>
      _c.post('/professional/threads/$clientId/read');

  Future<AvailabilityState> availability() async =>
      availabilityFromJson(_m(await _c.get('/professional/availability')));

  Future<AvailabilityState> saveAvailability(AvailabilityState s) async =>
      availabilityFromJson(
        _m(await _c.put('/professional/availability', availabilityToJson(s))),
      );

  Future<ProReport> reports(int days) async {
    final j = _m(await _c.get('/professional/reports', query: {'days': days}));
    final series = [for (final s in j['series'] as List? ?? const []) _m(s)];
    return ProReport(
      completed: (j['sessions_completed'] as num?)?.toInt() ?? 0,
      dnaRate: (j['dna_rate_pct'] as num?)?.toInt(),
      followUpDays: (j['follow_up_days'] as num?)?.toInt(),
      signedIn24h: (j['signed_within_24h_pct'] as num?)?.toInt(),
      series: [for (final s in series) (s['completed'] as num).toDouble()],
      seriesStarts: [for (final s in series) parseIst(s['start'] as String)],
    );
  }

  Future<(List<Credential>, Map<String, bool>)> settings() async {
    final j = _m(await _c.get('/professional/settings'));
    return (
      [
        for (final c in j['credentials'] as List? ?? const [])
          credentialFromJson(_m(c)),
      ],
      {
        for (final e in _m(j['prefs'] ?? const {}).entries)
          e.key: e.value == true,
      },
    );
  }

  Future<void> setPref(String key, bool v) =>
      _c.patch('/professional/settings/prefs', {key: v});

  Future<List<AuditEntry>> accessLog() async => [
    for (final j in await _list('/professional/access-log')) auditFromJson(j),
  ];
}

final proApiProvider = Provider<ProApi>(
  (ref) => ProApi(ref.watch(apiClientProvider)),
);
