import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'admin_api.dart';
import 'admin_models.dart';

/// Riverpod state for the administrator workspace. Screens only read these
/// providers, and every list comes from the API: the console shows no
/// sample data.

// ── Generic building blocks ────────────────────────────────────────────────

/// A single UI value (selection, filter, tab, query).
class AdminValue<T> extends Notifier<T> {
  AdminValue(this._initial);
  final T _initial;

  @override
  T build() => _initial;

  void set(T value) => state = value;
}

/// Per-item boolean checklists (review checklists).
class AdminChecks extends Notifier<Map<String, List<bool>>> {
  AdminChecks(this._seed);
  final Map<String, List<bool>> _seed;

  @override
  Map<String, List<bool>> build() => {
    for (final e in _seed.entries) e.key: List.of(e.value),
  };

  void toggle(String id, int index, {int length = 0}) {
    final list = List.of(
      state[id] ?? List<bool>.filled(length, false, growable: true),
    );
    if (index >= list.length) return;
    list[index] = !list[index];
    state = {...state, id: list};
  }
}

NotifierProvider<AdminValue<T>, T> _value<T>(T initial) =>
    NotifierProvider<AdminValue<T>, T>(() => AdminValue<T>(initial));

NotifierProvider<AdminChecks, Map<String, List<bool>>> _checks(
  Map<String, List<bool>> seed,
) => NotifierProvider<AdminChecks, Map<String, List<bool>>>(
  () => AdminChecks(seed),
);

// ── Overview and shared vocabularies ──────────────────────────────────────

final adminOverviewProvider = FutureProvider<AdminOverview>(
  (ref) => ref.watch(adminApiProvider).overview(),
);

/// Reason categories for every admin action (never free text).
final adminReasonsProvider = FutureProvider<AdminReasons>(
  (ref) => ref.watch(adminApiProvider).reasons(),
);

// ── Clinical content (wellness activities in review) ───────────────────────

/// Filter chips on the content library, in canvas order.
enum ContentFilter {
  needsAction('Needs action'),
  draft('Draft'),
  inReview('In clinical review'),
  approved('Approved'),
  published('Published'),
  retired('Retired');

  const ContentFilter(this.label);
  final String label;

  bool matches(ReviewStatus s) => switch (this) {
    needsAction => s == ReviewStatus.inReview || s == ReviewStatus.approved,
    draft => s == ReviewStatus.draft,
    inReview => s == ReviewStatus.inReview,
    approved => s == ReviewStatus.approved,
    published => s == ReviewStatus.published,
    retired => s == ReviewStatus.retired,
  };
}

/// Every activity in every review state. Shared by the content review
/// queue and the wellness library.
final contentItemsProvider = FutureProvider<ContentList>(
  (ref) => ref.watch(adminApiProvider).content(),
);

/// Full copy of one activity for the review panel.
final contentDetailProvider = FutureProvider.family<ContentItem, String>(
  (ref, slug) => ref.watch(adminApiProvider).contentItem(slug),
);

/// The §5.5 review checklist ticked locally by the reviewer before
/// approving; the approval itself is recorded on the server.
const contentChecklist = [
  'Owner, evidence note, language and audience are filled in',
  'Contraindications are listed, or “none” is a deliberate choice',
  'Stop instructions cover pain, dizziness, breathlessness and distress',
  'No breath holds, fasting or strenuous movement offered as generic help',
  'A chair-based or eyes-open alternative exists',
];

final contentChecksProvider = _checks(const {});
final contentSelectedProvider = _value<String?>(null);
final contentFilterProvider = _value<ContentFilter?>(ContentFilter.needsAction);
final contentQueryProvider = _value<String>('');
final contentPublishNowProvider = _value<bool>(true);

final visibleContentProvider = Provider<List<ContentItem>>((ref) {
  final items = ref.watch(contentItemsProvider).value?.items ?? const [];
  final f = ref.watch(contentFilterProvider);
  final q = ref.watch(contentQueryProvider).trim().toLowerCase();
  return [
    for (final i in items)
      if ((f == null || f.matches(i.status)) &&
          (q.isEmpty || i.title.toLowerCase().contains(q)))
        i,
  ];
});

