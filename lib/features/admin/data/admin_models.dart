/// Models for the administrator and clinical governance workspace
/// (blueprint §11.2). Admin models never carry the body of a clinical note,
/// a check-in, a conversation, a capture or a message: only metadata,
/// counts, statuses and audit facts. Every model parses API JSON with
/// `fromJson`; the console shows no sample data.
library;

import 'package:intl/intl.dart';

// ── Formatting helpers ─────────────────────────────────────────────────────

DateTime? adminParseDate(Object? v) =>
    v is String ? DateTime.tryParse(v)?.toLocal() : null;

String adminDate(DateTime? d) =>
    d == null ? '—' : DateFormat('d MMM y').format(d);

String adminDateTime(DateTime? d) =>
    d == null ? '—' : DateFormat('d MMM, HH:mm').format(d);

/// "Just now", "40 min ago", "5 h ago", "3 days ago", then the date.
String adminAgo(DateTime? d, {DateTime? now}) {
  if (d == null) return 'Never';
  final diff = (now ?? DateTime.now()).difference(d);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} h ago';
  if (diff.inDays < 14) {
    return '${diff.inDays} ${diff.inDays == 1 ? 'day' : 'days'} ago';
  }
  return adminDate(d);
}

/// `handed_to_crisis_line` → "Handed to crisis line".
String adminHumanise(String key) {
  final s = key.replaceAll('_', ' ').replaceAll('.', ' ').trim();
  if (s.isEmpty) return s;
  return s[0].toUpperCase() + s.substring(1);
}

List<String> _strings(Object? v) => [
  for (final x in (v as List? ?? const [])) '$x',
];

/// One page of a paged `/admin` list.
class AdminPageOf<T> {
  const AdminPageOf({
    required this.items,
    required this.total,
    required this.page,
    required this.size,
    required this.pages,
  });

  final List<T> items;
  final int total;
  final int page;
  final int size;
  final int pages;

  factory AdminPageOf.fromJson(
    Map<String, dynamic> j,
    T Function(Map<String, dynamic>) item,
  ) => AdminPageOf(
    items: [
      for (final x in j['items'] as List) item(x as Map<String, dynamic>),
    ],
    total: j['total'] as int,
    page: j['page'] as int,
    size: j['size'] as int,
    pages: j['pages'] as int,
  );
}

/// A reason category. Admin actions take one of these, never free text.
class ReasonOption {
  const ReasonOption(this.key, this.label);
  final String key;
  final String label;

  factory ReasonOption.fromJson(Map<String, dynamic> j) =>
      ReasonOption(j['key'] as String, j['label'] as String);
}

class AdminReasons {
  const AdminReasons({
    required this.suspend,
    required this.reactivate,
    required this.reject,
    required this.content,
    required this.safety,
  });

  final List<ReasonOption> suspend;
  final List<ReasonOption> reactivate;
  final List<ReasonOption> reject;
  final List<ReasonOption> content;
  final List<ReasonOption> safety;

  static List<ReasonOption> _list(Object? v) => [
    for (final x in (v as List? ?? const []))
      ReasonOption.fromJson(x as Map<String, dynamic>),
  ];

  factory AdminReasons.fromJson(Map<String, dynamic> j) => AdminReasons(
    suspend: _list(j['suspend']),
    reactivate: _list(j['reactivate']),
    reject: _list(j['reject']),
    content: _list(j['content_review']),
    safety: _list(j['safety']),
  );

  String label(List<ReasonOption> from, String? key) {
    if (key == null) return '—';
    for (final r in from) {
      if (r.key == key) return r.label;
    }
    return adminHumanise(key);
  }
}

// ── Review workflow (content and wellness library) ────────────────────

enum ReviewStatus {
  draft('Draft'),
  inReview('In clinical review'),
  approved('Approved'),
  published('Published'),
  retired('Retired');

  const ReviewStatus(this.label);
  final String label;
}

extension ReviewStatusApi on ReviewStatus {
  /// The key the API uses.
  String get apiKey => switch (this) {
    ReviewStatus.inReview => 'in_review',
    _ => name,
  };

  static ReviewStatus fromApi(String s) => switch (s) {
    'in_review' => ReviewStatus.inReview,
    'approved' => ReviewStatus.approved,
    'published' => ReviewStatus.published,
    'retired' => ReviewStatus.retired,
    _ => ReviewStatus.draft,
  };
}

/// A wellness activity in the review workflow, with the §5.5 metadata.
/// Its copy is the platform's own content, not member data. Used by both
/// the content review queue and the wellness library.
class ContentItem {
  const ContentItem({
    required this.id,
    required this.title,
    required this.category,
    required this.formats,
    required this.minutes,
    required this.intensity,
    required this.level,
    required this.status,
    required this.version,
    required this.language,
    required this.audience,
    required this.owner,
    required this.instructor,
    required this.reviewer,
    required this.reviewedAt,
    required this.reviewDate,
    required this.updated,
    required this.captions,
    required this.chairFriendly,
    required this.contraindications,
    required this.alternatives,
    required this.stopInstructions,
    required this.feedbackWorse,
    required this.feedbackTotal,
    this.description,
    this.why,
    this.steps = const [],
    this.stopIf,
    this.needs,
    this.evidence,
  });

