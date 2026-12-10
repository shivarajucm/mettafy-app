import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import '../../care/data/care_api.dart' show istNow;
import '../domain/pro_models.dart';
import 'pro_api.dart';

/// Professional workspace providers, backed by `/professional` (see
/// `pro_api.dart`). The backend enforces RBAC + ABAC (care relationship,
/// active sharing grant, categories) and audits every read; the UI only
/// reflects what it is given.

/// Signed-in identity (id, role, signed in) so data reloads on sign-in.
final _proSession = Provider<(String?, AppRole, bool)>((ref) {
  final s = ref.watch(sessionProvider);
  return (s.userId, s.role, s.signedIn);
});

bool _isPro(Ref ref) {
  final (_, role, signedIn) = ref.watch(_proSession);
  return signedIn && role == AppRole.professional;
}

/// The last workspace load error (for an error banner with retry).
class ProLoadErrorNotifier extends Notifier<ApiException?> {
  @override
  ApiException? build() => null;
  void set(ApiException? e) => state = e;
}

final proLoadErrorProvider =
    NotifierProvider<ProLoadErrorNotifier, ApiException?>(
      ProLoadErrorNotifier.new,
    );

/// A list (or value) loaded from the API when a professional is signed in.
abstract class _ApiValue<T> extends Notifier<T> {
  T get empty;
  Future<T> fetch(ProApi api);

  ProApi get api => ref.read(proApiProvider);

  @override
  T build() {
    if (_isPro(ref)) Future.microtask(refresh);
    return empty;
  }

  Future<void> refresh() async {
    try {
      final v = await fetch(api);
      if (!ref.mounted) return;
      state = v;
      ref.read(proLoadErrorProvider.notifier).set(null);
    } on ApiException catch (e) {
      if (ref.mounted) ref.read(proLoadErrorProvider.notifier).set(e);
    }
  }

  /// Runs [call]; on failure restores [before] and records the error.
  Future<R?> guard<R>(T before, Future<R> Function() call) async {
    try {
      return await call();
    } on ApiException catch (e) {
      if (ref.mounted) {
        state = before;
        ref.read(proLoadErrorProvider.notifier).set(e);
      }
      return null;
    }
  }
}

/// Reloads everything in the workspace (retry).
void refreshWorkspace(WidgetRef ref) {
  ref.read(proLoadErrorProvider.notifier).set(null);
  ref.invalidate(proClientsProvider);
  ref.invalidate(screeningProvider);
  ref.invalidate(proAppointmentsProvider);
  ref.invalidate(notesProvider);
  ref.invalidate(carePlansProvider);
  ref.invalidate(threadsProvider);
  ref.invalidate(availabilityProvider);
  ref.invalidate(proSettingsProvider);
  ref.invalidate(auditProvider);
  ref.invalidate(_proMeProvider);
}

// ── Me and the clock ──────────────────────────────────────────────────────

final _proMeProvider = FutureProvider<Professional?>((ref) async {
  if (!_isPro(ref)) return null;
  return ref.read(proApiProvider).me();
});

/// The signed-in professional.
final proSelfProvider = Provider<Professional>((ref) {
  final me = ref.watch(_proMeProvider).value;
  if (me != null) return me;
  final s = ref.watch(sessionProvider);
  return Professional(
    id: '',
    name: s.fullName,
    initials: s.initials,
    kind: ProfessionalKind.psychiatrist,
    credentials: '',
    languages: const ['English'],
    feeInr: 0,
    nextSlot: '',
    experienceYears: 0,
    focus: const [],
    bio: '',
  );
});

/// Wall-clock India time.
final proNowProvider = Provider<DateTime>((ref) => istNow());

// ── Clients ───────────────────────────────────────────────────────────────

/// Only clients with a care relationship with this professional.
class ProClientsNotifier extends _ApiValue<List<ProClient>> {
  @override
  List<ProClient> get empty => const [];
  @override
  Future<List<ProClient>> fetch(ProApi api) => api.clients();
}

final proClientsProvider =
    NotifierProvider<ProClientsNotifier, List<ProClient>>(
      ProClientsNotifier.new,
    );

final proClientProvider = Provider.family<ProClient?, String>((ref, id) {
  final detail = ref.watch(clientDetailProvider(id)).value;
  for (final c in ref.watch(proClientsProvider)) {
    if (c.id == id) return detail?.client ?? c;
  }
  return detail?.client;
});

/// The client's record as assembled by the server (shared sections only
/// as granted). Opening it is audited server-side.
final clientDetailProvider = FutureProvider.autoDispose
    .family<ClientDetail, String>(
      (ref, id) => ref.read(proApiProvider).client(id),
    );

