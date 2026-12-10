import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import 'admin_models.dart';

typedef ProfessionalList = ({
  List<AdminProfessional> items,
  Map<String, int> counts,
});
typedef ContentList = ({List<ContentItem> items, Map<String, int> counts});

/// Talks to `/admin` (and the admin routes of billing, assessment, safety,
/// privacy and cold storage) and maps JSON to the admin models. Every route
/// needs an administrator session except [publicFlags], [crisisResources]
/// and [retention]. Responses carry metadata, counts and statuses only;
/// every write is audited on the server.
class AdminApi {
  AdminApi(this._api);
  final ApiClient _api;

  Future<Map<String, dynamic>> _get(
    String path, [
    Map<String, Object?>? query,
  ]) async => await _api.get(path, query: query) as Map<String, dynamic>;

  Future<Map<String, dynamic>> _post(String path, [Object? body]) async =>
      await _api.post(path, body ?? const <String, Object?>{})
          as Map<String, dynamic>;

  // ── Overview and vocabularies ────────────────────────────────────────────
  Future<AdminOverview> overview() async =>
      AdminOverview.fromJson(await _get('/admin/overview'));

  Future<AdminReasons> reasons() async =>
      AdminReasons.fromJson(await _get('/admin/reasons'));

  // ── Users ────────────────────────────────────────────────────────────────
  Future<AdminPageOf<AdminUser>> users({
    String q = '',
    String? role,
    String? status,
    int page = 1,
    int size = 25,
  }) async => AdminPageOf.fromJson(
    await _get('/admin/users', {
      'q': q.trim().isEmpty ? null : q.trim(),
      'role': role,
      'status': status,
      'page': page,
      'size': size,
    }),
    AdminUser.fromJson,
  );

  Future<AdminUserDetail> user(String id) async =>
      AdminUserDetail.fromJson(await _get('/admin/users/$id'));

  Future<AdminUserDetail> suspend(String id, String reason) async =>
      AdminUserDetail.fromJson(
        await _post('/admin/users/$id/suspend', {'reason': reason}),
      );

  Future<AdminUserDetail> reactivate(String id, String reason) async =>
      AdminUserDetail.fromJson(
        await _post('/admin/users/$id/reactivate', {'reason': reason}),
      );

  // ── Professionals ────────────────────────────────────────────────────────
  Future<ProfessionalList> professionals() async {
    final j = await _get('/admin/professionals');
    return (
      items: [
        for (final p in j['items'] as List)
          AdminProfessional.fromJson(p as Map<String, dynamic>),
      ],
      counts: _counts(j['counts']),
    );
  }

  Future<AdminProfessional> professional(String id) async =>
      AdminProfessional.fromJson(await _get('/admin/professionals/$id'));

  Future<AdminProfessional> approve(String id, {DateTime? verifiedOn}) async =>
      AdminProfessional.fromJson(
        await _post('/admin/professionals/$id/approve', {
          if (verifiedOn != null)
            'verified_on': verifiedOn.toIso8601String().substring(0, 10),
        }),
      );

  Future<AdminProfessional> reject(String id, String reason) async =>
      AdminProfessional.fromJson(
        await _post('/admin/professionals/$id/reject', {'reason': reason}),
      );

  // ── Content review (wellness activities) ─────────────────────────────────
  Future<ContentList> content() async {
    final j = await _get('/admin/content');
    return (
      items: [
        for (final c in j['items'] as List)
          ContentItem.fromJson(c as Map<String, dynamic>),
      ],
      counts: _counts(j['counts']),
    );
  }

  Future<ContentItem> contentItem(String slug) async =>
      ContentItem.fromJson(await _get('/admin/content/$slug'));

  /// submit | approve | request_changes | publish | retire | reopen
  Future<ContentItem> contentAction(
    String slug,
    String action, {
    String? reason,
  }) async => ContentItem.fromJson(
    await _post('/admin/content/$slug/$action', {'reason': ?reason}),
  );

  // ── Safety ───────────────────────────────────────────────────────────────
  Future<AdminPageOf<SafetyEvent>> safety({
    String? status,
    int page = 1,
    int size = 100,
  }) async => AdminPageOf.fromJson(
    await _get('/admin/safety', {'status': status, 'page': page, 'size': size}),
    SafetyEvent.fromJson,
  );

  /// status: in_review | reviewed | handed_off. Outcome is a category.
  Future<void> reviewSafety(
    String id, {
    required String status,
    String? outcome,
  }) => _post('/admin/safety/$id/review', {
    'status': status,
    'outcome': ?outcome,
  });

  // ── Audit ────────────────────────────────────────────────────────────────
  Future<AdminPageOf<AuditEntry>> audit({
    String? action,
    String? actor,
    DateTime? since,
    DateTime? until,
    int page = 1,
    int size = 50,
  }) async => AdminPageOf.fromJson(
    await _get('/admin/audit', {
      'action': action,
      'actor': (actor ?? '').trim().isEmpty ? null : actor!.trim(),
      'since': since?.toIso8601String().substring(0, 10),
      'until': until?.toIso8601String().substring(0, 10),
      'page': page,
      'size': size,
    }),
    AuditEntry.fromJson,
  );

