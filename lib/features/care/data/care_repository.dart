import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import '../../billing/data/billing_models.dart';
import 'care_api.dart';

/// Care feature data: professional discovery, availability, booking drafts,
/// appointments, per-item sharing, prepare notes and the clinician-authored
/// care plan, backed by the Mettafy API (`/care`, see `care_api.dart`).
/// Screens read only these providers.

// ── Scope of practice ──────────────────────────────────────────────────────

/// What each kind of professional can and cannot do, stated before any price
/// or time (blueprint §10.4: a counsellor is never presented as a clinician).
extension ProfessionalKindCare on ProfessionalKind {
  /// One sentence on a result card.
  String get cardScope => switch (this) {
    ProfessionalKind.psychiatrist => l10n.careScopeCardPsychiatrist,
    ProfessionalKind.clinicalPsychologist => l10n.careScopeCardClinical,
    ProfessionalKind.counsellingPsychologist =>
      l10n.careScopeCardCounsellingPsych,
    ProfessionalKind.counsellor => l10n.careScopeCardCounsellor,
  };

  /// "What a psychiatrist does" on the profile.
  String get explainer => switch (this) {
    ProfessionalKind.psychiatrist => l10n.careExplainerPsychiatrist,
    ProfessionalKind.clinicalPsychologist => l10n.careExplainerClinical,
    ProfessionalKind.counsellingPsychologist =>
      l10n.careExplainerCounsellingPsych,
    ProfessionalKind.counsellor => l10n.careExplainerCounsellor,
  };

  String get canDo => switch (this) {
    ProfessionalKind.psychiatrist => l10n.careCanDoPsychiatrist,
    ProfessionalKind.clinicalPsychologist => l10n.careCanDoClinical,
    ProfessionalKind.counsellingPsychologist => l10n.careCanDoCounsellingPsych,
    ProfessionalKind.counsellor => l10n.careCanDoCounsellor,
  };

  String get cannotDo => switch (this) {
    ProfessionalKind.psychiatrist => l10n.careCannotDoPsychiatrist,
    ProfessionalKind.clinicalPsychologist => l10n.careCannotDoClinical,
    ProfessionalKind.counsellingPsychologist =>
      l10n.careCannotDoCounsellingPsych,
    ProfessionalKind.counsellor => l10n.careCannotDoCounsellor,
  };

  String get goodWhen => switch (this) {
    ProfessionalKind.psychiatrist => l10n.careGoodWhenPsychiatrist,
    ProfessionalKind.clinicalPsychologist => l10n.careGoodWhenClinical,
    ProfessionalKind.counsellingPsychologist =>
      l10n.careGoodWhenCounsellingPsych,
    ProfessionalKind.counsellor => l10n.careGoodWhenCounsellor,
  };

  /// Psychiatrists and clinical psychologists are clinicians; only they
  /// author clinical care plans.
  bool get isClinician =>
      this == ProfessionalKind.psychiatrist ||
      this == ProfessionalKind.clinicalPsychologist;

  /// Short name used in headings ("Choose a time with Dr. [Name]").
  String get plural => switch (this) {
    ProfessionalKind.psychiatrist => l10n.carePluralPsychiatrists,
    ProfessionalKind.clinicalPsychologist => l10n.carePluralClinical,
    ProfessionalKind.counsellingPsychologist => l10n.carePluralCounsellingPsych,
    ProfessionalKind.counsellor => l10n.carePluralCounsellors,
  };
}

extension ProfessionalCare on Professional {
  /// "Dr. [Surname]" / "[First name]": how copy refers to them after the
  /// first mention.
  String get shortName {
    final parts = name.split(' ');
    if (name.startsWith('Dr.') && parts.length >= 3) return 'Dr. ${parts.last}';
    return parts.first;
  }

  String get qualification => switch (kind) {
    ProfessionalKind.psychiatrist =>
      credentials == 'MD' ? l10n.careQualificationMdPsychiatry : credentials,
    _ => credentials,
  };

  /// Date Mettafy last verified the registration.
  String get verifiedOn {
    final d = proExtras[id]?.verifiedOn;
    return d == null
        ? l10n.careVerifiedRecently
        : localDate('d MMM y').format(d);
  }

  CareGender get gender =>
      proExtras[id]?.gender == 'man' ? CareGender.man : CareGender.woman;

  String get languageList => languages.join(', ');

  /// The API user id, for addressing shares to this professional.
  String? get userId => proExtras[id]?.userId;
}

/// Minutes per mode for the consultations list on a profile.
int modeMinutes(Professional p, CareMode m) =>
    proExtras[p.id]?.modeMinutes[m] ??
    switch (m) {
      CareMode.audio => 30,
      CareMode.chat => 30,
      _ => p.sessionMinutes,
    };

/// Fee for a mode (falls back to the headline fee).
int modeFee(Professional p, CareMode m) => proExtras[p.id]?.fees[m] ?? p.feeInr;

enum CareGender { woman, man }

// ── Formatting ─────────────────────────────────────────────────────────────

final _inr = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 0,
);
String formatInr(int v) => _inr.format(v);

String formatTime(DateTime d) => localDate('h:mm a').format(d).toLowerCase();

/// "6:30 to 7:20 pm" (keeps both periods when they differ).
String timeRange(DateTime a, DateTime b) {
  final pa = a.hour < 12 ? 'am' : 'pm', pb = b.hour < 12 ? 'am' : 'pm';
  final sa = formatTime(a);
  // Drop the shared period only where it is a trailing " am"/" pm".
  final trim = pa == pb && (sa.endsWith(' am') || sa.endsWith(' pm'));
  return l10n.careTimeRange(
    trim ? sa.substring(0, sa.length - 3) : sa,
    formatTime(b),
  );
}