/// Emergency (break-glass) access with a written reason.
Future<String?> requestBreakGlass(
  WidgetRef ref,
  String clientId,
  String reason,
) async {
  try {
    await ref.read(proApiProvider).breakGlass(clientId, reason);
    ref.invalidate(clientDetailProvider(clientId));
    ref.invalidate(screeningProvider);
    ref.invalidate(auditProvider);
    return null;
  } on ApiException catch (e) {
    return e.message;
  }
}

// ── Screening results ─────────────────────────────────────────────────────

class ScreeningNotifier extends _ApiValue<List<ScreeningRecord>> {
  @override
  List<ScreeningRecord> get empty => const [];
  @override
  Future<List<ScreeningRecord>> fetch(ProApi api) => api.results();

  void setReview(String id, ReviewStatus status) {
    final before = state;
    final self = ref.read(proSelfProvider).name;
    String? clientId;
    state = [
      for (final r in state)
        if (r.id == id)
          (() {
            clientId = r.clientId;
            return r.copyWith(review: status, reviewedBy: self);
          })()
        else
          r,
    ];
    if (clientId != null) {
      guard(before, () => api.review(id, clientId!, status));
    }
  }
}

final screeningProvider =
    NotifierProvider<ScreeningNotifier, List<ScreeningRecord>>(
      ScreeningNotifier.new,
    );

/// Results for one client, newest first. Empty when the client has not
/// shared screening results (or has paused sharing).
final clientScreeningProvider = Provider.family<List<ScreeningRecord>, String>((
  ref,
  id,
) {
  final client = ref.watch(proClientProvider(id));
  if (client == null || !client.consent.shares(ShareScope.screening)) {
    return const [];
  }
  final list =
      ref.watch(screeningProvider).where((r) => r.clientId == id).toList()
        ..sort((a, b) => b.date.compareTo(a.date));
  return list;
});

final clientTimelineProvider = Provider.family<List<TimelineEvent>, String>((
  ref,
  id,
) {
  final list = [...?ref.watch(clientDetailProvider(id)).value?.timeline]
    ..sort((a, b) => b.when.compareTo(a.when));
  return list;
});

// ── AI summaries ──────────────────────────────────────────────────────────

enum AiSummaryState { pending, reviewed, hidden }

/// Local review state (AI summaries are not available from the API yet).
class AiSummaryReviewNotifier extends Notifier<Map<String, AiSummaryState>> {
  @override
  Map<String, AiSummaryState> build() => const {};

  void set(String clientId, AiSummaryState s) =>
      state = {...state, clientId: s};
}

final aiSummaryReviewProvider =
    NotifierProvider<AiSummaryReviewNotifier, Map<String, AiSummaryState>>(
      AiSummaryReviewNotifier.new,
    );

// ── Appointments ──────────────────────────────────────────────────────────

class ProAppointmentsNotifier extends _ApiValue<List<ProAppointment>> {
  @override
  List<ProAppointment> get empty => const [];
  @override
  Future<List<ProAppointment>> fetch(ProApi api) async =>
      (await api.appointments())..sort((a, b) => a.start.compareTo(b.start));
}

final proAppointmentsProvider =
    NotifierProvider<ProAppointmentsNotifier, List<ProAppointment>>(
      ProAppointmentsNotifier.new,
    );

final proAppointmentProvider = Provider.family<ProAppointment?, String>((
  ref,
  id,
) {
  for (final a in ref.watch(proAppointmentsProvider)) {
    if (a.id == id) return a;
  }
  return null;
});

/// Next appointment for a client that has not happened yet.
final clientNextAppointmentProvider = Provider.family<ProAppointment?, String>((
  ref,
  id,
) {
  final now = ref.watch(proNowProvider);
  for (final a in ref.watch(proAppointmentsProvider)) {
    if (a.clientId == id &&
        a.end.isAfter(now) &&
        a.status != ProAppointmentStatus.cancelled) {
      return a;
    }
  }
  return null;
});

// ── Clinical notes ────────────────────────────────────────────────────────

class NotesNotifier extends _ApiValue<List<EncounterNote>> {
  @override
  List<EncounterNote> get empty => const [];
  @override
  Future<List<EncounterNote>> fetch(ProApi api) => api.notes();

  var _seq = 0;
  final _real = <String, Future<String?>>{};
  final _pending = <String, Map<NoteSection, String>>{};
  final _timers = <String, Timer>{};

  EncounterNote? byId(String id) {
    for (final n in state) {
      if (n.id == id) return n;
    }
    return null;
  }

