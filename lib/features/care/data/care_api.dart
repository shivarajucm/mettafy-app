import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';
import '../../billing/data/billing_models.dart';

/// Talks to `/care` and maps JSON to the care feature's models. Screens
/// never call this directly; they read the providers in
/// `care_repository.dart`.

// ── Time: the API speaks ISO with the IST offset; the app shows IST ─────────

const _ist = Duration(hours: 5, minutes: 30);

/// Wall-clock IST as a plain (offset-free) DateTime.
DateTime istNow() {
  final u = DateTime.now().toUtc().add(_ist);
  return DateTime(u.year, u.month, u.day, u.hour, u.minute, u.second);
}

DateTime parseIst(String s) {
  final u = DateTime.parse(s).toUtc().add(_ist);
  return DateTime(u.year, u.month, u.day, u.hour, u.minute, u.second);
}

DateTime? parseIstOrNull(Object? s) => s is String ? parseIst(s) : null;

String _two(int v) => v.toString().padLeft(2, '0');

String toIstIso(DateTime d) =>
    '${d.year}-${_two(d.month)}-${_two(d.day)}T${_two(d.hour)}:${_two(d.minute)}:00+05:30';

// ── Enums ────────────────────────────────────────────────────────────────────

ProfessionalKind kindFromApi(String? k) => switch (k) {
  'clinical_psychologist' => ProfessionalKind.clinicalPsychologist,
  'counselling_psychologist' => ProfessionalKind.counsellingPsychologist,
  'counsellor' => ProfessionalKind.counsellor,
  _ => ProfessionalKind.psychiatrist,
};

CareMode modeFromApi(String? m) => switch (m) {
  'audio' => CareMode.audio,
  'in_person' => CareMode.inPerson,
  'chat' => CareMode.chat,
  _ => CareMode.video,
};

String modeToApi(CareMode m) => switch (m) {
  CareMode.video => 'video',
  CareMode.audio => 'audio',
  CareMode.inPerson => 'in_person',
  CareMode.chat => 'chat',
};

AppointmentStatus statusFromApi(String? s) => switch (s) {
  'live' => AppointmentStatus.live,
  'completed' || 'no_show' => AppointmentStatus.completed,
  'cancelled' => AppointmentStatus.cancelled,
  'pending_payment' => AppointmentStatus.pendingPayment,
  _ => AppointmentStatus.upcoming,
};

// ── DTOs ─────────────────────────────────────────────────────────────────────

/// What the API adds to the shared [Professional] model.
class ProExtra {
  const ProExtra({
    required this.userId,
    required this.isClinician,
    required this.scope,
    this.verifiedOn,
    this.gender,
    this.fees = const {},
    this.modeMinutes = const {},
    this.open = const {},
  });
  final String userId;
  final bool isClinician;
  final String scope;
  final DateTime? verifiedOn;
  final String? gender;
  final Map<CareMode, int> fees;
  final Map<CareMode, int> modeMinutes;

  /// Has an open time: today / this_week / evenings / weekends.
  final Map<String, bool> open;
}

class ApiSlot {
  const ApiSlot(this.start, {this.taken = false, this.mine = false});
  final DateTime start;
  final bool taken;
  final bool mine;
}

class ProData {
  const ProData(this.pro, this.extra, this.slots, this.nextSlot);
  final Professional pro;
  final ProExtra extra;
  final List<ApiSlot> slots;
  final DateTime? nextSlot;
}

class AppointmentData {
  const AppointmentData({
    required this.appointment,
    required this.share,
    required this.shareStatus,
    required this.note,
    required this.feedbackGiven,
    required this.paymentState,
    this.joinOpen = false,
    this.professionalUserId,
    this.pricing,
  });
  final Appointment appointment;

  /// List fee, Pro saving and what the member pays (null on old bookings).
  final ConsultQuote? pricing;
  final List<String> share;
  final String shareStatus;
  final String note;
  final bool feedbackGiven;
  final String paymentState;
  final bool joinOpen;
  final String? professionalUserId;
}

class PlanTaskData {
  const PlanTaskData({
    required this.id,
    required this.title,
    required this.owner,
    required this.due,
    required this.done,
    this.route,
  });
  final String id;
  final String title;
  final String owner;
  final String due;
  final bool done;
  final String? route;
}