/// "Thursday 10 December, 6:30 pm"
String formatLong(DateTime d) =>
    l10n.careDateTimeLong(localDate('EEEE d MMMM').format(d), formatTime(d));

/// "Thu 10 Dec · 6:30 pm"
String formatShort(DateTime d) =>
    l10n.careDateTimeShort(localDate('EEE d MMM').format(d), formatTime(d));

/// "Thu 6:30 pm" relative to [now] (Today / Tomorrow).
String formatChip(DateTime d, DateTime now) {
  final day = CareDates.dateOnly(d);
  final today = CareDates.dateOnly(now);
  final diff = day.difference(today).inDays;
  final w = diff == 0
      ? l10n.careToday
      : diff == 1
      ? l10n.careTomorrow
      : DateFormat('EEE').format(d);
  return l10n.careDayTime(w, formatTime(d));
}

/// "In 4 days" / "Tomorrow" / "Today".
String relativeDay(DateTime d, DateTime now) {
  final diff = CareDates.dateOnly(d).difference(CareDates.dateOnly(now)).inDays;
  if (diff < 0) return localDate('d MMM').format(d);
  if (diff == 0) return l10n.careToday;
  if (diff == 1) return l10n.careTomorrow;
  return l10n.careInDays(diff);
}

abstract final class CareDates {
  static DateTime dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
  static bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

// ── Policy (placeholders until legal copy is final) ────────────────────────

abstract final class CarePolicy {
  /// Free cancellation / reschedule window before the start.
  static const freeWindow = Duration(hours: 24);
  static String get freeWindowLabel => l10n.careFreeWindowLabel;
  static String get refundPeriod => l10n.careRefundPeriod;

  /// Join opens this long before the start.
  static const joinEarly = Duration(minutes: 10);

  /// A slot is held this long while payment completes.
  static const holdMinutes = 10;
}

/// The app clock: wall-clock India time (the API's timezone).
final careNowProvider = Provider<DateTime>((ref) => istNow());

/// Simple load state for a feature's data (skeleton / error banner).
class LoadState {
  const LoadState({this.loading = false, this.error});
  final bool loading;
  final ApiException? error;
}

class LoadNotifier extends Notifier<LoadState> {
  @override
  LoadState build() => const LoadState(loading: true);
  void set(LoadState s) => state = s;
}

/// Watches the signed-in person (id + role) so data reloads on sign-in.
final _careSessionKey = Provider<(String?, AppRole, bool)>((ref) {
  final s = ref.watch(sessionProvider);
  return (s.userId, s.role, s.signedIn);
});

// ── Discovery filters ──────────────────────────────────────────────────────

enum CareWhen {
  today,
  thisWeek,
  evenings,
  weekends;

  String get label => switch (this) {
    CareWhen.today => l10n.careWhenToday,
    CareWhen.thisWeek => l10n.careWhenThisWeek,
    CareWhen.evenings => l10n.careWhenEvenings,
    CareWhen.weekends => l10n.careWhenWeekends,
  };
}

enum CareFee {
  any(null),
  upTo1000(1000),
  upTo1500(1500);

  const CareFee(this.max);
  final int? max;

  String get label => switch (max) {
    null => l10n.careFeeAny,
    final int m => l10n.careFeeUpTo(formatInr(m)),
  };
}

class CareFilters {
  const CareFilters({
    this.query = '',
    this.kind,
    this.modes = const {},
    this.languages = const {},
    this.when = const {},
    this.fee = CareFee.any,
    this.gender,
  });

  final String query;
  final ProfessionalKind? kind;
  final Set<CareMode> modes;
  final Set<String> languages;
  final Set<CareWhen> when;
  final CareFee fee;
  final CareGender? gender;

  /// Filters from the sheet (search and the type chips are separate).
  int get sheetCount =>
      modes.length +
      languages.length +
      when.length +
      (fee == CareFee.any ? 0 : 1) +
      (gender == null ? 0 : 1);

  bool get isEmpty => sheetCount == 0 && kind == null && query.isEmpty;

  /// Plain-words list of what is active, for the no-results state.
  List<String> get describe => [
    for (final w in when) w.label,
    for (final l in languages) l,
    for (final m in modes) m.label,
    if (fee != CareFee.any) fee.label,
    if (gender == CareGender.woman) l10n.careGenderWoman,
    if (gender == CareGender.man) l10n.careGenderMan,
    if (kind != null) kind!.label,
  ];

  CareFilters copyWith({
    String? query,
    ProfessionalKind? Function()? kind,
    Set<CareMode>? modes,
    Set<String>? languages,
    Set<CareWhen>? when,
    CareFee? fee,
    CareGender? Function()? gender,
  }) => CareFilters(
    query: query ?? this.query,
    kind: kind != null ? kind() : this.kind,
    modes: modes ?? this.modes,
    languages: languages ?? this.languages,
    when: when ?? this.when,
    fee: fee ?? this.fee,
    gender: gender != null ? gender() : this.gender,
  );
}

Set<T> _toggle<T>(Set<T> s, T v) =>
    s.contains(v) ? ({...s}..remove(v)) : {...s, v};

class CareFiltersNotifier extends Notifier<CareFilters> {
  @override
  CareFilters build() => const CareFilters();

  void setQuery(String q) => state = state.copyWith(query: q);
  void setKind(ProfessionalKind? k) => state = state.copyWith(kind: () => k);
  void toggleMode(CareMode m) =>
      state = state.copyWith(modes: _toggle(state.modes, m));
  void toggleLanguage(String l) =>
      state = state.copyWith(languages: _toggle(state.languages, l));
  void toggleWhen(CareWhen w) =>
      state = state.copyWith(when: _toggle(state.when, w));
  void setFee(CareFee f) => state = state.copyWith(fee: f);
  void setGender(CareGender? g) => state = state.copyWith(gender: () => g);
  void replace(CareFilters f) => state = f;