// ── Users ──────────────────────────────────────────────────────────────────

enum UserFilter {
  all('All', null, null),
  members('Members', 'consumer', null),
  professionals('Professionals', 'professional', null),
  suspended('Suspended', null, 'suspended'),
  deletion('Pending deletion', null, 'pending_deletion');

  const UserFilter(this.label, this.role, this.status);
  final String label;
  final String? role;
  final String? status;
}

final userSelectedProvider = _value<String?>(null);
final userFilterProvider = _value<UserFilter>(UserFilter.all);
final userQueryProvider = _value<String>('');
final userPageProvider = _value<int>(1);

const usersPageSize = 25;

final usersProvider = FutureProvider<AdminPageOf<AdminUser>>((ref) {
  final f = ref.watch(userFilterProvider);
  return ref
      .watch(adminApiProvider)
      .users(
        q: ref.watch(userQueryProvider),
        role: f.role,
        status: f.status,
        page: ref.watch(userPageProvider),
        size: usersPageSize,
      );
});

/// Account detail. Opening it is written to the audit log.
final userDetailProvider = FutureProvider.family<AdminUserDetail, String>(
  (ref, id) => ref.watch(adminApiProvider).user(id),
);

// ── Professionals ──────────────────────────────────────────────────────────

final professionalsProvider = FutureProvider<ProfessionalList>(
  (ref) => ref.watch(adminApiProvider).professionals(),
);
final professionalDetailProvider =
    FutureProvider.family<AdminProfessional, String>(
      (ref, id) => ref.watch(adminApiProvider).professional(id),
    );

/// Local document checklist the reviewer ticks before verifying.
const professionalChecklist = [
  'Registration number matches the council register',
  'Qualification documents are legible and match the name',
  'Scope of practice matches the profile type',
  'Two-step sign-in is on for the account',
];

final professionalChecksProvider = _checks(const {});
final professionalSelectedProvider = _value<String?>(null);

/// 0 = verification queue, 1 = all professionals.
final professionalTabProvider = _value<int>(0);

final visibleProfessionalsProvider = Provider<List<AdminProfessional>>((ref) {
  final tab = ref.watch(professionalTabProvider);
  final all = ref.watch(professionalsProvider).value?.items ?? const [];
  if (tab == 1) return all;
  return [
    for (final p in all)
      if (p.status == CredentialStatus.pending) p,
  ];
});

// ── Instruments (registry and release status) ─────────────────────────────

/// Release states for the registry filter.
enum InstrumentFilter {
  offered('Offered now'),
  blocked('Not cleared for release'),
  locked('After a first consultation');

  const InstrumentFilter(this.label);
  final String label;

  bool matches(AdminInstrument i) => switch (this) {
    offered => i.offered,
    blocked => !i.ready,
    locked => i.locked,
  };
}

final instrumentsProvider = FutureProvider<InstrumentRegistry>(
  (ref) => ref.watch(adminApiProvider).instruments(),
);
final instrumentSelectedProvider = _value<String?>(null);
final instrumentFilterProvider = _value<InstrumentFilter?>(null);

final visibleInstrumentsProvider = Provider<List<AdminInstrument>>((ref) {
  final f = ref.watch(instrumentFilterProvider);
  return [
    for (final i in ref.watch(instrumentsProvider).value?.items ?? const [])
      if (f == null || f.matches(i)) i,
  ];
});

// ── Wellness library (same activities as content review) ──────────────────

final wellnessSelectedProvider = _value<String?>(null);
final wellnessCategoryProvider = _value<String?>(null);
final wellnessQueryProvider = _value<String>('');

final visibleWellnessProvider = Provider<List<ContentItem>>((ref) {
  final cat = ref.watch(wellnessCategoryProvider);
  final q = ref.watch(wellnessQueryProvider).trim().toLowerCase();
  return [
    for (final w in ref.watch(contentItemsProvider).value?.items ?? const [])
      if ((cat == null || w.category == cat) &&
          (q.isEmpty || w.title.toLowerCase().contains(q)))
        w,
  ];
});

