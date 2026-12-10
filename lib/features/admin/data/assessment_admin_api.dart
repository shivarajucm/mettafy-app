import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// Talks to `/assessment/admin/...`: pathway versions and clinical
/// governance, the stimulus media library, reviewers, the licensing register
/// and assessment analytics. Every write is audited on the server; only
/// counts and metadata come back, never member data.
class AssessmentAdminApi {
  AssessmentAdminApi(this._api);
  final ApiClient _api;

  static const _base = '/assessment/admin';

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, Object?>? query,
  ]) async =>
      await _api.get('$_base$path', query: query) as Map<String, dynamic>;

  Future<Map<String, dynamic>> _post(String path, [Object? body]) async =>
      await _api.post('$_base$path', body ?? const <String, Object?>{})
          as Map<String, dynamic>;

  // ── Pathways ─────────────────────────────────────────────────────────────
  Future<PathwayList> pathways() async {
    final j = await _get('/pathways');
    return (
      items: [
        for (final p in j['pathways'] as List? ?? const [])
          AdminPathway.fromJson(p as Map<String, dynamic>),
      ],
      gateEnabled: j['gate_enabled'] == true,
      kinds: [for (final k in j['kinds'] as List? ?? const []) '$k'],
    );
  }

  Future<AdminPathway> newPathwayVersion(
    Map<String, dynamic> blueprint,
  ) async =>
      AdminPathway.fromJson(await _post('/pathways', {'blueprint': blueprint}));

  Future<AdminPathway> approvePathway(String rowId, String notes) async =>
      AdminPathway.fromJson(
        await _post('/pathways/$rowId/approve', {'notes': notes}),
      );

  Future<AdminPathway> publishPathway(String rowId) async =>
      AdminPathway.fromJson(await _post('/pathways/$rowId/publish'));

  Future<AdminPathway> retirePathway(String rowId) async =>
      AdminPathway.fromJson(await _post('/pathways/$rowId/retire'));

  // ── Media library ────────────────────────────────────────────────────────
  Future<MediaList> media({String? category, String? status}) async {
    final j = await _get('/media', {'category': category, 'status': status});
    return (
      items: [
        for (final a in j['assets'] as List? ?? const [])
          MediaAsset.fromJson(a as Map<String, dynamic>),
      ],
      categories: [for (final c in j['categories'] as List? ?? const []) '$c'],
      mediaTypes: [for (final c in j['media_types'] as List? ?? const []) '$c'],
      storage: '${j['storage'] ?? ''}',
    );
  }

  Future<MediaAsset> asset(String id) async =>
      MediaAsset.fromJson(await _get('/media/$id'));

  Future<MediaAsset> createAsset(Map<String, Object?> body) async =>
      MediaAsset.fromJson(await _post('/media', body));

  Future<MediaAsset> uploadVersion(
    String id, {
    required List<int> bytes,
    required String filename,
    String notes = '',
  }) async => MediaAsset.fromJson(
    await _api.postFile(
          '$_base/media/$id/versions',
          bytes: bytes,
          filename: filename,
          fields: {'notes': notes},
        )
        as Map<String, dynamic>,
  );

  Future<MediaAsset> clearLicence(String id, String clearedBy) async =>
      MediaAsset.fromJson(
        await _post('/media/$id/licence', {'cleared_by': clearedBy}),
      );

  Future<MediaAsset> assetAction(String id, String action) async =>
      MediaAsset.fromJson(await _post('/media/$id/$action'));

  Future<MediaUsage> usage(String id) async =>
      MediaUsage.fromJson(await _get('/media/$id/usage'));

  // ── Collections ──────────────────────────────────────────────────────────
  Future<List<MediaCollection>> collections() async {
    final j = await _get('/collections');
    return [
      for (final c in j['collections'] as List? ?? const [])
        MediaCollection.fromJson(c as Map<String, dynamic>),
    ];
  }

  Future<void> createCollection({
    required String key,
    required String name,
    required String purpose,
    required List<({String versionId, String role})> items,
  }) => _post('/collections', {
    'key': key,
    'name': name,
    'purpose': purpose,
    'items': [
      for (final i in items)
        {'version_id': i.versionId, if (i.role.isNotEmpty) 'role': i.role},
    ],
  });

  Future<void> publishCollection(String id) =>
      _post('/collections/$id/publish');

  // ── Reviewers ────────────────────────────────────────────────────────────
  Future<List<ClinicalReviewer>> reviewers() async {
    final j = await _get('/reviewers');
    return [
      for (final r in j['reviewers'] as List? ?? const [])
        ClinicalReviewer.fromJson(r as Map<String, dynamic>),
    ];
  }

  Future<void> addReviewer({
    required String userId,
    required String displayName,
    required String qualification,
  }) => _post('/reviewers', {
    'user_id': userId,
    'display_name': displayName,
    'qualification': qualification,
  });

  Future<void> removeReviewer(String id) => _api.delete('$_base/reviewers/$id');

  // ── Register and analytics ───────────────────────────────────────────────
  Future<LicensingRegister> register() async =>
      LicensingRegister.fromJson(await _get('/register'));

  Future<AssessmentAnalytics> analytics(int days) async =>
      AssessmentAnalytics.fromJson(await _get('/analytics', {'days': days}));
}