  /// Clears the sheet filters, keeps the search text and type chip.
  void clearSheet() =>
      state = CareFilters(query: state.query, kind: state.kind);
  void clearAll() => state = const CareFilters();

  /// Removes the most restrictive single filter (used by "Remove …").
  void removeOne(String label) {
    final s = state;
    state = CareFilters(
      query: s.query,
      kind: s.kind?.label == label ? null : s.kind,
      modes: {...s.modes.where((m) => m.label != label)},
      languages: {...s.languages.where((l) => l != label)},
      when: {...s.when.where((w) => w.label != label)},
      fee: s.fee.label == label ? CareFee.any : s.fee,
      gender:
          (label == l10n.careGenderWoman && s.gender == CareGender.woman) ||
              (label == l10n.careGenderMan && s.gender == CareGender.man)
          ? null
          : s.gender,
    );
  }
}

final careFiltersProvider = NotifierProvider<CareFiltersNotifier, CareFilters>(
  CareFiltersNotifier.new,
);

// ── Professionals (from the API) ────────────────────────────────────────────

class CareProsNotifier extends AsyncNotifier<List<ProData>> {
  @override
  Future<List<ProData>> build() async {
    final (_, _, signedIn) = ref.watch(_careSessionKey);
    if (!signedIn) return const [];
    return _fetch();
  }

  Future<List<ProData>> _fetch() async {
    final now = istNow();
    final rows = await ref.read(careApiProvider).professionals();
    return [
      for (final j in rows) proDataFromJson(j, (d) => formatChip(d, now)),
    ];
  }

  /// Fresh slots without dropping what is on screen.
  Future<void> refresh() async {
    try {
      final list = await _fetch();
      if (ref.mounted) state = AsyncData(list);
    } on ApiException catch (e, st) {
      if (ref.mounted && !state.hasValue) state = AsyncError(e, st);
    }
  }
}

final careProsProvider = AsyncNotifierProvider<CareProsNotifier, List<ProData>>(
  CareProsNotifier.new,
);

/// Every verified professional (empty while loading).
final careProfessionalsProvider = Provider<List<Professional>>(
  (ref) => [
    for (final d in ref.watch(careProsProvider).value ?? const []) d.pro,
  ],
);

/// Every language offered by a professional, for the filter chips.
final careLanguagesProvider = Provider<List<String>>((ref) {
  final all = <String>{
    for (final p in ref.watch(careProfessionalsProvider)) ...p.languages,
  };
  final list = all.toList()..sort();
  list.remove('English');
  return ['English', ...list];
});

bool matchesFilters(
  Professional p,
  CareFilters f,
  AvailabilityRepository av,
  DateTime now,
) {
  final q = f.query.trim().toLowerCase();
  if (q.isNotEmpty) {
    final hay = [
      p.name,
      p.kind.label,
      p.credentials,
      ...p.languages,
      ...p.focus,
      p.city,
    ].join(' ').toLowerCase();
    if (!q.split(RegExp(r'\s+')).every(hay.contains)) return false;
  }
  if (f.kind != null && p.kind != f.kind) return false;
  if (f.modes.isNotEmpty && !f.modes.any(p.modes.contains)) return false;
  if (f.languages.isNotEmpty && !f.languages.any(p.languages.contains)) {
    return false;
  }
  if (f.fee.max != null && p.feeInr > f.fee.max!) return false;
  if (f.gender != null && p.gender != f.gender) return false;
  if (f.when.isNotEmpty) {
    final open = av.openSlots(p, from: now, days: 7);
    bool has(bool Function(DateTime) t) => open.any(t);
    for (final w in f.when) {
      final ok = switch (w) {
        CareWhen.today => has((d) => CareDates.sameDay(d, now)),
        CareWhen.thisWeek => open.isNotEmpty,
        CareWhen.evenings => has((d) => d.hour >= 17),
        CareWhen.weekends => has((d) => d.weekday >= DateTime.saturday),
      };
      if (!ok) return false;
    }
  }
  return true;
}

final filteredProfessionalsProvider = Provider<List<Professional>>((ref) {
  final f = ref.watch(careFiltersProvider);
  final av = ref.watch(availabilityProvider);
  final now = ref.watch(careNowProvider);
  return [
    for (final p in ref.watch(careProfessionalsProvider))
      if (matchesFilters(p, f, av, now)) p,
  ];
});

/// Professional by id; null when it does not exist.
final professionalByIdProvider = Provider.family<Professional?, String>((
  ref,
  id,
) {
  for (final p in ref.watch(careProfessionalsProvider)) {
    if (p.id == id) return p;
  }
  for (final a in ref.watch(careAppointmentsProvider)) {
    if (a.professional.id == id) return a.professional;
  }
  return null;
});

// ── Availability ───────────────────────────────────────────────────────────

class Slot {
  const Slot(this.start, {this.taken = false, this.contested = false});
  final DateTime start;

  /// Already booked (by someone else, or by you).
  final bool taken;

  /// Kept for the designed "slot just taken" state; the server decides.
  final bool contested;

  bool get open => !taken;
}

/// Bookable times from the API (weekly hours minus time off, notice and
/// existing bookings).
class AvailabilityRepository {
  const AvailabilityRepository([this._slots = const {}]);

  final Map<String, List<ApiSlot>> _slots;

  /// Every slot on [day] (past ones removed relative to [now]).
  List<Slot> slotsOn(Professional p, DateTime day, DateTime now) => [
    for (final s in _slots[p.id] ?? const <ApiSlot>[])
      if (CareDates.sameDay(s.start, day) && s.start.isAfter(now))
        Slot(s.start, taken: s.taken || s.mine),
  ];