  /// The activity slug.
  final String id;
  final String title;
  final String category;
  final List<String> formats;
  final int minutes;
  final String intensity;
  final String level;
  final ReviewStatus status;
  final int version;
  final String language;
  final String audience;
  final String owner;
  final String instructor;

  /// Null until a named reviewer approves this version.
  final String? reviewer;
  final DateTime? reviewedAt;
  final DateTime? reviewDate;
  final DateTime? updated;
  final bool captions;
  final bool chairFriendly;
  final List<String> contraindications;
  final List<String> alternatives;
  final bool stopInstructions;

  /// "Uncomfortable" or "made me feel worse" ratings in the last 30 days.
  final int feedbackWorse;
  final int feedbackTotal;

  // Detail only (GET /admin/content/{slug}).
  final String? description;
  final String? why;
  final List<String> steps;
  final String? stopIf;
  final String? needs;
  final String? evidence;

  bool get hasDetail => description != null;
  String get categoryLabel => adminHumanise(category);
  String get format =>
      formats.isEmpty ? 'Text' : formats.map(adminHumanise).join(' · ');

  factory ContentItem.fromJson(Map<String, dynamic> j) => ContentItem(
    id: j['id'] as String,
    title: j['title'] as String,
    category: j['category'] as String? ?? '',
    formats: _strings(j['formats']),
    minutes: j['minutes'] as int? ?? 0,
    intensity: adminHumanise(j['intensity'] as String? ?? 'low'),
    level: j['level'] as String? ?? '',
    status: ReviewStatusApi.fromApi(j['status'] as String),
    version: j['version'] as int? ?? 1,
    language: (j['language'] as String? ?? 'en').toUpperCase(),
    audience: adminHumanise(j['audience'] as String? ?? ''),
    owner: j['owner'] as String? ?? '',
    instructor: j['instructor'] as String? ?? '',
    reviewer: j['reviewed_by'] as String?,
    reviewedAt: adminParseDate(j['reviewed_at']),
    reviewDate: adminParseDate(j['review_date']),
    updated: adminParseDate(j['updated']),
    captions: j['captions'] as bool? ?? false,
    chairFriendly: j['chair_friendly'] as bool? ?? false,
    contraindications: _strings(j['contraindications']),
    alternatives: _strings(j['alternatives']),
    stopInstructions: j['has_stop_instructions'] as bool? ?? false,
    feedbackWorse: j['feedback_worse'] as int? ?? 0,
    feedbackTotal: j['feedback_total'] as int? ?? 0,
    description: j['description'] as String?,
    why: j['reason'] as String?,
    steps: _strings(j['steps']),
    stopIf: j['stop_if'] as String?,
    needs: j['needs'] as String?,
    evidence: j['evidence_note'] as String?,
  );
}

// ── Users ──────────────────────────────────────────────────────────────────

enum AccountStatus {
  active('Active'),
  locked('Locked'),
  suspended('Suspended'),
  pendingDeletion('Pending deletion');

  const AccountStatus(this.label);
  final String label;

  String get apiKey => this == pendingDeletion ? 'pending_deletion' : name;

  static AccountStatus fromApi(String s) => switch (s) {
    'locked' => locked,
    'suspended' => suspended,
    'pending_deletion' => pendingDeletion,
    _ => active,
  };
}

enum AdminRole {
  consumer('Member'),
  professional('Professional'),
  admin('Administrator');

  const AdminRole(this.label);
  final String label;

  static AdminRole fromApi(String s) =>
      values.firstWhere((r) => r.name == s, orElse: () => consumer);
}

/// Account-level view of a person. No clinical data: no scores, check-ins,
/// notes or conversations.
class AdminUser {
  const AdminUser({
    required this.id,
    required this.name,
    required this.initials,
    required this.emailMasked,
    required this.role,
    required this.status,
    required this.joined,
    required this.lastSignIn,
    required this.mfa,
    required this.onboarded,
  });

  final String id;
  final String name;
  final String initials;

  /// Masked for lists; the full address is only in the audited detail view.
  final String emailMasked;
  final AdminRole role;
  final AccountStatus status;
  final DateTime? joined;
  final DateTime? lastSignIn;
  final bool mfa;
  final bool onboarded;

  /// Short account reference for display.
  String get ref => 'U-${id.substring(0, 6).toUpperCase()}';

  factory AdminUser.fromJson(Map<String, dynamic> j) => AdminUser(
    id: j['id'] as String,
    name: (j['name'] as String?)?.trim().isNotEmpty == true
        ? j['name'] as String
        : 'Unnamed',
    initials: j['initials'] as String? ?? '?',
    emailMasked: j['email_masked'] as String? ?? '',
    role: AdminRole.fromApi(j['role'] as String),
    status: AccountStatus.fromApi(j['status'] as String),
    joined: adminParseDate(j['joined']),
    lastSignIn: adminParseDate(j['last_sign_in']),
    mfa: j['mfa'] as bool? ?? false,
    onboarded: j['onboarded'] as bool? ?? false,
  );
}