  Future<AuditVerify> verifyAudit() async =>
      AuditVerify.fromJson(await _get('/admin/audit/verify'));

  // ── Analytics ────────────────────────────────────────────────────────────
  Future<AdminAnalytics> analytics(int weeks) async =>
      AdminAnalytics.fromJson(await _get('/admin/analytics', {'weeks': weeks}));

  // ── Privacy operations ───────────────────────────────────────────────────
  Future<PrivacyOps> privacy() async =>
      PrivacyOps.fromJson(await _get('/admin/privacy'));

  /// Runs the deletion purge (or a dry run). Returns the counts.
  Future<Map<String, dynamic>> purge({bool dryRun = false}) =>
      _post('/admin/privacy/purge', {'dry_run': dryRun});

  // ── Feature flags ────────────────────────────────────────────────────────
  Future<List<FeatureFlag>> flags() async => [
    for (final f in await _api.get('/admin/settings/flags') as List)
      FeatureFlag.fromJson(f as Map<String, dynamic>),
  ];

  Future<List<FeatureFlag>> setFlag(String key, bool enabled) async => [
    for (final f
        in await _api.put('/admin/settings/flags/$key', {'enabled': enabled})
            as List)
      FeatureFlag.fromJson(f as Map<String, dynamic>),
  ];

  /// Flags any signed-in account can read (companion, capture, booking).
  Future<Map<String, bool>> publicFlags() async => {
    for (final e in (await _get('/admin/flags/public')).entries)
      e.key: e.value == true,
  };

  // ── Assessment instruments ───────────────────────────────────────────────
  Future<InstrumentRegistry> instruments() async {
    final j = await _get('/assessment/admin/instruments');
    return (
      gateEnabled: j['gate_enabled'] == true,
      items: [
        for (final i in j['instruments'] as List? ?? const [])
          AdminInstrument.fromJson(i as Map<String, dynamic>),
      ],
    );
  }

  // ── Billing ──────────────────────────────────────────────────────────────
  /// Pro prices, including plans that are switched off.
  Future<List<AdminProPlan>> proPlans() async => [
    for (final p
        in (await _get('/billing/admin/settings'))['plans'] as List? ??
            const [])
      AdminProPlan.fromJson(p as Map<String, dynamic>),
  ];

  /// Payment orders, newest first. Abandoned checkouts only with
  /// `status: 'created'`.
  Future<OrderList> orders({String? status, String q = '', int limit = 100}) =>
      _orders('/billing/admin/orders', {
        'status': status,
        'q': q.trim().isEmpty ? null : q.trim(),
        'limit': limit,
      });

  Future<OrderList> refunds({String q = '', int limit = 100}) => _orders(
    '/billing/admin/refunds',
    {'q': q.trim().isEmpty ? null : q.trim(), 'limit': limit},
  );

  Future<OrderList> _orders(String path, Map<String, Object?> query) async {
    final j = await _get(path, query);
    return (
      items: [
        for (final o in j['items'] as List? ?? const [])
          AdminOrder.fromJson(o as Map<String, dynamic>),
      ],
      counts: _counts(j['counts']),
      paymentMode: j['payment_mode'] as String? ?? 'demo',
    );
  }

  // ── Crisis resources and retention (read-only, from the server) ──────────
  Future<List<CrisisResource>> crisisResources() async => [
    for (final r
        in (await _get('/safety/resources'))['resources'] as List? ?? const [])
      CrisisResource.fromJson(r as Map<String, dynamic>),
  ];

  Future<List<RetentionRule>> retention() async => [
    for (final r
        in (await _get('/privacy/retention'))['rules'] as List? ?? const [])
      RetentionRule.fromJson(r as Map<String, dynamic>),
  ];

  // ── Cold storage (deleted accounts) ──────────────────────────────────────
  /// Newest first. `email` must match exactly (case-insensitive).
  Future<List<ColdArchive>> archives({
    String email = '',
    int limit = 50,
  }) async => [
    for (final a
        in (await _get('/admin/archives', {
                  'email': email.trim().isEmpty ? null : email.trim(),
                  'limit': limit,
                }))['items']
                as List? ??
            const [])
      ColdArchive.fromJson(a as Map<String, dynamic>),
  ];

  /// Puts the account back. Returns `user_id`, `rows` and `skipped`.
  Future<Map<String, dynamic>> restoreArchive(String id) =>
      _post('/admin/archives/$id/restore');

  /// Permanent. `reason` is at least 10 characters.
  Future<void> eraseArchive(String id, String reason) =>
      _api.post('/admin/archives/$id/erase', {'reason': reason});

  static Map<String, int> _counts(Object? v) => {
    for (final e in (v as Map? ?? const {}).entries) '${e.key}': e.value as int,
  };
}

final adminApiProvider = Provider<AdminApi>(
  (ref) => AdminApi(ref.watch(apiClientProvider)),
);