  /// Whether the professional has bookable hours that day at all.
  bool worksOn(Professional p, DateTime day) =>
      (_slots[p.id] ?? const <ApiSlot>[]).any(
        (s) => CareDates.sameDay(s.start, day),
      );

  List<DateTime> openSlots(
    Professional p, {
    required DateTime from,
    int days = 14,
  }) {
    final end = CareDates.dateOnly(from).add(Duration(days: days));
    return [
      for (final s in _slots[p.id] ?? const <ApiSlot>[])
        if (!s.taken && s.start.isAfter(from) && s.start.isBefore(end)) s.start,
    ];
  }

  /// First open slot on each of the next [count] days that have one.
  List<DateTime> nextDays(Professional p, DateTime now, {int count = 3}) {
    final out = <DateTime>[];
    for (final s in openSlots(p, from: now, days: 42)) {
      if (out.isEmpty || !CareDates.sameDay(out.last, s)) out.add(s);
      if (out.length == count) break;
    }
    return out;
  }
}

final availabilityProvider = Provider<AvailabilityRepository>(
  (ref) => AvailabilityRepository({
    for (final d in ref.watch(careProsProvider).value ?? const <ProData>[])
      d.pro.id: d.slots,
  }),
);

// ── Reviews ────────────────────────────────────────────────────────────────

class ProReview {
  const ProReview(this.text, this.when, {this.tags = const []});
  final String text;
  final String when;
  final List<String> tags;
}

final reviewsProvider = Provider.family<List<ProReview>, String>(
  (ref, id) => [
    const ProReview(
      'Listened properly before suggesting anything, and explained the options in plain words.',
      'Verified client · Nov 2026',
      tags: ['Good listener', 'Clear'],
    ),
    const ProReview(
      'I felt less rushed than I expected. We agreed small steps for the next two weeks.',
      'Verified client · Oct 2026',
      tags: ['Practical'],
    ),
    const ProReview(
      'Started on time and the video was clear. Booking a follow-up was easy.',
      'Verified client · Oct 2026',
    ),
  ],
);

// ── Sharing (per item, per appointment, revocable) ─────────────────────────

enum ShareItem {
  results,
  trends,
  aiSummary;

  String get label => switch (this) {
    ShareItem.results => l10n.careShareResultsLabel,
    ShareItem.trends => l10n.careShareTrendsLabel,
    ShareItem.aiSummary => l10n.careShareAiSummaryLabel,
  };

  String get description => switch (this) {
    ShareItem.results => l10n.careShareResultsDescription,
    ShareItem.trends => l10n.careShareTrendsDescription,
    ShareItem.aiSummary => l10n.careShareAiSummaryDescription,
  };
}

class ShareSettings {
  const ShareSettings({this.items = const {ShareItem.results}});
  final Set<ShareItem> items;
  bool has(ShareItem i) => items.contains(i);
  ShareSettings toggle(ShareItem i) => ShareSettings(items: _toggle(items, i));

  String get summary => items.isEmpty
      ? l10n.careShareNothing
      : [
          for (final i in ShareItem.values)
            if (items.contains(i))
              switch (i) {
                ShareItem.results => l10n.careShareResultsShort,
                ShareItem.trends => l10n.careShareTrendsShort,
                ShareItem.aiSummary => l10n.careShareAiSummaryShort,
              },
        ].join(l10n.careListSeparator);
}

List<String> shareToApi(ShareSettings s) => [
  for (final i in ShareItem.values)
    if (s.items.contains(i))
      switch (i) {
        ShareItem.results => 'screening_results',
        ShareItem.trends => 'trends',
        ShareItem.aiSummary => 'ai_summary',
      },
];

ShareSettings shareFromApi(List<String> cats) => ShareSettings(
  items: {
    if (cats.contains('screening_results')) ShareItem.results,
    if (cats.contains('trends')) ShareItem.trends,
    if (cats.contains('ai_summary')) ShareItem.aiSummary,
  },
);

/// Appointment details beyond the shared [Appointment] model, by id.
class CareDetailsNotifier extends Notifier<Map<String, AppointmentData>> {
  @override
  Map<String, AppointmentData> build() => const {};
  void replaceAll(List<AppointmentData> list) =>
      state = {for (final d in list) d.appointment.id: d};
  void put(AppointmentData d) => state = {...state, d.appointment.id: d};
}

final careDetailsProvider =
    NotifierProvider<CareDetailsNotifier, Map<String, AppointmentData>>(
      CareDetailsNotifier.new,
    );

class SharingNotifier extends Notifier<Map<String, ShareSettings>> {
  @override
  Map<String, ShareSettings> build() => {
    for (final e in ref.watch(careDetailsProvider).entries)
      e.key: shareFromApi(e.value.share),
  };

  ShareSettings of(String id) => state[id] ?? const ShareSettings(items: {});

  /// Local only (the booking request carries what is shared).
  void set(String id, ShareSettings s) => state = {...state, id: s};

  Future<void> toggle(String id, ShareItem i) => _save(id, of(id).toggle(i));

  Future<void> stopAll(String id) =>
      _save(id, const ShareSettings(items: {}), status: 'ended');

  Future<void> _save(String id, ShareSettings s, {String? status}) async {
    final before = of(id);
    set(id, s);
    final api = ref.read(careApiProvider);
    try {
      if (s.items.isNotEmpty) await api.consentToSharing();
      final d = await api.setSharing(
        id,
        shareToApi(s),
        status: status ?? (s.items.isEmpty ? 'ended' : 'active'),
      );
      ref.read(careDetailsProvider.notifier).put(d);
    } on ApiException {
      if (ref.mounted) set(id, before);
    }
  }
}

final sharingProvider =
    NotifierProvider<SharingNotifier, Map<String, ShareSettings>>(
      SharingNotifier.new,
    );

// ── Prepare notes ──────────────────────────────────────────────────────────

class PrepareNotesNotifier extends Notifier<Map<String, String>> {
  @override
  Map<String, String> build() => {
    for (final e in ref.watch(careDetailsProvider).entries)
      if (e.value.note.isNotEmpty) e.key: e.value.note,
  };