class ConsentState {
  const ConsentState(this.purpose, this.granted);
  final String purpose;
  final bool granted;

  String get label => switch (purpose) {
    'account' => 'Account',
    'ai_processing' => 'AI companion',
    'audio' => 'Voice check-ins',
    'video' => 'Video check-ins',
    'clinical_sharing' => 'Sharing with a professional',
    'trends' => 'Trends and insights',
    'research' => 'De-identified research',
    'reminders' => 'Reminders',
    _ => adminHumanise(purpose),
  };
}

class RecordCount {
  const RecordCount(this.key, this.label, this.count);
  final String key;
  final String label;
  final int count;
}

class StatusChange {
  const StatusChange(this.at, this.action, this.reason);
  final DateTime? at;

  /// suspended | reactivated
  final String action;
  final String? reason;
}

/// GET /admin/users/{id}. Reading it is written to the audit log.
class AdminUserDetail {
  const AdminUserDetail({
    required this.user,
    required this.email,
    required this.consents,
    required this.consentsOn,
    required this.records,
    required this.history,
  });

  final AdminUser user;
  final String email;
  final List<ConsentState> consents;
  final int consentsOn;
  final List<RecordCount> records;
  final List<StatusChange> history;

  factory AdminUserDetail.fromJson(Map<String, dynamic> j) => AdminUserDetail(
    user: AdminUser.fromJson(j),
    email: j['email'] as String? ?? '',
    consents: [
      for (final c in j['consents'] as List? ?? const [])
        ConsentState(
          (c as Map)['purpose'] as String,
          c['granted'] as bool? ?? false,
        ),
    ],
    consentsOn: j['consents_on'] as int? ?? 0,
    records: [
      for (final r in j['records'] as List? ?? const [])
        RecordCount(
          (r as Map)['key'] as String,
          r['label'] as String,
          r['count'] as int? ?? 0,
        ),
    ],
    history: [
      for (final h in j['status_history'] as List? ?? const [])
        StatusChange(
          adminParseDate((h as Map)['at']),
          h['action'] as String,
          h['reason'] as String?,
        ),
    ],
  );
}

// ── Professionals ──────────────────────────────────────────────────────────

enum CredentialStatus {
  pending('Awaiting review'),
  verified('Verified'),
  rejected('Not verified');

  const CredentialStatus(this.label);
  final String label;

  static CredentialStatus fromApi(String s) =>
      values.firstWhere((v) => v.name == s, orElse: () => pending);
}

class CredentialDoc {
  const CredentialDoc({
    required this.name,
    required this.issuer,
    required this.reference,
    required this.status,
    required this.checkedOn,
    required this.expiresOn,
  });

  final String name;
  final String issuer;
  final String reference;
  final String status;
  final DateTime? checkedOn;
  final DateTime? expiresOn;

  factory CredentialDoc.fromJson(Map<String, dynamic> j) => CredentialDoc(
    name: j['name'] as String? ?? 'Document',
    issuer: j['issuer'] as String? ?? '',
    reference: j['reference'] as String? ?? '',
    status: adminHumanise(j['status'] as String? ?? 'submitted'),
    checkedOn: adminParseDate(j['checked_on']),
    expiresOn: adminParseDate(j['expires_on']),
  );
}

class AdminProfessional {
  const AdminProfessional({
    required this.id,
    required this.name,
    required this.initials,
    required this.emailMasked,
    required this.accountStatus,
    required this.status,
    required this.hasProfile,
    required this.kind,
    required this.credentials,
    required this.registration,
    required this.verifiedOn,
    required this.submitted,
    required this.reason,
    required this.decidedAt,
    required this.activeClients,
    required this.mfa,
    this.languages = const [],
    this.modes = const [],
    this.focus = const [],
    this.city = '',
    this.experienceYears = 0,
    this.docs = const [],
  });

  final String id;
  final String name;
  final String initials;
  final String emailMasked;
  final AccountStatus accountStatus;
  final CredentialStatus status;
  final bool hasProfile;

  /// psychiatrist | clinical_psychologist | counselling_psychologist | counsellor
  final String? kind;
  final String credentials;
  final String registration;
  final DateTime? verifiedOn;
  final DateTime? submitted;

  /// Reject reason category, when not verified.
  final String? reason;
  final DateTime? decidedAt;
  final int activeClients;
  final bool mfa;

  // Detail only.
  final List<String> languages;
  final List<String> modes;
  final List<String> focus;
  final String city;
  final int experienceYears;
  final List<CredentialDoc> docs;

  String get discipline => switch (kind) {
    'psychiatrist' => 'Psychiatrist',
    'clinical_psychologist' => 'Clinical psychologist',
    'counselling_psychologist' => 'Counselling psychologist',
    'counsellor' => 'Counsellor',
    null => 'Profile not completed',
    final k => adminHumanise(k),
  };

  /// Clinicians use the coral human-care accent; counsellors the default.
  bool get coral => kind != 'counsellor';

