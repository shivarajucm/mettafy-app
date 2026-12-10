import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/session/app_session.dart';

/// The multimodal assessment engine (`/assessment/pathways`, `/assessment/runs`).
/// The server decides the order, generates every stimulus, applies the rules
/// and scores; the app shows the next step and sends back what happened.
/// See docs/ASSESSMENT_ENGINE.md for the contract.

Map<String, dynamic> _m(Object? o) =>
    (o as Map?)?.cast<String, dynamic>() ?? const {};
List<Map<String, dynamic>> _l(Object? o) => [
  for (final x in (o as List?) ?? const []) _m(x),
];

/// Absolute URL for a path the API returns (stimulus links start with /api).
String apiUrl(String path) {
  if (path.startsWith('http')) return path;
  final root = apiBaseUrl.endsWith('/api')
      ? apiBaseUrl.substring(0, apiBaseUrl.length - 4)
      : apiBaseUrl;
  return '$root$path';
}

@immutable
class PathwayMode {
  const PathwayMode(
    this.mode,
    this.minutes,
    this.required,
    this.optional, {
    this.pro = false,
    this.locked = false,
  });
  final String mode; // quick | standard | comprehensive
  final double minutes;
  final List<String> required;
  final List<String> optional;

  /// Part of Mettafy Pro (In depth); [locked] for free members.
  final bool pro, locked;
}

@immutable
class PathwayTask {
  const PathwayTask(this.j);
  final Map<String, dynamic> j;
  String get key => j['key'] as String;
  String get kind => j['kind'] as String;
  String get title => j['title'] as String;
  String get why => j['why'] as String? ?? '';
  double get minutes => (j['minutes'] as num).toDouble();
  String get modality => j['modality'] as String;
  String get layer => j['layer'] as String;
  List<String> get modes => [for (final m in j['modes'] as List) m as String];
  bool get declinable => j['declinable'] == true;
  bool get conditional => j['conditional'] == true;
}

@immutable
class PathwayStage {
  const PathwayStage(this.key, this.title, this.intro, this.tasks);
  final String key, title, intro;
  final List<PathwayTask> tasks;
}

@immutable
class Pathway {
  const Pathway(this.j);
  final Map<String, dynamic> j;
  String get id => j['id'] as String;
  String get version => j['version'] as String;
  String get status => j['status'] as String;
  String get name => j['name'] as String;
  String get objective => j['objective'] as String;
  String get intendedUse => j['intended_use'] as String;
  String get population => j['population'] as String;
  String get referral => j['referral'] as String;
  String get access => j['access'] as String;
  bool get locked => j['locked'] == true;

  /// Free member, and this pathway or the chosen mode is part of Pro.
  bool lockedIn(String mode) =>
      locked || modes.any((m) => m.mode == mode && m.locked);
  bool get draft => status == 'draft';
  String get defaultMode => j['default_mode'] as String;
  List<String> get measures => [for (final x in j['measures'] as List) '$x'];
  List<String> get preparation => [
    for (final x in j['preparation'] as List) '$x',
  ];
  List<String> get limitations => [
    for (final x in j['limitations'] as List) '$x',
  ];
  List<PathwayMode> get modes => [
    for (final m in _l(j['modes']))
      PathwayMode(
        m['mode'] as String,
        (m['minutes'] as num).toDouble(),
        [for (final x in _m(m['modalities'])['required'] as List) '$x'],
        [for (final x in _m(m['modalities'])['optional'] as List) '$x'],
        pro: m['pro'] == true,
        locked: m['locked'] == true,
      ),
  ];
  List<PathwayStage> get stages => [
    for (final s in _l(j['stages']))
      PathwayStage(
        s['key'] as String,
        s['title'] as String,
        s['intro'] as String? ?? '',
        [for (final t in _l(s['tasks'])) PathwayTask(t)],
      ),
  ];
  PathwayMode mode(String m) =>
      modes.firstWhere((x) => x.mode == m, orElse: () => modes.first);
}