  void _update(String id, EncounterNote Function(EncounterNote) f) {
    state = [for (final n in state) n.id == id && !n.locked ? f(n) : n];
  }

  /// Server copy replaces the local one (same or new id).
  void _put(String id, EncounterNote n) {
    state = [for (final x in state) x.id == id ? n : x];
  }

  Future<String?> _resolve(String id) => _real[id] ?? Future.value(id);

  Future<void> _flush(String id) async {
    _timers.remove(id)?.cancel();
    final secs = _pending.remove(id);
    if (secs == null || secs.isEmpty) return;
    final rid = await _resolve(id);
    if (rid == null) return;
    try {
      await api.saveSections(rid, secs);
    } on ApiException catch (e) {
      if (ref.mounted) ref.read(proLoadErrorProvider.notifier).set(e);
    }
  }

  /// Saved to the server shortly after typing stops.
  void setSection(String id, NoteSection s, String text) {
    _update(id, (n) => n.copyWith(sections: {...n.sections, s: text}));
    (_pending[id] ??= {})[s] = text;
    _timers.remove(id)?.cancel();
    _timers[id] = Timer(const Duration(milliseconds: 700), () => _flush(id));
  }

  Future<void> _server(
    String id,
    Future<EncounterNote> Function(String rid) call,
  ) async {
    final before = state;
    await _flush(id);
    final rid = await _resolve(id);
    if (rid == null) return;
    final n = await guard(before, () => call(rid));
    if (n != null && ref.mounted) _put(rid, n);
  }

  /// Copies the AI draft into [s]. The section stays marked as containing
  /// AI-drafted text until the clinician confirms it.
  void acceptAiDraft(String id, NoteSection s) {
    _update(id, (n) {
      final existing = n.sections[s] ?? '';
      final text = existing.isEmpty ? n.aiDraft! : '$existing\n${n.aiDraft!}';
      return n.copyWith(
        sections: {...n.sections, s: text},
        aiAcceptedInto: {...n.aiAcceptedInto, s},
        clearAiDraft: true,
      );
    });
    _server(id, (rid) => api.acceptAi(rid, s));
  }

  void dismissAiDraft(String id) {
    _update(id, (n) => n.copyWith(clearAiDraft: true));
    _server(id, api.dismissAi);
  }

  void confirmAiText(String id, NoteSection s) {
    _update(
      id,
      (n) => n.copyWith(aiAcceptedInto: {...n.aiAcceptedInto}..remove(s)),
    );
    _server(id, (rid) => api.confirmAi(rid, s));
  }

  /// Signs and locks. The server refuses while AI text is unconfirmed.
  void sign(String id) {
    _update(
      id,
      (n) => n.copyWith(
        status: NoteStatus.signed,
        signedAt: ref.read(proNowProvider),
      ),
    );
    _server(id, api.sign);
  }

  void addAddendum(String id, String text) {
    state = [
      for (final n in state)
        n.id == id ? n.copyWith(addenda: [...n.addenda, text]) : n,
    ];
    _server(id, (rid) => api.addendum(rid, text));
  }

  /// Starts a new draft note and returns its (temporary) id; the server
  /// id replaces it as soon as the note is created.
  String create(String clientId, SessionType type) {
    final now = ref.read(proNowProvider);
    final temp = 'local-${++_seq}';
    state = [
      EncounterNote(id: temp, clientId: clientId, date: now, type: type),
      ...state,
    ];
    final before = state.where((n) => n.id != temp).toList();
    _real[temp] = () async {
      final n = await guard(before, () => api.createNote(clientId, type));
      if (n == null || !ref.mounted) return null;
      final local = byId(temp);
      _put(temp, local == null ? n : n.copyWith(sections: local.sections));
      if (ref.read(selectedNoteProvider) == temp) {
        ref.read(selectedNoteProvider.notifier).select(n.id);
      }
      return n.id;
    }();
    return temp;
  }
}

final notesProvider = NotifierProvider<NotesNotifier, List<EncounterNote>>(
  NotesNotifier.new,
);

/// Which note is open in the notes editor (shared so other screens can
/// deep-link into a note before navigating to Clinical Notes).
class SelectedNoteNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void select(String? id) => state = id;
}

final selectedNoteProvider = NotifierProvider<SelectedNoteNotifier, String?>(
  SelectedNoteNotifier.new,
);

// ── Care plans ────────────────────────────────────────────────────────────

class CarePlansNotifier extends _ApiValue<Map<String, CarePlan>> {
  final _ids = <String, String>{};

  @override
  Map<String, CarePlan> get empty => const {};