  factory AdminProfessional.fromJson(Map<String, dynamic> j) =>
      AdminProfessional(
        id: j['id'] as String,
        name: j['name'] as String? ?? '',
        initials: j['initials'] as String? ?? '?',
        emailMasked: j['email_masked'] as String? ?? '',
        accountStatus: AccountStatus.fromApi(
          j['account_status'] as String? ?? 'active',
        ),
        status: CredentialStatus.fromApi(j['status'] as String),
        hasProfile: j['has_profile'] as bool? ?? false,
        kind: j['kind'] as String?,
        credentials: j['credentials'] as String? ?? '',
        registration: j['registration'] as String? ?? '',
        verifiedOn: adminParseDate(j['verified_on']),
        submitted: adminParseDate(j['submitted']),
        reason: j['reason'] as String?,
        decidedAt: adminParseDate(j['decided_at']),
        activeClients: j['active_clients'] as int? ?? 0,
        mfa: j['mfa'] as bool? ?? false,
        languages: _strings(j['languages']),
        modes: _strings(j['modes']),
        focus: _strings(j['focus']),
        city: j['city'] as String? ?? '',
        experienceYears: j['experience_years'] as int? ?? 0,
        docs: [
          for (final d in j['credential_docs'] as List? ?? const [])
            CredentialDoc.fromJson(d as Map<String, dynamic>),
        ],
      );
}

// ── Assessment instruments ─────────────────────────────────────────────────

/// One check in the registry (`GET /assessment/admin/instruments`), with its
/// release status: licence, approved wording per language and clinical
/// sign-off. The registry lives in code; nothing here is edited in place.
class AdminInstrument {
  const AdminInstrument({
    required this.id,
    required this.code,
    required this.title,
    required this.area,
    required this.version,
    required this.scoringVersion,
    required this.interpretationVersion,
    required this.language,
    required this.questionCount,
    required this.minutes,
    required this.licensed,
    required this.locked,
    required this.inCatalogue,
    required this.approved,
    required this.reviewStatus,
    required this.licenceHolder,
    required this.licenceCommercial,
    required this.licenceTerms,
    required this.licenceCleared,
    required this.licenceReference,
    required this.wordingLanguages,
    required this.blockers,
    required this.offered,
  });

  final String id;
  final String code;
  final String title;
  final String area;
  final String version;
  final String scoringVersion;
  final String interpretationVersion;
  final String language;
  final int questionCount;
  final int minutes;

  /// The item wording belongs to a rights holder.
  final bool licensed;

  /// Opens only after a first conversation with a professional.
  final bool locked;
  final bool inCatalogue;

  /// Thresholds signed off by a clinician.
  final bool approved;
  final String reviewStatus;
  final String licenceHolder;

  /// own | free | permission | paid
  final String licenceCommercial;
  final String licenceTerms;
  final bool licenceCleared;
  final String licenceReference;

  /// Languages whose approved wording is loaded.
  final List<String> wordingLanguages;

  /// Why it may not be offered in production yet (empty = ready).
  final List<String> blockers;

  /// Shown to members right now (the release gate allows it).
  final bool offered;

  bool get ready => blockers.isEmpty;

  factory AdminInstrument.fromJson(Map<String, dynamic> j) {
    final lic = (j['licence'] as Map?)?.cast<String, dynamic>() ?? const {};
    return AdminInstrument(
      id: j['id'] as String,
      code: j['code'] as String? ?? '',
      title: j['title'] as String? ?? '',
      area: j['area'] as String? ?? '',
      version: j['version'] as String? ?? '',
      scoringVersion: j['scoring_version'] as String? ?? '',
      interpretationVersion: j['interpretation_version'] as String? ?? '',
      language: j['language'] as String? ?? 'en',
      questionCount: (j['question_count'] as num?)?.toInt() ?? 0,
      minutes: (j['minutes'] as num?)?.toInt() ?? 0,
      licensed: j['licensed'] == true,
      locked: j['locked'] == true,
      inCatalogue: j['in_catalogue'] == true,
      approved: j['approved'] == true,
      reviewStatus: j['review_status'] as String? ?? '',
      licenceHolder: lic['holder'] as String? ?? '',
      licenceCommercial: lic['commercial'] as String? ?? '',
      licenceTerms: lic['terms'] as String? ?? '',
      licenceCleared: lic['cleared'] == true,
      licenceReference: lic['reference'] as String? ?? '',
      wordingLanguages: [
        for (final l in j['wording_languages'] as List? ?? const []) '$l',
      ],
      blockers: [for (final b in j['blockers'] as List? ?? const []) '$b'],
      offered: j['offered'] == true,
    );
  }
}

/// Plain words for a release blocker key.
String instrumentBlockerLabel(String key) => switch (key) {
  'licence_not_cleared' => 'Licence not cleared by legal',
  'wording_not_loaded' => 'Approved wording not loaded',
  'attribution_missing' => 'Attribution line missing',
  'thresholds_not_approved' => 'Thresholds awaiting clinical sign-off',
  _ => adminHumanise(key),
};