  Future<void> set(String id, String text) async {
    final before = state[id];
    state = {...state, id: text};
    try {
      final d = await ref.read(careApiProvider).setNote(id, text);
      ref.read(careDetailsProvider.notifier).put(d);
    } on ApiException {
      if (ref.mounted) state = {...state, id: before ?? ''};
    }
  }
}

final prepareNotesProvider =
    NotifierProvider<PrepareNotesNotifier, Map<String, String>>(
      PrepareNotesNotifier.new,
    );

// ── Appointments ───────────────────────────────────────────────────────────

enum AppointmentTab {
  upcoming,
  past,
  cancelled;

  String get label => switch (this) {
    AppointmentTab.upcoming => l10n.careTabUpcoming,
    AppointmentTab.past => l10n.careTabPast,
    AppointmentTab.cancelled => l10n.careTabCancelled,
  };
}

final careAppointmentsLoadProvider = NotifierProvider<LoadNotifier, LoadState>(
  LoadNotifier.new,
);

class AppointmentsNotifier extends Notifier<List<Appointment>> {
  CareApi get _api => ref.read(careApiProvider);

  @override
  List<Appointment> build() {
    final (_, role, signedIn) = ref.watch(_careSessionKey);
    if (signedIn && role == AppRole.consumer) Future.microtask(refresh);
    return const [];
  }

  Future<void> refresh() async {
    final load = ref.read(careAppointmentsLoadProvider.notifier);
    load.set(const LoadState(loading: true));
    try {
      final list = await _api.appointments();
      if (!ref.mounted) return;
      ref.read(careDetailsProvider.notifier).replaceAll(list);
      state = [for (final d in list) d.appointment];
      load.set(const LoadState());
    } on ApiException catch (e) {
      if (ref.mounted) load.set(LoadState(error: e));
    }
  }

  /// Adds or replaces one appointment from an API answer.
  void upsert(AppointmentData d) {
    ref.read(careDetailsProvider.notifier).put(d);
    final a = d.appointment;
    state = state.any((x) => x.id == a.id)
        ? [for (final x in state) x.id == a.id ? a : x]
        : [a, ...state];
  }

  /// "Check status" on a pending payment.
  Future<bool> confirmPayment(String id) async {
    try {
      final d = await _api.checkPayment(id);
      upsert(d);
      return d.appointment.status != AppointmentStatus.pendingPayment;
    } on ApiException {
      return false;
    }
  }

  /// Returns true when the fee is refunded.
  Future<bool?> cancel(String id) async {
    final before = state;
    _update(id, (a) => _copy(a, status: AppointmentStatus.cancelled));
    try {
      final d = await _api.cancel(id);
      upsert(d);
      return d.paymentState == 'refunded';
    } on ApiException {
      if (ref.mounted) state = before;
      return null;
    }
  }

  void _update(String id, Appointment Function(Appointment) f) =>
      state = [for (final a in state) a.id == id ? f(a) : a];

  static Appointment _copy(Appointment a, {AppointmentStatus? status}) =>
      Appointment(
        id: a.id,
        professional: a.professional,
        start: a.start,
        minutes: a.minutes,
        mode: a.mode,
        status: status ?? a.status,
        sharedSummary: a.sharedSummary,
        feeInr: a.feeInr,
      );
}

final careAppointmentsProvider =
    NotifierProvider<AppointmentsNotifier, List<Appointment>>(
      AppointmentsNotifier.new,
    );

final appointmentByIdProvider = Provider.family<Appointment?, String>((
  ref,
  id,
) {
  for (final a in ref.watch(careAppointmentsProvider)) {
    if (a.id == id) return a;
  }
  return null;
});

AppointmentTab tabOf(Appointment a, DateTime now) => switch (a.status) {
  AppointmentStatus.cancelled => AppointmentTab.cancelled,
  AppointmentStatus.completed => AppointmentTab.past,
  _ =>
    a.start.add(Duration(minutes: a.minutes)).isBefore(now)
        ? AppointmentTab.past
        : AppointmentTab.upcoming,
};

final appointmentsByTabProvider =
    Provider.family<List<Appointment>, AppointmentTab>((ref, tab) {
      final now = ref.watch(careNowProvider);
      final list = [
        for (final a in ref.watch(careAppointmentsProvider))
          if (tabOf(a, now) == tab) a,
      ];
      list.sort(
        (a, b) => tab == AppointmentTab.upcoming
            ? a.start.compareTo(b.start)
            : b.start.compareTo(a.start),
      );
      return list;
    });

/// Join opens 10 minutes before the start and closes at the end.
bool joinOpen(Appointment a, DateTime now) =>
    a.status != AppointmentStatus.cancelled &&
    a.status != AppointmentStatus.pendingPayment &&
    !now.isBefore(a.start.subtract(CarePolicy.joinEarly)) &&
    now.isBefore(a.start.add(Duration(minutes: a.minutes)));

bool withinFreeWindow(Appointment a, DateTime now) =>
    a.start.difference(now) >= CarePolicy.freeWindow;

// ── Booking draft ──────────────────────────────────────────────────────────

enum BookingStep { time, share, pay, done }

enum PaymentStatus { idle, processing, pending, failed, success }

/// Booking key: professional and, when moving an existing appointment, its id.
typedef BookingKey = ({String proId, String? reschedule, String? at});

class BookingDraft {
  const BookingDraft({
    required this.step,
    required this.mode,
    required this.weekStart,
    required this.day,
    this.slot,
    this.share = const ShareSettings(),
    this.note = '',
    this.payment = PaymentStatus.idle,
    this.takenNotice,
    this.bookedId,
    this.error,
  });