class PlanData {
  const PlanData({
    required this.author,
    required this.updated,
    required this.focus,
    required this.summary,
    required this.goals,
    required this.betweenSessions,
    required this.reviewOn,
    required this.reviewLabel,
    required this.tasks,
  });
  final Professional author;
  final DateTime updated;
  final List<String> focus;
  final String summary;
  final List<String> goals;
  final List<String> betweenSessions;
  final DateTime? reviewOn;
  final String reviewLabel;
  final List<PlanTaskData> tasks;
}

/// Professional extras by profile id, filled whenever a profile is mapped
/// (read by the `ProfessionalCare` extension getters).
final proExtras = <String, ProExtra>{};

List<String> _strings(Object? v) =>
    (v as List? ?? const []).map((e) => '$e').toList();

Professional professionalFromJson(Map<String, dynamic> j, {String? nextSlot}) {
  final id = j['id'] as String;
  final modes = [for (final m in _strings(j['modes'])) modeFromApi(m)];
  Map<CareMode, int> perMode(Object? v) => {
    for (final e in (v as Map? ?? const {}).entries)
      modeFromApi(e.key as String): (e.value as num).toInt(),
  };
  proExtras[id] = ProExtra(
    userId: j['user_id'] as String? ?? '',
    isClinician: j['is_clinician'] as bool? ?? false,
    scope: j['scope'] as String? ?? '',
    verifiedOn: j['verified_on'] == null
        ? null
        : DateTime.tryParse(j['verified_on'] as String),
    gender: j['gender'] as String?,
    fees: perMode(j['fees']),
    modeMinutes: perMode(j['mode_minutes']),
    open: {
      for (final e in (j['open'] as Map? ?? const {}).entries)
        e.key as String: e.value == true,
    },
  );
  return Professional(
    id: id,
    name: j['name'] as String? ?? '',
    initials: j['initials'] as String? ?? '',
    kind: kindFromApi(j['kind'] as String?),
    credentials: j['credentials'] as String? ?? '',
    languages: _strings(j['languages']),
    feeInr: (j['fee_inr'] as num?)?.toInt() ?? 0,
    nextSlot: nextSlot ?? '',
    experienceYears: (j['experience_years'] as num?)?.toInt() ?? 0,
    focus: _strings(j['focus']),
    bio: j['bio'] as String? ?? '',
    modes: modes.isEmpty ? const [CareMode.video] : modes,
    verified: j['verified'] as bool? ?? false,
    registration: j['registration'] as String? ?? '',
    city: j['city'] as String? ?? '',
    sessionMinutes: (j['session_minutes'] as num?)?.toInt() ?? 50,
    rating: (j['rating'] as num?)?.toDouble(),
    reviews: (j['reviews'] as num?)?.toInt() ?? 0,
  );
}

/// [label] turns the next open time into "Thu 6:30 pm".
ProData proDataFromJson(
  Map<String, dynamic> j,
  String Function(DateTime) label,
) {
  final next = parseIstOrNull(j['next_slot']);
  final pro = professionalFromJson(
    j,
    nextSlot: next == null ? l10n.careNoTimesSoon : label(next),
  );
  return ProData(pro, proExtras[pro.id]!, [
    for (final s in (j['slots'] as List? ?? const []))
      ApiSlot(
        parseIst((s as Map)['start'] as String),
        taken: s['taken'] == true,
        mine: s['mine'] == true,
      ),
  ], next);
}

AppointmentData appointmentFromJson(Map<String, dynamic> j) {
  final share = (j['share'] as Map?)?.cast<String, dynamic>() ?? const {};
  final cats = _strings(share['categories']);
  final status = share['status'] as String? ?? 'none';
  final live = status == 'active' ? cats : const <String>[];
  final pricing = j['pricing'] is Map
      ? ConsultQuote.fromJson((j['pricing'] as Map).cast<String, dynamic>())
      : null;
  return AppointmentData(
    appointment: Appointment(
      id: j['id'] as String,
      professional: professionalFromJson(
        (j['professional'] as Map).cast<String, dynamic>(),
      ),
      start: parseIst(j['start'] as String),
      minutes: (j['minutes'] as num?)?.toInt() ?? 50,
      mode: modeFromApi(j['mode'] as String?),
      status: statusFromApi(j['status'] as String?),
      sharedSummary: live.contains('ai_summary'),
      // What the member pays (after any Pro saving): refunds use this.
      feeInr: pricing?.youPayInr ?? (j['fee_inr'] as num?)?.toInt() ?? 0,
    ),
    pricing: pricing,
    share: live,
    shareStatus: status,
    note: j['note'] as String? ?? '',
    feedbackGiven: j['feedback_given'] == true,
    paymentState: j['payment_state'] as String? ?? 'unpaid',
    joinOpen: j['join_open'] == true,
    professionalUserId: j['professional_user_id'] as String?,
  );
}