@immutable
class RunTask {
  const RunTask(this.j);
  final Map<String, dynamic> j;
  String get key => j['key'] as String;
  String get kind => j['kind'] as String;
  String get modality => j['modality'] as String;
  String get layer => j['layer'] as String;
  String get stage => j['stage'] as String;
  String? get stageTitle => j['stage_title'] as String?;
  String get status => j['status'] as String;
  String? get reason => j['reason'] as String?;
  int get attempts => (j['attempts'] as num?)?.toInt() ?? 0;
  String? get instrumentId => j['instrument_id'] as String?;
  String get title => j['title'] as String? ?? key;
  String get why => j['why'] as String? ?? '';
  double? get minutes => (j['minutes'] as num?)?.toDouble();
  bool get declinable => j['declinable'] == true;
  bool get retryAvailable => j['retry_available'] == true;
  bool get required => j['required'] == true;
  Map<String, dynamic> get stimulus => _m(j['stimulus']);
  List<String> get qualityIssues => [
    for (final x in (_m(j['quality'])['issues'] as List?) ?? const []) '$x',
  ];
  bool get done =>
      const {'completed', 'skipped', 'unavailable', 'failed'}.contains(status);
}

@immutable
class AssessRun {
  const AssessRun(this.j);
  final Map<String, dynamic> j;
  String get id => j['id'] as String;
  String get pathwayId => _m(j['pathway'])['id'] as String;
  String get pathwayName => _m(j['pathway'])['name'] as String;
  String get mode => j['mode'] as String;
  String get state => j['state'] as String;
  bool get safety => j['safety'] == true;
  bool get assigned => j['assigned'] == true;
  bool get reportReady => j['report_ready'] == true;
  Map<String, dynamic> get consents => _m(j['consents']);
  int get done => (_m(j['progress'])['done'] as num).toInt();
  int get total => (_m(j['progress'])['total'] as num).toInt();
  double get minutesLeft =>
      (_m(j['progress'])['minutes_left'] as num).toDouble();
  List<RunTask> get tasks => [for (final t in _l(j['tasks'])) RunTask(t)];
  RunTask? get next => j['next'] == null ? null : RunTask(_m(j['next']));
  List<String> get processing => [
    for (final x in (j['processing'] as List?) ?? const []) '$x',
  ];
  List<({String key, String title, String intro})> get stages => [
    for (final s in _l(j['stages']))
      (
        key: s['key'] as String,
        title: s['title'] as String,
        intro: s['intro'] as String? ?? '',
      ),
  ];
  DateTime get createdAt => DateTime.parse(j['created_at'] as String);
  DateTime? get completedAt => j['completed_at'] == null
      ? null
      : DateTime.parse(j['completed_at'] as String);
  bool get open => const {
    'created',
    'eligibility_check',
    'consent_pending',
    'ready',
    'in_progress',
    'paused',
  }.contains(state);
  bool get finished =>
      state == 'completed' || state == 'requires_clinical_review';
}

/// A run plus the crisis resources when the step just saved needs them.
@immutable
class RunStep {
  const RunStep(this.run, this.safety);
  final AssessRun run;
  final List<Map<String, dynamic>>? safety;
}

class EngineApi {
  EngineApi(this._api);
  final ApiClient _api;

  Future<List<Pathway>> pathways() async {
    final j = _m(await _api.get('/assessment/pathways'));
    return [for (final p in _l(j['pathways'])) Pathway(p)];
  }

  Future<Pathway> pathway(String id) async =>
      Pathway(_m(await _api.get('/assessment/pathways/$id')));

  Future<List<AssessRun>> runs() async {
    final j = _m(await _api.get('/assessment/runs'));
    return [for (final r in _l(j['runs'])) AssessRun(r)];
  }

  Future<AssessRun> run(String id) async =>
      AssessRun(_m(await _api.get('/assessment/runs/$id')));

  Future<AssessRun> create(String pathwayId, String mode) async {
    final j = _m(
      await _api.post('/assessment/runs', {
        'pathway_id': pathwayId,
        'mode': mode,
      }),
    );
    return AssessRun(_m(j['run']));
  }