  final BookingStep step;
  final CareMode mode;
  final DateTime weekStart;
  final DateTime day;
  final DateTime? slot;
  final ShareSettings share;
  final String note;
  final PaymentStatus payment;

  /// A slot that was taken while the person was choosing.
  final DateTime? takenNotice;
  final String? bookedId;

  /// Last error from the server, safe to show.
  final String? error;

  BookingDraft copyWith({
    BookingStep? step,
    CareMode? mode,
    DateTime? weekStart,
    DateTime? day,
    DateTime? Function()? slot,
    ShareSettings? share,
    String? note,
    PaymentStatus? payment,
    DateTime? Function()? takenNotice,
    String? bookedId,
    String? Function()? error,
  }) => BookingDraft(
    step: step ?? this.step,
    mode: mode ?? this.mode,
    weekStart: weekStart ?? this.weekStart,
    day: day ?? this.day,
    slot: slot != null ? slot() : this.slot,
    share: share ?? this.share,
    note: note ?? this.note,
    payment: payment ?? this.payment,
    takenNotice: takenNotice != null ? takenNotice() : this.takenNotice,
    bookedId: bookedId ?? this.bookedId,
    error: error != null ? error() : this.error,
  );
}

DateTime mondayOf(DateTime d) =>
    CareDates.dateOnly(d).subtract(Duration(days: d.weekday - 1));

Professional get _unknownPro => Professional(
  id: '',
  name: l10n.careYourProfessional,
  initials: '',
  kind: ProfessionalKind.counsellor,
  credentials: '',
  languages: [],
  feeInr: 0,
  nextSlot: '',
  experienceYears: 0,
  focus: [],
  bio: '',
);

class BookingNotifier extends Notifier<BookingDraft> {
  BookingNotifier(this.key);
  final BookingKey key;

  final Set<DateTime> _lost = {};

  Professional get pro =>
      ref.read(professionalByIdProvider(key.proId)) ?? _unknownPro;
  DateTime get _now => ref.read(careNowProvider);
  AvailabilityRepository get _av => ref.read(availabilityProvider);
  CareApi get _api => ref.read(careApiProvider);

  bool get isReschedule => key.reschedule != null;

  @override
  BookingDraft build() {
    if (!ref.read(careProsProvider).hasValue) {
      // Professionals still loading: pick the first time once they arrive.
      ref.read(careProsProvider.future).then((_) {
        if (ref.mounted &&
            state.slot == null &&
            state.step == BookingStep.time) {
          state = _initial();
        }
      }, onError: (_) {});
    }
    return _initial();
  }

  BookingDraft _initial() {
    final p = pro;
    final now = _now;
    final existing = key.reschedule == null
        ? null
        : ref.read(appointmentByIdProvider(key.reschedule!));
    final first = _av.nextDays(p, now, count: 1);
    // A time picked on the profile ("Thu 6:30 pm") arrives as `at`.
    final at = key.at == null ? null : DateTime.tryParse(key.at!);
    final day =
        at ?? (first.isNotEmpty ? first.first : CareDates.dateOnly(now));
    final slot = at ?? (first.isNotEmpty ? first.first : null);
    return BookingDraft(
      step: BookingStep.time,
      mode: existing?.mode ?? p.modes.first,
      weekStart: mondayOf(day.isBefore(now) ? now : day),
      day: CareDates.dateOnly(day),
      slot: existing != null && slot == existing.start ? null : slot,
      share: existing != null
          ? ref.read(sharingProvider.notifier).of(existing.id)
          : const ShareSettings(),
    );
  }

  List<Slot> slotsFor(DateTime day) => [
    for (final s in _av.slotsOn(pro, day, _now))
      _lost.contains(s.start) ? Slot(s.start, taken: true) : s,
  ];

  void setMode(CareMode m) => state = state.copyWith(mode: m);

  void shiftWeek(int delta) {
    final ws = state.weekStart.add(Duration(days: 7 * delta));
    if (ws.isBefore(mondayOf(_now))) return;
    // Pick the first day in that week with open times.
    DateTime pick = ws;
    for (var i = 0; i < 7; i++) {
      final d = ws.add(Duration(days: i));
      if (slotsFor(d).any((s) => s.open)) {
        pick = d;
        break;
      }
    }
    state = state.copyWith(weekStart: ws, day: pick, slot: () => null);
  }

  void pickDay(DateTime d) =>
      state = state.copyWith(day: CareDates.dateOnly(d), slot: () => null);

  void pickSlot(DateTime s) =>
      state = state.copyWith(slot: () => s, takenNotice: () => null);

  void _taken(DateTime s) {
    _lost.add(s);
    state = state.copyWith(
      step: BookingStep.time,
      slot: () => null,
      takenNotice: () => s,
      payment: PaymentStatus.idle,
    );
  }

  /// Continue from the time step. Checks the time is still free on the
  /// server; shows the notice and returns false when it was just taken.
  Future<bool> confirmTime() async {
    final s = state.slot;
    if (s == null) return false;
    await ref.read(careProsProvider.notifier).refresh();
    if (!ref.mounted) return false;
    final slot = slotsFor(state.day).where((x) => x.start == s);
    if (slot.isEmpty || slot.first.taken) {
      _taken(s);
      return false;
    }
    state = state.copyWith(
      step: isReschedule ? BookingStep.pay : BookingStep.share,
      takenNotice: () => null,
    );
    return true;
  }

  void dismissNotice() => state = state.copyWith(takenNotice: () => null);

  void toggleShare(ShareItem i) =>
      state = state.copyWith(share: state.share.toggle(i));