// ── Safety events ──────────────────────────────────────────────────────────

/// The most recent 100 events; filtered and counted on the device.
final safetyEventsProvider = FutureProvider<List<SafetyEvent>>(
  (ref) async => (await ref.watch(adminApiProvider).safety()).items,
);
final safetySelectedProvider = _value<String?>(null);
final safetyFilterProvider = _value<SafetyReview?>(SafetyReview.needsReview);

final visibleSafetyProvider = Provider<List<SafetyEvent>>((ref) {
  final f = ref.watch(safetyFilterProvider);
  return [
    for (final e in ref.watch(safetyEventsProvider).value ?? const [])
      if (f == null || e.review == f) e,
  ];
});

// ── Subscriptions and payments ─────────────────────────────────────────────

/// Pro prices as set in Settings → Plans & pricing (inactive ones too).
final adminProPlansProvider = FutureProvider<List<AdminProPlan>>(
  (ref) => ref.watch(adminApiProvider).proPlans(),
);
final planSelectedProvider = _value<String?>(null);

/// 0 = payments, 1 = refunds.
final paymentsTabProvider = _value<int>(0);

/// Status filter on the payments tab (null = everything but abandoned
/// checkouts).
final paymentStatusProvider = _value<String?>(null);

/// Receipt, Razorpay id or member email.
final paymentQueryProvider = _value<String>('');
final paymentSelectedProvider = _value<String?>(null);

final adminOrdersProvider = FutureProvider<OrderList>(
  (ref) => ref
      .watch(adminApiProvider)
      .orders(
        status: ref.watch(paymentStatusProvider),
        q: ref.watch(paymentQueryProvider),
      ),
);

final adminRefundsProvider = FutureProvider<OrderList>(
  (ref) =>
      ref.watch(adminApiProvider).refunds(q: ref.watch(paymentQueryProvider)),
);

// ── Analytics ──────────────────────────────────────────────────────────────

enum AnalyticsRange {
  month('4 weeks', 4),
  quarter('13 weeks', 13),
  half('26 weeks', 26);

  const AnalyticsRange(this.label, this.weeks);
  final String label;
  final int weeks;
}

final analyticsRangeProvider = _value<AnalyticsRange>(AnalyticsRange.month);

final analyticsProvider = FutureProvider<AdminAnalytics>(
  (ref) => ref
      .watch(adminApiProvider)
      .analytics(ref.watch(analyticsRangeProvider).weeks),
);

/// Groups smaller than this are never reported (k-anonymity floor).
const reportingThreshold = 20;

// ── Audit ──────────────────────────────────────────────────────────────────

enum AuditRange {
  today('Today', 0),
  week('Last 7 days', 6),
  month('Last 30 days', 29),
  year('Last 12 months', 364);

  const AuditRange(this.label, this.days);
  final String label;
  final int days;
}

final auditSelectedProvider = _value<int?>(null);
final auditCategoryProvider = _value<AuditCategory?>(null);

/// Person filter: an email fragment, an account id or a role.
final auditQueryProvider = _value<String>('');
final auditRangeProvider = _value<AuditRange>(AuditRange.week);
final auditPageProvider = _value<int>(1);

const auditPageSize = 50;

final auditProvider = FutureProvider<AdminPageOf<AuditEntry>>((ref) {
  final range = ref.watch(auditRangeProvider);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  return ref
      .watch(adminApiProvider)
      .audit(
        action: ref.watch(auditCategoryProvider)?.actionPrefix,
        actor: ref.watch(auditQueryProvider),
        since: today.subtract(Duration(days: range.days)),
        page: ref.watch(auditPageProvider),
        size: auditPageSize,
      );
});

/// Re-computes every hash on the server. Runs when the audit page opens
/// and again on "Verify chain".
final auditVerifyProvider = FutureProvider<AuditVerify>(
  (ref) => ref.watch(adminApiProvider).verifyAudit(),
);