  @override
  Future<Map<String, CarePlan>> fetch(ProApi api) async {
    final rows = await api.plans();
    return {
      for (final (id, p) in rows)
        p.clientId: (() {
          _ids[p.clientId] = id;
          return p;
        })(),
    };
  }

  void _set(String clientId, CarePlan p) => state = {...state, clientId: p};

  /// Optimistic local change, then the server's copy.
  void _put(
    String clientId,
    CarePlan Function(CarePlan) f,
    Future<(String, CarePlan)> Function(String planId) call,
  ) {
    final p = state[clientId];
    final id = _ids[clientId];
    if (p == null || id == null) return;
    final before = state;
    _set(clientId, f(p).copyWith(updated: ref.read(proNowProvider)));
    guard(before, () => call(id)).then((r) {
      if (r != null && ref.mounted) _set(clientId, r.$2);
    });
  }

  void create(String clientId) {
    final before = state;
    _set(
      clientId,
      CarePlan(
        clientId: clientId,
        title: 'Care plan',
        goals: const [],
        tasks: const [],
        updated: ref.read(proNowProvider),
        shared: false,
      ),
    );
    guard(before, () => api.createPlan(clientId)).then((r) {
      if (r == null || !ref.mounted) return;
      _ids[clientId] = r.$1;
      _set(clientId, r.$2);
    });
  }

  void setShared(String clientId, bool v) => _put(
    clientId,
    (p) => p.copyWith(shared: v),
    (id) => api.patchPlan(id, {'shared': v}),
  );

  CareTask? _task(String clientId, String taskId) {
    for (final t in state[clientId]?.tasks ?? const <CareTask>[]) {
      if (t.id == taskId) return t;
    }
    return null;
  }

  void toggleTask(String clientId, String taskId) {
    final t = _task(clientId, taskId);
    if (t == null) return;
    _put(
      clientId,
      (p) => p.copyWith(
        tasks: [
          for (final x in p.tasks)
            x.id == taskId ? x.copyWith(done: !x.done) : x,
        ],
      ),
      (id) => api.patchTask(id, taskId, {'done': !t.done}),
    );
  }

  void toggleTaskVisible(String clientId, String taskId) {
    final t = _task(clientId, taskId);
    if (t == null) return;
    _put(
      clientId,
      (p) => p.copyWith(
        tasks: [
          for (final x in p.tasks)
            x.id == taskId
                ? x.copyWith(visibleToClient: !x.visibleToClient)
                : x,
        ],
      ),
      (id) =>
          api.patchTask(id, taskId, {'visible_to_client': !t.visibleToClient}),
    );
  }

  void addTask(String clientId, CareTask t) => _put(
    clientId,
    (p) => p.copyWith(tasks: [...p.tasks, t]),
    (id) => api.addTask(id, t),
  );

  void removeTask(String clientId, String taskId) => _put(
    clientId,
    (p) => p.copyWith(tasks: p.tasks.where((t) => t.id != taskId).toList()),
    (id) => api.removeTask(id, taskId),
  );

  void addGoal(String clientId, CareGoal g) => _put(
    clientId,
    (p) => p.copyWith(goals: [...p.goals, g]),
    (id) => api.addGoal(id, g),
  );

  void removeGoal(String clientId, String goalId) => _put(
    clientId,
    (p) => p.copyWith(goals: p.goals.where((g) => g.id != goalId).toList()),
    (id) => api.removeGoal(id, goalId),
  );
}

final carePlansProvider =
    NotifierProvider<CarePlansNotifier, Map<String, CarePlan>>(
      CarePlansNotifier.new,
    );

// ── Messages ──────────────────────────────────────────────────────────────

class ThreadsNotifier extends _ApiValue<List<MessageThread>> {
  @override
  List<MessageThread> get empty => const [];
  @override
  Future<List<MessageThread>> fetch(ProApi api) => api.threads();

  void send(String clientId, String text) {
    final before = state;
    final msg = ProMessage(
      fromClinician: true,
      text: text,
      at: ref.read(proNowProvider),
    );
    final exists = state.any((t) => t.clientId == clientId);
    state = exists
        ? [
            for (final t in state)
              t.clientId == clientId
                  ? MessageThread(
                      clientId: clientId,
                      messages: [...t.messages, msg],
                    )
                  : t,
          ]
        : [
            MessageThread(clientId: clientId, messages: [msg]),
            ...state,
          ];
    guard(before, () => api.send(clientId, text));
  }

  void markRead(String clientId) {
    final before = state;
    state = [
      for (final t in state)
        t.clientId == clientId && t.unread > 0
            ? MessageThread(
                clientId: clientId,
                messages: [
                  for (final m in t.messages)
                    ProMessage(
                      fromClinician: m.fromClinician,
                      text: m.text,
                      at: m.at,
                      read: true,
                    ),
                ],
              )
            : t,
    ];
    if (before != state) guard(before, () => api.markRead(clientId));
  }
}