typedef InstrumentRegistry = ({bool gateEnabled, List<AdminInstrument> items});

// ── Safety events ───────────────────────────────────────────────────────────

enum SafetyReview {
  needsReview('Needs review'),
  inReview('In review'),
  closed('Closed');

  const SafetyReview(this.label);
  final String label;

  /// The `status` filter the API takes for this view.
  String get apiFilter => switch (this) {
    needsReview => 'needs_review',
    inReview => 'in_review',
    closed => 'closed',
  };
}

class SafetyHandoff {
  const SafetyHandoff(this.to, this.at);
  final String to;
  final DateTime? at;
}

/// Metadata of a safety event. There is deliberately no field for message
/// or note content.
class SafetyEvent {
  const SafetyEvent({
    required this.id,
    required this.ref,
    required this.at,
    required this.tier,
    required this.source,
    required this.triggerKey,
    required this.guidanceShown,
    required this.handoffs,
    required this.status,
    required this.outcome,
    required this.reviewedAt,
    required this.reviewer,
  });

  final String id;

  /// Short reference shown to people ("SE-1A2B3C").
  final String ref;
  final DateTime? at;

  /// 1 = immediate risk language, 2 = elevated distress, 3 = check-in concern.
  final int tier;
  final String source;
  final String triggerKey;
  final List<String> guidanceShown;
  final List<SafetyHandoff> handoffs;

  /// needs_review | in_review | reviewed | handed_off
  final String status;

  /// Outcome category key, once reviewed.
  final String? outcome;
  final DateTime? reviewedAt;
  final String? reviewer;

  SafetyReview get review => switch (status) {
    'in_review' => SafetyReview.inReview,
    'reviewed' || 'handed_off' => SafetyReview.closed,
    _ => SafetyReview.needsReview,
  };

  String get when => adminAgo(at);

  String get trigger => switch (triggerKey) {
    'keyword_screen' => 'Risk language screen',
    'phq9_item9' => 'Screening item about self-harm',
    final k => adminHumanise(k),
  };

  String get sourceLabel => switch (source) {
    'companion' => 'AI companion',
    'assessment' => 'Screening',
    'check_in' => 'Daily check-in',
    'capture' => 'Voice or video check-in',
    'note' => 'Note to tomorrow',
    final s => adminHumanise(s),
  };

  String get guidance => guidanceShown.isEmpty
      ? 'Nothing recorded'
      : guidanceShown.map(adminHumanise).join(', ');

  String get statusLabel => switch (status) {
    'handed_off' => 'Handed off',
    'reviewed' => 'Reviewed',
    'in_review' => 'In review',
    _ => 'Needs review',
  };

  factory SafetyEvent.fromJson(Map<String, dynamic> j) => SafetyEvent(
    id: j['id'] as String,
    ref: j['ref'] as String? ?? '',
    at: adminParseDate(j['at']),
    tier: j['tier'] as int? ?? 2,
    source: j['source'] as String? ?? '',
    triggerKey: j['trigger'] as String? ?? '',
    guidanceShown: _strings(j['guidance_shown']),
    handoffs: [
      for (final h in j['handoff'] as List? ?? const [])
        SafetyHandoff('${(h as Map)['to'] ?? ''}', adminParseDate(h['at'])),
    ],
    status: j['status'] as String? ?? 'needs_review',
    outcome: j['outcome'] as String?,
    reviewedAt: adminParseDate(j['reviewed_at']),
    reviewer: j['reviewer'] as String?,
  );
}

// ── Subscriptions and payments ─────────────────────────────────────────────

/// A Mettafy Pro price as the admin set it (`GET /billing/admin/settings`).
class AdminProPlan {
  const AdminProPlan({
    required this.code,
    required this.name,
    required this.period,
    required this.priceInr,
    required this.active,
    this.monthlyEquivalentInr,
    this.savingPercent = 0,
  });

  /// monthly | yearly
  final String code;
  final String name;

  /// month | year
  final String period;
  final int priceInr;
  final bool active;
  final int? monthlyEquivalentInr;
  final int savingPercent;

  factory AdminProPlan.fromJson(Map<String, dynamic> j) => AdminProPlan(
    code: j['code'] as String,
    name: j['name'] as String? ?? j['code'] as String,
    period: j['period'] as String? ?? 'month',
    priceInr: (j['price_inr'] as num?)?.toInt() ?? 0,
    active: j['active'] != false,
    monthlyEquivalentInr: (j['monthly_equivalent_inr'] as num?)?.toInt(),
    savingPercent: (j['saving_percent'] as num?)?.toInt() ?? 0,
  );
}

/// One payment order (`GET /billing/admin/orders`, `/billing/admin/refunds`):
/// amounts, statuses and gateway ids only. The member appears by masked
/// email and account id; card data never reaches Mettafy.
class AdminOrder {
  const AdminOrder({
    required this.receipt,
    required this.orderId,
    required this.purpose,
    required this.reference,
    required this.description,
    required this.amountInr,
    required this.currency,
    required this.provider,
    required this.status,
    required this.userId,
    this.paymentId,
    this.refundId,
    this.member,
    this.createdAt,
    this.paidAt,
    this.refundedAt,
  });