  void setNote(String n) => state = state.copyWith(note: n);

  void goTo(BookingStep s) =>
      state = state.copyWith(step: s, payment: PaymentStatus.idle);

  void back() {
    final i = state.step.index;
    if (i == 0) return;
    var prev = BookingStep.values[i - 1];
    if (isReschedule && prev == BookingStep.share) prev = BookingStep.time;
    goTo(prev);
  }

  /// Books once (holding the slot for 10 minutes) and returns the code.
  Future<String> _ensureBooked() async {
    final existing = state.bookedId;
    if (existing != null) return existing;
    final share = shareToApi(state.share);
    if (share.isNotEmpty) await _api.consentToSharing();
    final d = await _api.book(
      professional: pro.id,
      start: state.slot!,
      mode: state.mode,
      note: state.note.trim(),
      share: share,
    );
    ref.read(careAppointmentsProvider.notifier).upsert(d);
    if (ref.mounted) state = state.copyWith(bookedId: d.appointment.id);
    return d.appointment.id;
  }

  void _payError(ApiException e) {
    if (!ref.mounted) return;
    if (e.status == 409 && state.slot != null && e.message.contains('booked')) {
      _taken(state.slot!);
      ref.read(careProsProvider.notifier).refresh();
    } else {
      state = state.copyWith(
        payment: PaymentStatus.failed,
        error: () => e.message,
      );
    }
  }

  /// Demo payments (no Razorpay keys): [outcome] stands in for the
  /// gateway's answer. No money moves.
  Future<void> pay(PaymentStatus outcome) async {
    state = state.copyWith(
      payment: PaymentStatus.processing,
      error: () => null,
    );
    try {
      final id = await _ensureBooked();
      if (!ref.mounted) return;
      final d = await _api.pay(id, switch (outcome) {
        PaymentStatus.pending => 'pending',
        PaymentStatus.failed => 'failed',
        _ => 'success',
      });
      ref.read(careAppointmentsProvider.notifier).upsert(d);
      if (!ref.mounted) return;
      _afterPayment(d);
    } on ApiException catch (e) {
      _payError(e);
    }
  }

  /// Razorpay (test mode): books, opens Razorpay's own checkout via
  /// [open], has the server verify the signature, then reloads the booking.
  /// [open] returns null when the person closes the window.
  Future<void> payWithGateway(
    Future<CheckoutResult?> Function(CheckoutOrder order) open,
    Future<void> Function(CheckoutResult r) verify,
  ) async {
    state = state.copyWith(
      payment: PaymentStatus.processing,
      error: () => null,
    );
    try {
      final id = await _ensureBooked();
      final order = await _api.checkout(id);
      final r = await open(order);
      if (!ref.mounted) return;
      if (r == null) {
        state = state.copyWith(payment: PaymentStatus.idle);
        return;
      }
      await verify(r);
      final d = await _api.appointment(id);
      ref.read(careAppointmentsProvider.notifier).upsert(d);
      if (ref.mounted) _afterPayment(d);
    } on ApiException catch (e) {
      _payError(e);
    } catch (e) {
      // Checkout couldn't open (script blocked, or not on the web).
      if (ref.mounted) {
        state = state.copyWith(
          payment: PaymentStatus.idle,
          error: () => e.toString(),
        );
      }
    }
  }

  void _afterPayment(AppointmentData d) {
    if (d.appointment.status != AppointmentStatus.pendingPayment) {
      state = state.copyWith(
        payment: PaymentStatus.success,
        step: BookingStep.done,
      );
      ref.read(careProsProvider.notifier).refresh();
    } else if (d.paymentState == 'pending') {
      state = state.copyWith(
        payment: PaymentStatus.pending,
        step: BookingStep.pay,
      );
    } else {
      state = state.copyWith(payment: PaymentStatus.failed);
    }
  }

  /// "Check status" on a pending payment.
  Future<void> checkStatus() async {
    final id = state.bookedId;
    if (id == null) return;
    state = state.copyWith(payment: PaymentStatus.processing);
    try {
      final d = await _api.checkPayment(id);
      ref.read(careAppointmentsProvider.notifier).upsert(d);
      if (ref.mounted) _afterPayment(d);
    } on ApiException catch (e) {
      if (ref.mounted) {
        state = state.copyWith(
          payment: PaymentStatus.pending,
          error: () => e.message,
        );
      }
    }
  }

  /// Confirms a reschedule (no payment).
  Future<void> confirmReschedule() async {
    final id = key.reschedule!;
    state = state.copyWith(
      payment: PaymentStatus.processing,
      error: () => null,
    );
    try {
      final d = await _api.reschedule(id, state.slot!, state.mode);
      ref.read(careAppointmentsProvider.notifier).upsert(d);
      if (!ref.mounted) return;
      state = state.copyWith(
        step: BookingStep.done,
        bookedId: id,
        payment: PaymentStatus.idle,
      );
      ref.read(careProsProvider.notifier).refresh();
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      if (e.status == 409 && e.message.contains('just booked')) {
        _taken(state.slot!);
      } else {
        state = state.copyWith(
          payment: PaymentStatus.idle,
          error: () => e.message,
        );
      }
    }
  }
}

final bookingProvider = NotifierProvider.autoDispose
    .family<BookingNotifier, BookingDraft, BookingKey>(BookingNotifier.new);

// ── Feedback ───────────────────────────────────────────────────────────────

enum SessionRating {
  helpful,
  mixed,
  notHelpful;

