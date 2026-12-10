import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../domain/assessment_models.dart';
import 'assessment_api.dart';
import 'instrument_registry.dart';

export 'assessment_api.dart' show AssessSafety;

/// Assessment providers backed by the Mettafy API (`/assessment`). Screens
/// read these only. The server owns the registry, every score and every
/// result; the bundled registry is only a display fallback (icons, and
/// instrument text while the catalogue loads).

/// Reloads when a different person signs in.
String? _who(Ref ref) => ref.watch(sessionProvider.select((s) => s.userId));

// ── Connection status (drives the offline banner and error states) ─────────
@immutable
class AssessStatus {
  const AssessStatus({
    this.sessionsLoaded = false,
    this.historyLoaded = false,
    this.error,
    this.pending = 0,
  });

  final bool sessionsLoaded;
  final bool historyLoaded;

  /// Last failed call, cleared by the next successful one.
  final ApiException? error;

  /// Saves waiting to be sent (made while offline).
  final int pending;

  bool get offline => error?.offline ?? false;
  bool get loaded => sessionsLoaded && historyLoaded;

  AssessStatus copyWith({
    bool? sessionsLoaded,
    bool? historyLoaded,
    ApiException? error,
    bool clearError = false,
    int? pending,
  }) => AssessStatus(
    sessionsLoaded: sessionsLoaded ?? this.sessionsLoaded,
    historyLoaded: historyLoaded ?? this.historyLoaded,
    error: clearError ? null : (error ?? this.error),
    pending: pending ?? this.pending,
  );
}

class AssessStatusNotifier extends Notifier<AssessStatus> {
  @override
  AssessStatus build() {
    _who(ref);
    return const AssessStatus();
  }

  void ok() {
    if (state.error != null) state = state.copyWith(clearError: true);
  }

  void failed(ApiException e) => state = state.copyWith(error: e);
  void sessionsLoaded() => state = state.copyWith(sessionsLoaded: true);
  void historyLoaded() => state = state.copyWith(historyLoaded: true);
  void pending(int n) => state = state.copyWith(pending: n);

  /// "Retry" on the offline / error banner: send waiting saves, reload.
  Future<void> retry() async {
    await ref.read(assessSessionsProvider.notifier).flush();
    await Future.wait([
      ref.read(assessInstrumentsProvider.notifier).refresh(),
      ref.read(assessSessionsProvider.notifier).refresh(),
      ref.read(assessHistoryProvider.notifier).refresh(),
    ]);
  }
}

final assessStatusProvider =
    NotifierProvider<AssessStatusNotifier, AssessStatus>(
      AssessStatusNotifier.new,
    );

/// True when the last call could not reach the server.
final assessOfflineProvider = Provider<bool>(
  (ref) => ref.watch(assessStatusProvider).offline,
);

/// Runs [f], recording success or failure on the status. Rethrows.
Future<T> _track<T>(Ref ref, Future<T> Function() f) async {
  try {
    final v = await f();
    if (ref.mounted) ref.read(assessStatusProvider.notifier).ok();
    return v;
  } on ApiException catch (e) {
    if (ref.mounted) ref.read(assessStatusProvider.notifier).failed(e);
    rethrow;
  }
}

// ── Catalogue (from the server registry) ────────────────────────────────
@immutable
class AssessCatalogue {
  const AssessCatalogue(this.byId, this.order, {this.fromServer = false});
  final Map<String, Instrument> byId;
  final List<String> order;

  /// True once the server's list has loaded. The server leaves out checks
  /// not cleared for release, so only then does "missing" mean "not offered".
  final bool fromServer;
}

class AssessInstrumentsNotifier extends Notifier<AssessCatalogue> {
  @override
  AssessCatalogue build() {
    // Re-read in the new language (bundled wording, then the server's).
    ref.watch(languageProvider);
    if (_who(ref) != null) Future.microtask(refresh);
    return AssessCatalogue(
      {for (final i in InstrumentRegistry.all) i.id: i},
      [for (final i in InstrumentRegistry.catalogue) i.id],
    );
  }

  Future<void> refresh() async {
    try {
      final (list, order) = await _track(
        ref,
        () => ref.read(assessmentApiProvider).instruments(),
      );
      if (!ref.mounted) return;
      state = AssessCatalogue(
        {for (final i in list) i.id: i},
        order,
        fromServer: true,
      );
    } on ApiException {
      // Keep the bundled text; the banner explains.
    }
  }
}

final assessInstrumentsProvider =
    NotifierProvider<AssessInstrumentsNotifier, AssessCatalogue>(
      AssessInstrumentsNotifier.new,
    );

final assessCatalogueProvider = Provider<List<Instrument>>((ref) {
  final c = ref.watch(assessInstrumentsProvider);
  return [for (final id in c.order) ?c.byId[id]];
});