  final String receipt;
  final String orderId;

  /// subscription | consultation
  final String purpose;
  final String reference;
  final String description;
  final double amountInr;
  final String currency;

  /// razorpay | demo
  final String provider;

  /// created | pending | paid | failed | refunded
  final String status;
  final String userId;
  final String? paymentId;
  final String? refundId;
  final String? member;
  final DateTime? createdAt;
  final DateTime? paidAt;
  final DateTime? refundedAt;

  factory AdminOrder.fromJson(Map<String, dynamic> j) => AdminOrder(
    receipt: j['id'] as String,
    orderId: j['order_id'] as String? ?? '',
    purpose: j['purpose'] as String? ?? '',
    reference: j['reference'] as String? ?? '',
    description: j['description'] as String? ?? '',
    amountInr: (j['amount_inr'] as num?)?.toDouble() ?? 0,
    currency: j['currency'] as String? ?? 'INR',
    provider: j['provider'] as String? ?? '',
    status: j['status'] as String? ?? '',
    userId: j['user_id'] as String? ?? '',
    paymentId: j['payment_id'] as String?,
    refundId: j['refund_id'] as String?,
    member: j['member'] as String?,
    createdAt: adminParseDate(j['created_at']),
    paidAt: adminParseDate(j['paid_at']),
    refundedAt: adminParseDate(j['refunded_at']),
  );
}

typedef OrderList = ({
  List<AdminOrder> items,
  Map<String, int> counts,
  String paymentMode,
});

// ── Analytics ──────────────────────────────────────────────────────────────

/// One aggregated number. Groups under the reporting threshold arrive with
/// no value and are shown as "fewer than 20", never as the exact count.
class KCell {
  const KCell({
    required this.value,
    required this.suppressed,
    required this.display,
  });

  final int? value;
  final bool suppressed;
  final String display;

  factory KCell.fromJson(Object? v) {
    final j = (v as Map?) ?? const {};
    return KCell(
      value: j['value'] as int?,
      suppressed: j['suppressed'] as bool? ?? true,
      display: j['display'] as String? ?? 'fewer than 20',
    );
  }
}

class AnalyticsWeek {
  const AnalyticsWeek({
    required this.week,
    required this.label,
    required this.signups,
    required this.checkInParticipants,
    required this.checkIns,
    required this.practiceParticipants,
    required this.practiceMinutes,
  });

  final DateTime? week;
  final String label;
  final KCell signups;
  final KCell checkInParticipants;

  /// Null when the participant group is under the threshold.
  final int? checkIns;
  final KCell practiceParticipants;
  final int? practiceMinutes;

  factory AnalyticsWeek.fromJson(Map<String, dynamic> j) => AnalyticsWeek(
    week: adminParseDate(j['week']),
    label: j['label'] as String? ?? '',
    signups: KCell.fromJson(j['signups']),
    checkInParticipants: KCell.fromJson(j['check_in_participants']),
    checkIns: j['check_ins'] as int?,
    practiceParticipants: KCell.fromJson(j['practice_participants']),
    practiceMinutes: j['practice_minutes'] as int?,
  );
}

class ScreeningRow {
  const ScreeningRow(this.instrument, this.band, this.people, this.results);
  final String instrument;
  final String band;
  final KCell people;
  final int? results;
}

class AppointmentRow {
  const AppointmentRow(this.status, this.people, this.appointments);
  final String status;
  final KCell people;
  final int? appointments;
}

class AdminAnalytics {
  const AdminAnalytics({
    required this.weeks,
    required this.threshold,
    required this.series,
    required this.screenings,
    required this.appointments,
  });

  final int weeks;
  final int threshold;
  final List<AnalyticsWeek> series;
  final List<ScreeningRow> screenings;
  final List<AppointmentRow> appointments;

  factory AdminAnalytics.fromJson(Map<String, dynamic> j) => AdminAnalytics(
    weeks: j['weeks'] as int? ?? 0,
    threshold: j['threshold'] as int? ?? 20,
    series: [
      for (final w in j['series'] as List? ?? const [])
        AnalyticsWeek.fromJson(w as Map<String, dynamic>),
    ],
    screenings: [
      for (final s in j['screenings'] as List? ?? const [])
        ScreeningRow(
          (s as Map)['instrument'] as String,
          s['band'] as String,
          KCell.fromJson(s['people']),
          s['results'] as int?,
        ),
    ],
    appointments: [
      for (final a in j['appointments'] as List? ?? const [])
        AppointmentRow(
          (a as Map)['status'] as String,
          KCell.fromJson(a['people']),
          a['appointments'] as int?,
        ),
    ],
  );
}

// ── Audit ──────────────────────────────────────────────────────────────────

enum AuditCategory {
  access('Record access', 'clinical.'),
  admin('Admin change', 'admin.'),
  approval('Approval', 'admin.content.'),
  security('Security', 'auth.'),
  data('Data request', 'account.'),
  safety('Safety', 'safety.');