  String get label => switch (this) {
    SessionRating.helpful => l10n.careRatingHelpful,
    SessionRating.mixed => l10n.careRatingMixed,
    SessionRating.notHelpful => l10n.careRatingNotHelpful,
  };
}

class FeedbackEntry {
  const FeedbackEntry(this.rating, this.comment, {this.concern = false});
  final SessionRating rating;
  final String comment;
  final bool concern;
}

class FeedbackNotifier extends Notifier<Map<String, FeedbackEntry>> {
  @override
  Map<String, FeedbackEntry> build() => {
    for (final e in ref.watch(careDetailsProvider).entries)
      if (e.value.feedbackGiven)
        e.key: const FeedbackEntry(SessionRating.helpful, ''),
  };

  Future<void> submit(String id, FeedbackEntry e) async {
    final before = state;
    state = {...state, id: e};
    try {
      await ref
          .read(careApiProvider)
          .feedback(
            id,
            rating: switch (e.rating) {
              SessionRating.helpful => 'helpful',
              SessionRating.mixed => 'mixed',
              SessionRating.notHelpful => 'not_helpful',
            },
            comment: e.comment,
            concern: e.concern,
          );
    } on ApiException catch (err) {
      // Already given counts as given.
      if (ref.mounted && err.status != 409) state = before;
    }
  }
}

final feedbackProvider =
    NotifierProvider<FeedbackNotifier, Map<String, FeedbackEntry>>(
      FeedbackNotifier.new,
    );

// ── Care plan (clinician-authored, read-only for the person) ───────────────

class CarePlanTask {
  const CarePlanTask({
    required this.id,
    required this.title,
    required this.forYou,
    required this.due,
    this.done = false,
    this.route,
  });
  final String id;
  final String title;

  /// Tasks for the person can be ticked to track progress; tasks for the
  /// clinician are shown for context only.
  final bool forYou;
  final String due;
  final bool done;
  final String? route;

  CarePlanTask copyWith({bool? done}) => CarePlanTask(
    id: id,
    title: title,
    forYou: forYou,
    due: due,
    done: done ?? this.done,
    route: route,
  );
}

class CarePlan {
  const CarePlan({
    required this.author,
    required this.updated,
    required this.focus,
    required this.summary,
    required this.goals,
    required this.betweenSessions,
    required this.nextReview,
    required this.nextReviewLabel,
  });

  final Professional author;
  final String updated;
  final List<String> focus;
  final String summary;
  final List<String> goals;
  final List<String> betweenSessions;
  final DateTime nextReview;
  final String nextReviewLabel;
}

/// The member's latest shared plan from `/care/plan` (null = none yet).
class CarePlanDataNotifier extends AsyncNotifier<PlanData?> {
  @override
  Future<PlanData?> build() async {
    final (_, role, signedIn) = ref.watch(_careSessionKey);
    if (!signedIn || role != AppRole.consumer) return null;
    return ref.read(careApiProvider).plan();
  }
}

final carePlanDataProvider =
    AsyncNotifierProvider<CarePlanDataNotifier, PlanData?>(
      CarePlanDataNotifier.new,
    );

final carePlanProvider = Provider<CarePlan?>((ref) {
  ref.watch(languageProvider); // its labels are written in the app language
  final p = ref.watch(carePlanDataProvider).value;
  if (p == null) return null;
  final review = p.reviewOn ?? p.updated.add(const Duration(days: 28));
  return CarePlan(
    author: p.author,
    updated: localDate('d MMM y').format(p.updated),
    focus: p.focus,
    summary: p.summary,
    goals: p.goals,
    betweenSessions: p.betweenSessions,
    nextReview: review,
    nextReviewLabel: p.reviewLabel.isNotEmpty
        ? p.reviewLabel
        : l10n.careReviewWeekOf(localDate('d MMM').format(review)),
  );
});

class CarePlanTasksNotifier extends Notifier<List<CarePlanTask>> {
  @override
  List<CarePlanTask> build() => [
    for (final t
        in ref.watch(carePlanDataProvider).value?.tasks ??
            const <PlanTaskData>[])
      CarePlanTask(
        id: t.id,
        title: t.title,
        forYou: t.owner == 'client',
        due: t.due,
        done: t.done,
        route: t.route,
      ),
  ];

  Future<void> toggle(String id) async {
    final before = state;
    state = [
      for (final t in state)
        t.id == id && t.forYou ? t.copyWith(done: !t.done) : t,
    ];
    try {
      await ref.read(careApiProvider).toggleTask(id);
    } on ApiException {
      if (ref.mounted) state = before;
    }
  }
}

final carePlanTasksProvider =
    NotifierProvider<CarePlanTasksNotifier, List<CarePlanTask>>(
      CarePlanTasksNotifier.new,
    );

// ── Appointments list tab ──────────────────────────────────────────────────

class AppointmentTabNotifier extends Notifier<AppointmentTab> {
  @override
  AppointmentTab build() => AppointmentTab.upcoming;
  void set(AppointmentTab t) => state = t;
}

final appointmentTabProvider =
    NotifierProvider<AppointmentTabNotifier, AppointmentTab>(
      AppointmentTabNotifier.new,
    );

/// The person's professional for share labels ("Share with …"): the next
/// active booking's professional, else the most recent one. Null when the
/// person has never booked.
final myProfessionalProvider = Provider<Professional?>((ref) {
  final now = ref.watch(careNowProvider);
  final appts = ref
      .watch(careAppointmentsProvider)
      .where((a) => a.status != AppointmentStatus.cancelled)
      .toList();
  if (appts.isEmpty) return null;
  final upcoming = appts.where((a) => a.start.isAfter(now)).toList()
    ..sort((a, b) => a.start.compareTo(b.start));
  if (upcoming.isNotEmpty) return upcoming.first.professional;
  appts.sort((a, b) => b.start.compareTo(a.start));
  return appts.first.professional;
});

/// Name of [myProfessionalProvider]'s professional; null when none.
final myProfessionalNameProvider = Provider<String?>(
  (ref) => ref.watch(myProfessionalProvider)?.name,
);