PlanData? planFromJson(Object? raw) {
  if (raw is! Map) return null;
  final j = raw.cast<String, dynamic>();
  return PlanData(
    author: professionalFromJson((j['author'] as Map).cast<String, dynamic>()),
    updated: parseIst(j['updated_at'] as String),
    focus: _strings(j['focus']),
    summary: j['summary'] as String? ?? '',
    goals: [
      for (final g in (j['goals'] as List? ?? const []))
        (g as Map)['title'] as String,
    ],
    betweenSessions: _strings(j['between_sessions']),
    reviewOn: j['review_on'] == null
        ? null
        : DateTime.tryParse(j['review_on'] as String),
    reviewLabel: j['review_label'] as String? ?? '',
    tasks: [
      for (final t in (j['tasks'] as List? ?? const []))
        PlanTaskData(
          id: (t as Map)['id'] as String,
          title: t['title'] as String,
          owner: t['owner'] as String? ?? 'client',
          due: t['due'] as String? ?? '',
          done: t['done'] == true,
          route: t['route'] as String?,
        ),
    ],
  );
}

class CareApi {
  CareApi(this._c);
  final ApiClient _c;

  Future<List<Map<String, dynamic>>> professionals() async => [
    for (final j in await _c.get('/care/professionals') as List)
      (j as Map).cast<String, dynamic>(),
  ];

  Future<List<AppointmentData>> appointments() async => [
    for (final j in await _c.get('/care/appointments') as List)
      appointmentFromJson((j as Map).cast<String, dynamic>()),
  ];

  Future<AppointmentData> _one(Future<dynamic> f) async =>
      appointmentFromJson((await f as Map).cast<String, dynamic>());

  Future<AppointmentData> book({
    required String professional,
    required DateTime start,
    required CareMode mode,
    String note = '',
    List<String> share = const [],
  }) => _one(
    _c.post('/care/appointments', {
      'professional': professional,
      'start': toIstIso(start),
      'mode': modeToApi(mode),
      'note': note,
      'share': share,
    }),
  );

  /// Razorpay placeholder: [outcome] is success | pending | failed.
  Future<AppointmentData> pay(String code, String outcome) =>
      _one(_c.post('/care/appointments/$code/payment', {'outcome': outcome}));

  Future<AppointmentData> appointment(String code) =>
      _one(_c.get('/care/appointments/$code'));

  /// A payment order for this booking (Razorpay or demo), through billing.
  Future<CheckoutOrder> checkout(String code) async => CheckoutOrder.fromJson(
    (await _c.post('/care/appointments/$code/checkout') as Map)
        .cast<String, dynamic>(),
  );

  Future<AppointmentData> checkPayment(String code) =>
      _one(_c.post('/care/appointments/$code/payment/check'));

  Future<AppointmentData> cancel(String code) =>
      _one(_c.post('/care/appointments/$code/cancel'));

  Future<AppointmentData> reschedule(
    String code,
    DateTime start,
    CareMode mode,
  ) => _one(
    _c.post('/care/appointments/$code/reschedule', {
      'start': toIstIso(start),
      'mode': modeToApi(mode),
    }),
  );

  Future<AppointmentData> setNote(String code, String text) =>
      _one(_c.put('/care/appointments/$code/note', {'text': text}));

  Future<AppointmentData> setSharing(
    String code,
    List<String> categories, {
    String status = 'active',
  }) => _one(
    _c.put('/care/appointments/$code/sharing', {
      'categories': categories,
      'status': status,
    }),
  );

  /// The person turned on sharing in the booking flow: record the consent.
  Future<void> consentToSharing() => _c.put('/consents/clinical_sharing', {
    'granted': true,
    'source': 'booking',
  });

  Future<void> feedback(
    String code, {
    required String rating,
    String comment = '',
    bool concern = false,
  }) => _c.post('/care/appointments/$code/feedback', {
    'rating': rating,
    'comment': comment,
    'concern': concern,
  });

  Future<PlanData?> plan() async => planFromJson(await _c.get('/care/plan'));

  Future<void> toggleTask(String id) => _c.post('/care/plan/tasks/$id/toggle');
}

final careApiProvider = Provider<CareApi>(
  (ref) => CareApi(ref.watch(apiClientProvider)),
);