  const AuditCategory(this.label, this.actionPrefix);
  final String label;

  /// The `action` filter sent to the API for this category.
  final String actionPrefix;

  static AuditCategory of(String action) {
    if (action.startsWith('admin.content.') ||
        action == 'admin.professional.verified') {
      return approval;
    }
    if (action.startsWith('admin.')) return admin;
    if (action.startsWith('auth.')) return security;
    if (action.startsWith('safety.')) return safety;
    if (action.startsWith('account.') ||
        action.startsWith('privacy.') ||
        action.startsWith('consent.')) {
      return data;
    }
    return access;
  }
}

class AuditEntry {
  const AuditEntry({
    required this.id,
    required this.at,
    required this.actor,
    required this.actorId,
    required this.actorEmail,
    required this.actorRole,
    required this.action,
    required this.targetType,
    required this.targetId,
    required this.meta,
    required this.hash,
    required this.prevHash,
  });

  final int id;
  final DateTime? at;
  final String actor;
  final String? actorId;
  final String? actorEmail;
  final String? actorRole;
  final String action;
  final String? targetType;
  final String? targetId;

  /// Categories and counts only; the server strips anything that could be
  /// someone's words.
  final Map<String, Object?> meta;
  final String hash;
  final String prevHash;

  String get ref => 'AL-$id';
  String get time => adminDateTime(at);
  AuditCategory get category => AuditCategory.of(action);
  String get role => adminHumanise(actorRole ?? 'system');

  String get target {
    if (targetType == null) return '—';
    final id = targetId ?? '';
    final short = id.length > 12 ? id.substring(0, 8) : id;
    return '${adminHumanise(targetType!)}${short.isEmpty ? '' : ' · $short'}';
  }

  String get details => meta.isEmpty
      ? '—'
      : meta.entries
            .map((e) => '${adminHumanise(e.key)}: ${e.value}')
            .join(', ');

  factory AuditEntry.fromJson(Map<String, dynamic> j) => AuditEntry(
    id: j['id'] as int,
    at: adminParseDate(j['at']),
    actor: j['actor'] as String? ?? 'System',
    actorId: j['actor_id'] as String?,
    actorEmail: j['actor_email'] as String?,
    actorRole: j['actor_role'] as String?,
    action: j['action'] as String,
    targetType: j['target_type'] as String?,
    targetId: j['target_id'] as String?,
    meta: Map<String, Object?>.from(j['meta'] as Map? ?? const {}),
    hash: j['hash'] as String? ?? '',
    prevHash: j['prev_hash'] as String? ?? '',
  );
}

class AuditVerify {
  const AuditVerify(this.intact, this.checked, this.at);
  final bool intact;
  final int checked;
  final DateTime? at;

  factory AuditVerify.fromJson(Map<String, dynamic> j) => AuditVerify(
    j['intact'] as bool? ?? false,
    j['checked'] as int? ?? 0,
    adminParseDate(j['at']),
  );
}

// ── Settings ───────────────────────────────────────────────────────────────

/// A crisis line from `GET /safety/resources` (the server's directory).
class CrisisResource {
  const CrisisResource(this.name, this.number, this.detail);
  final String name;
  final String number;
  final String detail;

  factory CrisisResource.fromJson(Map<String, dynamic> j) => CrisisResource(
    j['name'] as String? ?? '',
    j['number'] as String? ?? '',
    j['detail'] as String? ?? '',
  );
}

/// A retention rule from `GET /privacy/retention`.
class RetentionRule {
  const RetentionRule(this.key, this.dataType, this.keptFor, this.detail);
  final String key;
  final String dataType;
  final String keptFor;
  final String detail;

  factory RetentionRule.fromJson(Map<String, dynamic> j) => RetentionRule(
    j['key'] as String? ?? '',
    j['data_type'] as String? ?? '',
    j['kept_for'] as String? ?? '',
    j['detail'] as String? ?? '',
  );
}

/// A deleted account in cold storage (`GET /admin/archives`). Only who it
/// was and how much is held; the archived data itself is never shown.
class ColdArchive {
  const ColdArchive({
    required this.id,
    required this.userId,
    required this.email,
    required this.role,
    required this.rows,
    required this.sizeBytes,
    this.reason,
    this.requestedAt,
    this.archivedAt,
  });

  final String id;
  final String userId;
  final String email;
  final String role;
  final String? reason;
  final DateTime? requestedAt;
  final DateTime? archivedAt;
  final int rows;
  final int sizeBytes;

  factory ColdArchive.fromJson(Map<String, dynamic> j) => ColdArchive(
    id: j['id'] as String,
    userId: j['user_id'] as String? ?? '',
    email: j['email'] as String? ?? '',
    role: j['role'] as String? ?? '',
    reason: j['reason'] as String?,
    requestedAt: adminParseDate(j['requested_at']),
    archivedAt: adminParseDate(j['archived_at']),
    rows: (j['rows'] as num?)?.toInt() ?? 0,
    sizeBytes: (j['size_bytes'] as num?)?.toInt() ?? 0,
  );
}