final lockedInstrumentsProvider = Provider<List<Instrument>>(
  (ref) => ref
      .watch(assessInstrumentsProvider)
      .byId
      .values
      .where((i) => i.locked)
      .toList(),
);

final instrumentProvider = Provider.family<Instrument?, String>(
  (ref, id) => ref
      .watch(assessInstrumentsProvider)
      .byId[InstrumentRegistry.renamed[id] ?? id],
);

/// Display hint only: is this answer on a safety item? Lets the supportive
/// interstitial appear at once, even offline. The server records the safety
/// event and forces the result to a professional review.
bool isSafetyAnswer(Instrument ins, int index, int value) {
  if (index < 0 || index >= ins.questions.length) return false;
  if (!ins.questions[index].safety) return false;
  final lowest = ins
      .optionsFor(index)
      .map((o) => o.value)
      .reduce((a, b) => a < b ? a : b);
  return value > lowest;
}

// ── Sessions in progress ────────────────────────────────────────────────
class AssessmentSessionsNotifier
    extends Notifier<Map<String, AssessmentSession>> {
  AssessmentApi get _api => ref.read(assessmentApiProvider);

  /// Saves run one at a time, in order. Saves made offline wait here.
  Future<void> _chain = Future.value();
  final List<Future<void> Function()> _waiting = [];

  @override
  Map<String, AssessmentSession> build() {
    _waiting.clear();
    if (_who(ref) != null) Future.microtask(refresh);
    return const {};
  }

  Future<void> refresh() async {
    try {
      final list = await _track(ref, _api.sessions);
      if (!ref.mounted) return;
      // Keep local positions for sessions with saves still waiting.
      state = {
        for (final s in list)
          s.instrumentId: _waiting.isEmpty ? s : (state[s.instrumentId] ?? s),
      };
      ref.read(assessStatusProvider.notifier).sessionsLoaded();
    } on ApiException {
      // Banner shows; keep what we have.
    }
  }

  void _set(AssessmentSession s) => state = {...state, s.instrumentId: s};

  /// Queues a save. Offline: it waits and is sent on retry.
  Future<void> _save(Future<void> Function() op) {
    final done = _chain.then((_) async {
      if (_waiting.isNotEmpty) {
        _waiting.add(op);
        _publishPending();
        return;
      }
      try {
        await _track(ref, op);
      } on ApiException catch (e) {
        if (!e.offline) rethrow;
        _waiting.add(op);
        _publishPending();
      }
    });
    _chain = done.catchError((_) {});
    return done;
  }

  void _publishPending() {
    if (ref.mounted) {
      ref.read(assessStatusProvider.notifier).pending(_waiting.length);
    }
  }

  /// Sends saves made while offline, in order.
  Future<void> flush() {
    final done = _chain.then((_) async {
      while (_waiting.isNotEmpty) {
        try {
          await _track(ref, _waiting.first);
        } on ApiException catch (e) {
          if (e.offline) break;
          // The server refused this one (e.g. expired session): drop it.
        }
        _waiting.removeAt(0);
      }
      _publishPending();
    });
    _chain = done.catchError((_) {});
    return done;
  }

  /// Starts (or resumes) a check after the consent ticks. Sharing ticked
  /// here records the `clinical_sharing` consent first.
  Future<void> start(String id, {bool shareConsent = false}) async {
    final s = await _track(ref, () async {
      if (shareConsent) await _api.allowSharing();
      return _api.start(id, share: shareConsent);
    });
    if (ref.mounted) _set(s);
  }

  /// Saves an answer. Returns crisis support when the server reports a
  /// safety response (it records the safety event on this same call).
  Future<AssessSafety?> answer(String id, int index, int value) async {
    final s = state[id];
    final sid = s?.sessionId;
    if (s == null || sid == null) return null;
    _set(
      s.copyWith(
        answers: {...s.answers, index: value},
        skipped: {...s.skipped}..remove(index),
        updatedAt: DateTime.now(),
      ),
    );
    AssessSafety? safety;
    await _save(() async {
      final (server, sf) = await _api.answer(sid, index, value);
      safety = sf;
      final now = state[id];
      if (now != null && ref.mounted) {
        _set(now.copyWith(safetyFlag: server.safetyFlag));
      }
    });
    return safety;
  }

  Future<void> skip(String id, int index) async {
    final s = state[id];
    final sid = s?.sessionId;
    if (s == null || sid == null) return;
    _set(
      s.copyWith(
        answers: {...s.answers}..remove(index),
        skipped: {...s.skipped, index},
        updatedAt: DateTime.now(),
      ),
    );
    await _save(() => _api.skip(sid, index));
  }

  Future<void> goTo(String id, int index) async {
    final s = state[id];
    final sid = s?.sessionId;
    if (s == null || sid == null) return;
    _set(s.copyWith(index: index, updatedAt: DateTime.now()));
    await _save(() => _api.move(sid, index));
  }

  /// Clears the saved answers. Restored if the server refuses.
  Future<void> discard(String id) async {
    final s = state[id];
    if (s == null) return;
    state = {...state}..remove(id);
    final sid = s.sessionId;
    if (sid == null) return;
    try {
      await _save(() => _api.discard(sid));
    } on ApiException catch (e) {
      if (!e.notFound && ref.mounted) _set(s);
      if (!e.notFound) rethrow;
    }
  }

  /// Sends any waiting saves, then asks the server to score the check.
  /// Throws [ApiException] (offline → the result waits).
  Future<AssessmentRecord> complete(String id) async {
    await flush();
    if (_waiting.isNotEmpty) {
      throw ApiException(0, l10n.assessErrorOffline);
    }
    final sid = state[id]?.sessionId;
    if (sid == null) {
      throw ApiException(404, l10n.assessErrorNoSession);
    }
    final record = await _track(ref, () => _api.finish(sid));
    if (ref.mounted) {
      state = {...state}..remove(id);
      ref.read(assessHistoryProvider.notifier).add(record);
    }
    return record;
  }
}