final threadsProvider = NotifierProvider<ThreadsNotifier, List<MessageThread>>(
  ThreadsNotifier.new,
);

final unreadMessagesProvider = Provider<int>(
  (ref) => ref.watch(threadsProvider).fold(0, (sum, t) => sum + t.unread),
);

// ── Availability ──────────────────────────────────────────────────────────

const _noHours = AvailabilityState(
  week: [[], [], [], [], [], [], []],
  exceptions: [],
  offerings: [],
);

class AvailabilityNotifier extends _ApiValue<AvailabilityState> {
  AvailabilityState _saved = _noHours;

  @override
  AvailabilityState get empty => _noHours;

  @override
  Future<AvailabilityState> fetch(ProApi api) async =>
      _saved = await api.availability();

  void setDay(int weekday, List<TimeRange> ranges) {
    final week = [...state.week];
    week[weekday] = ranges;
    state = state.copyWith(week: week, dirty: true);
  }

  void addException(AvailabilityException e) => state = state.copyWith(
    exceptions: [...state.exceptions, e]
      ..sort((a, b) => a.date.compareTo(b.date)),
    dirty: true,
  );

  void removeException(AvailabilityException e) => state = state.copyWith(
    exceptions: state.exceptions.where((x) => x != e).toList(),
    dirty: true,
  );

  void setOffering(SessionOffering o) => state = state.copyWith(
    offerings: [for (final x in state.offerings) x.type == o.type ? o : x],
    dirty: true,
  );

  void setRules({int? buffer, int? notice, int? window}) =>
      state = state.copyWith(
        bufferMinutes: buffer,
        noticeHours: notice,
        windowWeeks: window,
        dirty: true,
      );

  /// Saves to the server; members see the new times straight away.
  Future<void> save() async {
    final before = state;
    state = state.copyWith(dirty: false);
    final saved = await guard(before, () => api.saveAvailability(before));
    if (saved != null && ref.mounted) state = _saved = saved;
  }

  void discard() => state = _saved;
}

final availabilityProvider =
    NotifierProvider<AvailabilityNotifier, AvailabilityState>(
      AvailabilityNotifier.new,
    );

// ── Reports ───────────────────────────────────────────────────────────────

/// Counts for the last [days] days (no client content).
final proReportsProvider = FutureProvider.autoDispose.family<ProReport, int>(
  (ref, days) => ref.read(proApiProvider).reports(days),
);

// ── Settings, credentials, audit ──────────────────────────────────────────

class ProSettingsNotifier
    extends _ApiValue<(List<Credential>, Map<String, bool>)> {
  @override
  (List<Credential>, Map<String, bool>) get empty => (const [], const {});
  @override
  Future<(List<Credential>, Map<String, bool>)> fetch(ProApi api) =>
      api.settings();

  void setPref(String key, bool v) {
    final before = state;
    state = (state.$1, {...state.$2, key: v});
    if (key.startsWith('notify.')) guard(before, () => api.setPref(key, v));
  }
}

final proSettingsProvider =
    NotifierProvider<
      ProSettingsNotifier,
      (List<Credential>, Map<String, bool>)
    >(ProSettingsNotifier.new);

final credentialsProvider = Provider<List<Credential>>(
  (ref) => ref.watch(proSettingsProvider).$1,
);

/// Your own reads and changes of client records (from the audit log).
class AuditNotifier extends _ApiValue<List<AuditEntry>> {
  @override
  List<AuditEntry> get empty => const [];
  @override
  Future<List<AuditEntry>> fetch(ProApi api) => api.accessLog();
}

final auditProvider = NotifierProvider<AuditNotifier, List<AuditEntry>>(
  AuditNotifier.new,
);

class ProPrefsNotifier extends Notifier<Map<String, bool>> {
  static const _defaults = {
    'mfa': true,
    'notify.results': true,
    'notify.messages': true,
    'notify.consent': true,
    'notify.reminders': true,
    'notify.digest': false,
    'notify.email': true,
  };

  @override
  Map<String, bool> build() => {
    ..._defaults,
    ...ref.watch(proSettingsProvider).$2,
  };

  void set(String key, bool v) {
    state = {...state, key: v};
    ref.read(proSettingsProvider.notifier).setPref(key, v);
  }
}

final proPrefsProvider = NotifierProvider<ProPrefsNotifier, Map<String, bool>>(
  ProPrefsNotifier.new,
);