// ── Feature flags and privacy operations ──────────────────────────────────

class FeatureFlag {
  const FeatureFlag(this.key, this.label, this.enabled);
  final String key;
  final String label;
  final bool enabled;

  factory FeatureFlag.fromJson(Map<String, dynamic> j) => FeatureFlag(
    j['key'] as String,
    j['label'] as String,
    j['enabled'] as bool? ?? true,
  );
}

/// A pending deletion or an export, by status only.
class PrivacyItem {
  const PrivacyItem({
    required this.id,
    required this.ref,
    required this.status,
    required this.requestedAt,
    required this.dueAt,
  });

  final String id;
  final String ref;
  final String status;
  final DateTime? requestedAt;

  /// Deletion date, or when a ready export expires.
  final DateTime? dueAt;
}

class PrivacyOps {
  const PrivacyOps({
    required this.deletions,
    required this.exports,
    required this.exportCounts,
    required this.windowDays,
    required this.purgeAvailable,
  });

  final List<PrivacyItem> deletions;
  final List<PrivacyItem> exports;
  final Map<String, int> exportCounts;
  final int windowDays;
  final bool purgeAvailable;

  factory PrivacyOps.fromJson(Map<String, dynamic> j) => PrivacyOps(
    deletions: [
      for (final d in j['deletions'] as List? ?? const [])
        PrivacyItem(
          id: (d as Map)['id'] as String,
          ref: d['ref'] as String? ?? '',
          status: d['status'] as String? ?? '',
          requestedAt: adminParseDate(d['requested_at']),
          dueAt: adminParseDate(d['delete_on']),
        ),
    ],
    exports: [
      for (final e in j['exports'] as List? ?? const [])
        PrivacyItem(
          id: (e as Map)['id'] as String,
          ref: e['ref'] as String? ?? '',
          status: e['status'] as String? ?? '',
          requestedAt: adminParseDate(e['requested_at']),
          dueAt: adminParseDate(e['expires_at']),
        ),
    ],
    exportCounts: {
      for (final e in (j['export_counts'] as Map? ?? const {}).entries)
        '${e.key}': e.value as int,
    },
    windowDays: j['deletion_window_days'] as int? ?? 30,
    purgeAvailable: j['purge_available'] as bool? ?? false,
  );
}

// ── Overview ───────────────────────────────────────────────────────────────

/// Something waiting on a decision: a content version or a professional.
class ApprovalTask {
  const ApprovalTask({
    required this.kind,
    required this.id,
    required this.title,
    required this.area,
    required this.version,
    required this.status,
    required this.approver,
    required this.since,
  });

  /// content | professional
  final String kind;
  final String id;
  final String title;
  final String area;
  final int? version;
  final String status;
  final String? approver;
  final DateTime? since;

  String get waiting => adminAgo(since);
  String get areaLabel => kind == 'professional'
      ? 'Credential check · ${adminHumanise(area)}'
      : 'Content · ${adminHumanise(area)}';

  factory ApprovalTask.fromJson(Map<String, dynamic> j) => ApprovalTask(
    kind: j['kind'] as String,
    id: j['id'] as String,
    title: j['title'] as String? ?? '',
    area: j['area'] as String? ?? '',
    version: j['version'] as int?,
    status: j['status'] as String? ?? '',
    approver: j['approver'] as String?,
    since: adminParseDate(j['since']),
  );
}

class ServiceHealth {
  const ServiceHealth(this.name, this.detail, this.state);
  final String name;
  final String detail;

  /// ok | degraded | down
  final String state;

  factory ServiceHealth.fromJson(Map<String, dynamic> j) => ServiceHealth(
    j['name'] as String,
    j['detail'] as String? ?? '',
    j['state'] as String? ?? 'down',
  );
}

class AdminOverview {
  const AdminOverview({
    required this.counts,
    required this.health,
    required this.queue,
    required this.safety,
    required this.activeWeeks,
  });

  final Map<String, int> counts;
  final List<ServiceHealth> health;
  final List<ApprovalTask> queue;
  final List<SafetyEvent> safety;
  final List<(String, KCell)> activeWeeks;

  int count(String key) => counts[key] ?? 0;

  factory AdminOverview.fromJson(Map<String, dynamic> j) => AdminOverview(
    counts: {
      for (final e in (j['counts'] as Map? ?? const {}).entries)
        '${e.key}': e.value as int,
    },
    health: [
      for (final h in j['health'] as List? ?? const [])
        ServiceHealth.fromJson(h as Map<String, dynamic>),
    ],
    queue: [
      for (final q in j['queue'] as List? ?? const [])
        ApprovalTask.fromJson(q as Map<String, dynamic>),
    ],
    safety: [
      for (final s in j['safety'] as List? ?? const [])
        SafetyEvent.fromJson(s as Map<String, dynamic>),
    ],
    activeWeeks: [
      for (final w in j['active_weeks'] as List? ?? const [])
        ((w as Map)['label'] as String? ?? '', KCell.fromJson(w)),
    ],
  );
}