  Future<AssessRun> consent(
    String id, {
    required bool audio,
    required bool video,
    required bool keep,
  }) async => AssessRun(
    _m(
      await _api.post('/assessment/runs/$id/consent', {
        'screening_ack': true,
        'processing': true,
        'audio': audio,
        'video': video,
        'keep_recordings': keep,
      }),
    ),
  );

  Future<AssessRun> readiness(
    String id,
    Map<String, String> modalities,
    Map<String, Object> device,
  ) async => AssessRun(
    _m(
      await _api.post('/assessment/runs/$id/readiness', {
        'modalities': modalities,
        'device': device,
      }),
    ),
  );

  RunStep _step(Object? raw) {
    final j = _m(raw);
    final s = j['safety'];
    return RunStep(
      AssessRun(_m(j['run'])),
      s == null ? null : _l(_m(s)['resources']),
    );
  }

  Future<RunStep> start(String id) async =>
      _step(await _api.post('/assessment/runs/$id/start'));
  Future<RunStep> next(String id) async =>
      _step(await _api.get('/assessment/runs/$id/next'));
  Future<AssessRun> pause(String id) async =>
      AssessRun(_m(await _api.post('/assessment/runs/$id/pause')));
  Future<AssessRun> cancel(String id) async =>
      AssessRun(_m(await _api.post('/assessment/runs/$id/cancel')));

  Future<RunStep> events(
    String id,
    String key,
    List<Map<String, Object?>> events, {
    int? attempt,
  }) async => _step(
    await _api.post('/assessment/runs/$id/tasks/$key/events', {
      'events': events,
      'attempt': attempt,
    }),
  );

  Future<RunStep> questionnaire(String id, String key, String resultId) async =>
      _step(
        await _api.post('/assessment/runs/$id/tasks/$key/questionnaire', {
          'result_id': resultId,
        }),
      );

  Future<RunStep> skip(String id, String key, String reason) async => _step(
    await _api.post('/assessment/runs/$id/tasks/$key/skip', {'reason': reason}),
  );

  Future<RunStep> retry(String id, String key) async =>
      _step(await _api.post('/assessment/runs/$id/tasks/$key/retry'));

  Future<RunStep> recording(
    String id,
    String key,
    List<int> bytes, {
    required String filename,
    required double seconds,
  }) async => _step(
    await _api.postFile(
      '/assessment/runs/$id/tasks/$key/recording',
      bytes: bytes,
      filename: filename,
      fields: {'seconds': seconds.toStringAsFixed(1)},
    ),
  );

  /// Account-level permission for a recording purpose (audio / video). The
  /// person turns it on here, explicitly, for the steps they chose.
  Future<void> grantConsent(String purpose) async =>
      _api.put('/consents/$purpose', {'granted': true, 'source': 'assessment'});

  Future<Map<String, dynamic>> report(String id) async =>
      _m(await _api.get('/assessment/runs/$id/report'));

  Future<List<Map<String, dynamic>>> recordings(String id) async =>
      _l(_m(await _api.get('/assessment/runs/$id/recordings'))['recordings']);

  Future<int> deleteRecordings(String id) async =>
      (_m(await _api.delete('/assessment/runs/$id/recordings'))['deleted']
              as num)
          .toInt();
}

final engineApiProvider = Provider<EngineApi>(
  (ref) => EngineApi(ref.watch(apiClientProvider)),
);

String? _who(Ref ref) => ref.watch(sessionProvider.select((s) => s.userId));

final pathwaysProvider = FutureProvider<List<Pathway>>((ref) async {
  _who(ref);
  return ref.watch(engineApiProvider).pathways();
});

final runsProvider = FutureProvider<List<AssessRun>>((ref) async {
  _who(ref);
  return ref.watch(engineApiProvider).runs();
});

final pathwayProvider = FutureProvider.family<Pathway, String>((ref, id) async {
  _who(ref);
  return ref.watch(engineApiProvider).pathway(id);
});

final runReportProvider = FutureProvider.family<Map<String, dynamic>, String>((
  ref,
  id,
) async {
  _who(ref);
  return ref.watch(engineApiProvider).report(id);
});