final assessmentAdminApiProvider = Provider<AssessmentAdminApi>(
  (ref) => AssessmentAdminApi(ref.watch(apiClientProvider)),
);

// ── Models ──────────────────────────────────────────────────────────────────

String _s(Object? v) => v == null ? '' : '$v';
bool _b(Object? v) => v == true;
DateTime? _d(Object? v) => v == null ? null : DateTime.tryParse('$v');
List<String> _ls(Object? v) => [for (final x in v as List? ?? const []) '$x'];
Map<String, dynamic> _m(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : <String, dynamic>{};

typedef PathwayList = ({
  List<AdminPathway> items,
  bool gateEnabled,
  List<String> kinds,
});

class AdminPathway {
  const AdminPathway({
    required this.rowId,
    required this.id,
    required this.version,
    required this.status,
    required this.origin,
    required this.name,
    required this.checksum,
    required this.approvedBy,
    required this.approvedAt,
    required this.clinicalNotes,
    required this.publishedAt,
    required this.minutes,
    required this.access,
    required this.taskCount,
    required this.ruleCount,
    required this.instrumentBlockers,
    required this.blueprint,
  });

  factory AdminPathway.fromJson(Map<String, dynamic> j) => AdminPathway(
    rowId: _s(j['row_id']),
    id: _s(j['id']),
    version: _s(j['version']),
    status: _s(j['status']),
    origin: _s(j['origin']),
    name: _s(j['name']),
    checksum: _s(j['checksum']),
    approvedBy: j['clinical_approved_by'] as String?,
    approvedAt: _d(j['clinical_approved_at']),
    clinicalNotes: _s(j['clinical_notes']),
    publishedAt: _d(j['published_at']),
    minutes: {
      for (final e in _m(j['minutes']).entries)
        e.key: (e.value as num?)?.toDouble() ?? 0,
    },
    access: _s(j['access']),
    taskCount: (j['task_count'] as num?)?.toInt() ?? 0,
    ruleCount: (j['rule_count'] as num?)?.toInt() ?? 0,
    instrumentBlockers: _ls(j['instrument_blockers']),
    blueprint: _m(j['blueprint']),
  );

  final String rowId;
  final String id;
  final String version;
  final String status; // draft | published | retired
  final String origin; // builtin | admin
  final String name;
  final String checksum;
  final String? approvedBy;
  final DateTime? approvedAt;
  final String clinicalNotes;
  final DateTime? publishedAt;
  final Map<String, double> minutes;
  final String access;
  final int taskCount;
  final int ruleCount;
  final List<String> instrumentBlockers;
  final Map<String, dynamic> blueprint;

  bool get approved => approvedAt != null;
}

typedef MediaList = ({
  List<MediaAsset> items,
  List<String> categories,
  List<String> mediaTypes,
  String storage,
});

class MediaVersion {
  const MediaVersion({
    required this.id,
    required this.version,
    required this.contentType,
    required this.size,
    required this.sha256,
    required this.provider,
    required this.notes,
    required this.createdAt,
    required this.preview,
  });

  factory MediaVersion.fromJson(Map<String, dynamic> j) => MediaVersion(
    id: _s(j['id']),
    version: (j['version'] as num?)?.toInt() ?? 0,
    contentType: _s(j['content_type']),
    size: (j['size'] as num?)?.toInt() ?? 0,
    sha256: _s(j['sha256']),
    provider: _s(j['provider']),
    notes: _s(j['notes']),
    createdAt: _d(j['created_at']),
    preview: _s(j['preview']),
  );

  final String id;
  final int version;
  final String contentType;
  final int size;
  final String sha256;
  final String provider;
  final String notes;
  final DateTime? createdAt;

  /// Signed, expiring path (`/api/assessment/media/...`).
  final String preview;

  bool get isImage => contentType.startsWith('image/');
}

class MediaAsset {
  const MediaAsset({
    required this.id,
    required this.key,
    required this.name,
    required this.category,
    required this.mediaType,
    required this.language,
    required this.sourceKind,
    required this.sourceName,
    required this.sourceUrl,
    required this.licenceType,
    required this.commercialUse,
    required this.redistribution,
    required this.derivatives,
    required this.attribution,
    required this.consentReference,
    required this.restrictions,
    required this.status,
    required this.meta,
    required this.licenceClearedBy,
    required this.licenceClearedAt,
    required this.approvedAt,
    required this.blockers,
    required this.versions,
  });

  factory MediaAsset.fromJson(Map<String, dynamic> j) => MediaAsset(
    id: _s(j['id']),
    key: _s(j['key']),
    name: _s(j['name']),
    category: _s(j['category']),
    mediaType: _s(j['media_type']),
    language: j['language'] as String?,
    sourceKind: _s(j['source_kind']),
    sourceName: _s(j['source_name']),
    sourceUrl: _s(j['source_url']),
    licenceType: _s(j['licence_type']),
    commercialUse: _b(j['commercial_use']),
    redistribution: _b(j['redistribution']),
    derivatives: _b(j['derivatives']),
    attribution: _s(j['attribution']),
    consentReference: _s(j['consent_reference']),
    restrictions: _s(j['restrictions']),
    status: _s(j['status']),
    meta: _m(j['meta']),
    licenceClearedBy: j['licence_cleared_by'] as String?,
    licenceClearedAt: _d(j['licence_cleared_at']),
    approvedAt: _d(j['approved_at']),
    blockers: _ls(j['blockers']),
    versions: j['versions'] == null
        ? null
        : [
            for (final v in j['versions'] as List)
              MediaVersion.fromJson(v as Map<String, dynamic>),
          ],
  );

  final String id;
  final String key;
  final String name;
  final String category;
  final String mediaType;
  final String? language;
  final String sourceKind;
  final String sourceName;
  final String sourceUrl;
  final String licenceType;
  final bool commercialUse;
  final bool redistribution;
  final bool derivatives;
  final String attribution;
  final String consentReference;
  final String restrictions;
  final String status; // draft | approved | rejected | retired
  final Map<String, dynamic> meta;
  final String? licenceClearedBy;
  final DateTime? licenceClearedAt;
  final DateTime? approvedAt;
  final List<String> blockers;

  /// Only on the detail call.
  final List<MediaVersion>? versions;
}

class MediaUsage {
  const MediaUsage({required this.byVersion, required this.collections});

  factory MediaUsage.fromJson(Map<String, dynamic> j) => MediaUsage(
    byVersion: [
      for (final r in j['by_version'] as List? ?? const [])
        (
          version: ((r as Map)['version'] as num?)?.toInt() ?? 0,
          timesShown: (r['times_shown'] as num?)?.toInt() ?? 0,
        ),
    ],
    collections: [
      for (final c in j['collections'] as List? ?? const [])
        (
          key: _s((c as Map)['key']),
          version: (c['version'] as num?)?.toInt() ?? 0,
          status: _s(c['status']),
        ),
    ],
  );

  final List<({int version, int timesShown})> byVersion;
  final List<({String key, int version, String status})> collections;
}

class MediaCollection {
  const MediaCollection({
    required this.id,
    required this.key,
    required this.version,
    required this.name,
    required this.purpose,
    required this.status,
    required this.items,
    required this.publishedAt,
  });

  factory MediaCollection.fromJson(Map<String, dynamic> j) => MediaCollection(
    id: _s(j['id']),
    key: _s(j['key']),
    version: (j['version'] as num?)?.toInt() ?? 0,
    name: _s(j['name']),
    purpose: _s(j['purpose']),
    status: _s(j['status']),
    items: (j['items'] as num?)?.toInt() ?? 0,
    publishedAt: _d(j['published_at']),
  );

  final String id;
  final String key;
  final int version;
  final String name;
  final String purpose;
  final String status;
  final int items;
  final DateTime? publishedAt;
}

class ClinicalReviewer {
  const ClinicalReviewer({
    required this.id,
    required this.userId,
    required this.displayName,
    required this.qualification,
    required this.active,
  });

  factory ClinicalReviewer.fromJson(Map<String, dynamic> j) => ClinicalReviewer(
    id: _s(j['id']),
    userId: _s(j['user_id']),
    displayName: _s(j['display_name']),
    qualification: _s(j['qualification']),
    active: _b(j['active']),
  );

  final String id;
  final String userId;
  final String displayName;
  final String qualification;
  final bool active;
}

/// One row of a register section: ordered (label, value) cells plus a
/// status used for the chip.
class RegisterRow {
  const RegisterRow(this.title, this.subtitle, this.cells, this.status);
  final String title;
  final String subtitle;
  final List<String> cells;
  final ({String label, bool ok}) status;
}

class LicensingRegister {
  const LicensingRegister({
    required this.instruments,
    required this.media,
    required this.software,
    required this.models,
    required this.note,
  });

  factory LicensingRegister.fromJson(Map<String, dynamic> j) {
    List<Map<String, dynamic>> rows(String k) => [
      for (final r in j[k] as List? ?? const []) _m(r),
    ];
    return LicensingRegister(
      instruments: [
        for (final r in rows('instruments'))
          RegisterRow(
            _s(r['code']),
            _s(r['holder']),
            [_s(r['commercial']), _s(r['terms'])],
            (
              label: _b(r['cleared']) ? 'Cleared' : 'Not cleared',
              ok: _b(r['cleared']),
            ),
          ),
      ],
      media: [
        for (final r in rows('media'))
          RegisterRow(
            _s(r['key']),
            _s(r['source']),
            [
              _s(r['source_kind']),
              _s(r['licence']),
              _b(r['commercial_use']) ? 'Commercial use' : 'No commercial use',
              _s(r['cleared_by']),
            ],
            (label: _s(r['status']), ok: r['status'] == 'approved'),
          ),
      ],
      software: [
        for (final r in rows('software'))
          RegisterRow(
            _s(r['name']),
            _s(r['purpose']),
            [_s(r['licence'])],
            (label: _s(r['status']), ok: '${r['status']}'.startsWith('in use')),
          ),
      ],
      models: [
        for (final r in rows('models'))
          RegisterRow(
            _s(r['name']),
            _s(r['use']),
            [_s(r['licence'])],
            (label: 'In use', ok: true),
          ),
      ],
      note: _s(j['note']),
    );
  }

  final List<RegisterRow> instruments;
  final List<RegisterRow> media;
  final List<RegisterRow> software;
  final List<RegisterRow> models;
  final String note;
}

class AssessmentAnalytics {
  const AssessmentAnalytics({
    required this.days,
    required this.runsByState,
    required this.completionRate,
    required this.openRuns,
    required this.tasksByKind,
    required this.reasons,
    required this.lowQualityByKind,
    required this.deviceClasses,
    required this.jobs,
  });

  factory AssessmentAnalytics.fromJson(Map<String, dynamic> j) {
    Map<String, int> counts(Object? v) => {
      for (final e in _m(v).entries) e.key: (e.value as num?)?.toInt() ?? 0,
    };
    return AssessmentAnalytics(
      days: (j['days'] as num?)?.toInt() ?? 30,
      runsByState: counts(j['runs_by_state']),
      completionRate: (j['completion_rate'] as num?)?.toDouble(),
      openRuns: (j['drop_off_open_runs'] as num?)?.toInt() ?? 0,
      tasksByKind: {
        for (final e in _m(j['tasks_by_kind']).entries) e.key: counts(e.value),
      },
      reasons: counts(j['skip_and_unavailable_reasons']),
      lowQualityByKind: counts(j['low_quality_by_kind']),
      deviceClasses: counts(j['device_classes']),
      jobs: [
        for (final r in j['jobs'] as List? ?? const [])
          (
            kind: _s((r as Map)['kind']),
            status: _s(r['status']),
            count: (r['count'] as num?)?.toInt() ?? 0,
            avgSeconds: (r['avg_seconds'] as num?)?.toDouble(),
          ),
      ],
    );
  }

  final int days;
  final Map<String, int> runsByState;
  final double? completionRate;
  final int openRuns;
  final Map<String, Map<String, int>> tasksByKind;
  final Map<String, int> reasons;
  final Map<String, int> lowQualityByKind;
  final Map<String, int> deviceClasses;
  final List<({String kind, String status, int count, double? avgSeconds})>
  jobs;
}