// ── Settings ───────────────────────────────────────────────────────────────

/// 0 = features, 1 = crisis resources, 2 = data retention,
/// 3 = deleted accounts, 4 = plans and pricing.
final settingsTabProvider = _value<int>(0);

final featureFlagsProvider = FutureProvider<List<FeatureFlag>>(
  (ref) => ref.watch(adminApiProvider).flags(),
);

final privacyOpsProvider = FutureProvider<PrivacyOps>(
  (ref) => ref.watch(adminApiProvider).privacy(),
);

final crisisResourcesProvider = FutureProvider<List<CrisisResource>>(
  (ref) => ref.watch(adminApiProvider).crisisResources(),
);
final retentionProvider = FutureProvider<List<RetentionRule>>(
  (ref) => ref.watch(adminApiProvider).retention(),
);

/// Exact email to look up in cold storage ('' = the most recent).
final archiveQueryProvider = _value<String>('');
final archivesProvider = FutureProvider<List<ColdArchive>>(
  (ref) => ref
      .watch(adminApiProvider)
      .archives(email: ref.watch(archiveQueryProvider)),
);

// ── Actions ────────────────────────────────────────────────────────────────

/// Writes. Each one calls the API (which audits it) and refreshes the
/// providers that show the result. Errors surface as [ApiException]s with a
/// message that is safe to show.
class AdminActions {
  AdminActions(this._ref);
  final Ref _ref;

  AdminApi get _api => _ref.read(adminApiProvider);

  void _afterUser(String id) {
    _ref.invalidate(userDetailProvider(id));
    _ref.invalidate(usersProvider);
    _ref.invalidate(adminOverviewProvider);
  }

  Future<void> suspend(String id, String reason) async {
    await _api.suspend(id, reason);
    _afterUser(id);
  }

  Future<void> reactivate(String id, String reason) async {
    await _api.reactivate(id, reason);
    _afterUser(id);
  }

  void _afterPro(String id) {
    _ref.invalidate(professionalDetailProvider(id));
    _ref.invalidate(professionalsProvider);
    _ref.invalidate(adminOverviewProvider);
  }

  Future<void> approve(String id, {DateTime? verifiedOn}) async {
    await _api.approve(id, verifiedOn: verifiedOn);
    _afterPro(id);
  }

  Future<void> reject(String id, String reason) async {
    await _api.reject(id, reason);
    _afterPro(id);
  }

  Future<ContentItem> content(
    String slug,
    String action, {
    String? reason,
  }) async {
    final item = await _api.contentAction(slug, action, reason: reason);
    _ref.invalidate(contentDetailProvider(slug));
    _ref.invalidate(contentItemsProvider);
    _ref.invalidate(adminOverviewProvider);
    return item;
  }

  Future<void> reviewSafety(
    String id, {
    required String status,
    String? outcome,
  }) async {
    await _api.reviewSafety(id, status: status, outcome: outcome);
    _ref.invalidate(safetyEventsProvider);
    _ref.invalidate(adminOverviewProvider);
  }

  Future<void> setFlag(String key, bool enabled) async {
    await _api.setFlag(key, enabled);
    _ref.invalidate(featureFlagsProvider);
  }

  Future<Map<String, dynamic>> purge({bool dryRun = false}) async {
    final out = await _api.purge(dryRun: dryRun);
    _ref.invalidate(privacyOpsProvider);
    if (!dryRun) _ref.invalidate(adminOverviewProvider);
    return out;
  }

  Future<Map<String, dynamic>> restoreArchive(String id) async {
    final out = await _api.restoreArchive(id);
    _ref.invalidate(archivesProvider);
    _ref.invalidate(usersProvider);
    _ref.invalidate(adminOverviewProvider);
    return out;
  }

  Future<void> eraseArchive(String id, String reason) async {
    await _api.eraseArchive(id, reason);
    _ref.invalidate(archivesProvider);
  }
}

final adminActionsProvider = Provider<AdminActions>(AdminActions.new);