final assessSessionsProvider =
    NotifierProvider<
      AssessmentSessionsNotifier,
      Map<String, AssessmentSession>
    >(AssessmentSessionsNotifier.new);

// ── Completed results ───────────────────────────────────────────────────
class AssessmentHistoryNotifier extends Notifier<List<AssessmentRecord>> {
  AssessmentApi get _api => ref.read(assessmentApiProvider);

  @override
  List<AssessmentRecord> build() {
    if (_who(ref) != null) Future.microtask(refresh);
    return const [];
  }

  Future<void> refresh() async {
    try {
      final list = await _track(ref, () => _api.results());
      if (!ref.mounted) return;
      state = list;
      ref.read(assessStatusProvider.notifier).historyLoaded();
    } on ApiException {
      // Banner shows; keep what we have.
    }
  }

  void add(AssessmentRecord r) =>
      state = [r, ...state.where((x) => x.id != r.id)];

  void _replace(AssessmentRecord r) =>
      state = [for (final x in state) x.id == r.id ? r : x];

  /// Optimistic; restored (and rethrown) if the server refuses.
  Future<void> delete(String id) async {
    final before = state;
    state = state.where((r) => r.id != id).toList();
    try {
      await _track(ref, () => _api.deleteResult(id));
    } on ApiException {
      if (ref.mounted) state = before;
      rethrow;
    }
  }

  /// Sharing needs explicit agreement each time; recorded as consent.
  Future<void> share(String id, {String? professionalId}) async {
    final r = await _track(
      ref,
      () => _api.share(id, professionalId: professionalId),
    );
    if (ref.mounted) _replace(r);
  }

  /// Optimistic; restored (and rethrown) if the server refuses.
  Future<void> stopSharing(String id) async {
    final before = state;
    state = [for (final r in state) r.id == id ? r.withSharing(null) : r];
    try {
      final r = await _track(ref, () => _api.stopSharing(id));
      if (ref.mounted) _replace(r);
    } on ApiException {
      if (ref.mounted) state = before;
      rethrow;
    }
  }
}

final assessHistoryProvider =
    NotifierProvider<AssessmentHistoryNotifier, List<AssessmentRecord>>(
      AssessmentHistoryNotifier.new,
    );

/// Newest result for an instrument, if any.
final latestRecordProvider = Provider.family<AssessmentRecord?, String>((
  ref,
  instrumentId,
) {
  final list =
      ref
          .watch(assessHistoryProvider)
          .where((r) => r.instrumentId == instrumentId)
          .toList()
        ..sort((a, b) => b.completedAt.compareTo(a.completedAt));
  return list.isEmpty ? null : list.first;
});

/// One check to suggest next, and why (every recommendation explains itself).
/// The rule runs on the server (`/assessment/suggested`).
class AssessSuggestion {
  const AssessSuggestion(this.instrument, this.reason);
  final Instrument instrument;
  final String reason;
}

final _suggestionFetch = FutureProvider<AssessSuggestion?>((ref) async {
  if (_who(ref) == null) return null;
  // Ask again when results or the set of checks in progress change.
  ref.watch(assessHistoryProvider.select((h) => h.map((r) => r.id).join()));
  ref.watch(
    assessSessionsProvider.select((m) => (m.keys.toList()..sort()).join()),
  );
  final s = await ref.read(assessmentApiProvider).suggested();
  if (s == null) return null;
  final ins = ref.read(instrumentProvider(s.instrumentId));
  return ins == null ? null : AssessSuggestion(ins, s.reason);
});

final assessSuggestionProvider = Provider<AssessSuggestion?>(
  (ref) => ref.watch(_suggestionFetch).value,
);
