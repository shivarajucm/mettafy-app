import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/models/models.dart';
import 'wellness_api.dart';

/// Loading state of today's routine, kept beside the list so Home and the
/// assessment summary can keep reading a plain `List<RoutineItem>`.
class RoutineStatus {
  const RoutineStatus({
    this.loading = false,
    this.error,
    this.failure,
    this.failures = 0,
  });

  /// First load in progress (nothing to show yet).
  final bool loading;

  /// The routine couldn't be loaded.
  final ApiException? error;

  /// A change that didn't save (rolled back); [failures] counts them so a
  /// listener can toast each one.
  final String? failure;
  final int failures;
}

class RoutineStatusNotifier extends Notifier<RoutineStatus> {
  @override
  RoutineStatus build() => const RoutineStatus();

  void loading() => state = RoutineStatus(failures: state.failures);
  void ready() => state = RoutineStatus(failures: state.failures);
  void error(ApiException e) =>
      state = RoutineStatus(error: e, failures: state.failures);
  void failed(String message) =>
      state = RoutineStatus(failure: message, failures: state.failures + 1);
}

final routineStatusProvider =
    NotifierProvider<RoutineStatusNotifier, RoutineStatus>(
      RoutineStatusNotifier.new,
    );

/// Today's personalised routine from `/wellness/routine/today` (blueprint
/// §5.4, Appendix A). Consistency over intensity: skipping never penalises,
/// swapping keeps the slot, and a "minimum viable day" keeps one short
/// activity without losing the rest. Changes show instantly and roll back
/// with a message if the server can't save them.
class TodayRoutineNotifier extends Notifier<List<RoutineItem>> {
  Map<RoutineSlot, String> _ids = const {};
  bool _minimum = false;

  bool get isMinimumDay => _minimum;

  WellnessApi get _api => ref.read(wellnessApiProvider);

  @override
  List<RoutineItem> build() {
    // Only members have a routine; reload when someone else signs in.
    final member = ref.watch(
      sessionProvider.select(
        (s) => s.signedIn && s.role == AppRole.consumer ? s.userId : null,
      ),
    );
    _ids = const {};
    _minimum = false;
    if (member != null) Future.microtask(refresh);
    return const [];
  }

  /// Loads (or reloads) today's plan. The server creates it on first read.
  Future<void> refresh() async {
    if (!ref.mounted) return;
    final status = ref.read(routineStatusProvider.notifier);
    if (state.isEmpty) status.loading();
    try {
      final day = await _api.routineToday();
      if (!ref.mounted) return;
      _apply(day);
      status.ready();
    } on ApiException catch (e) {
      if (ref.mounted) status.error(e);
    }
  }

  void _apply(RoutineDay d) {
    _ids = d.ids;
    _minimum = d.minimumDay;
    state = d.items;
  }

  Future<void> _change(
    List<RoutineItem> optimistic,
    Future<RoutineDay> Function() save, {
    bool? minimum,
  }) async {
    final before = state;
    final beforeMinimum = _minimum;
    if (minimum != null) _minimum = minimum;
    state = optimistic;
    try {
      final d = await save();
      if (ref.mounted) _apply(d);
    } on ApiException catch (e) {
      if (!ref.mounted) return;
      _minimum = beforeMinimum;
      state = before;
      ref
          .read(routineStatusProvider.notifier)
          .failed(e.offline ? l10n.wellOfflineNotSaved : e.message);
    }
  }

  String? _id(int i) => i < state.length ? _ids[state[i].slot] : null;

  List<RoutineItem> _with(int i, RoutineItem Function(RoutineItem) f) => [
    for (var j = 0; j < state.length; j++) j == i ? f(state[j]) : state[j],
  ];

  Future<void> toggle(int i) async {
    final id = _id(i);
    if (id == null) return;
    final done = !state[i].done;
    await _change(
      _with(i, (r) => r.copyWith(done: done, skipped: false)),
      () => _api.itemAction(id, done ? 'done' : 'undone'),
    );
  }

  /// After a session: mark the routine item for [activityId] done.
  Future<void> complete(String activityId) async {
    final i = state.indexWhere((r) => r.activity.id == activityId);
    if (i < 0 || state[i].done) return;
    final id = _id(i)!;
    await _change(
      _with(i, (r) => r.copyWith(done: true, skipped: false)),
      () => _api.itemAction(id, 'done'),
    );
  }

  Future<void> skip(int i) async {
    final id = _id(i);
    if (id == null) return;
    await _change(
      _with(i, (r) => r.copyWith(skipped: true, done: false)),
      () => _api.itemAction(id, 'skip'),
    );
  }

  Future<void> unskip(int i) async {
    final id = _id(i);
    if (id == null) return;
    await _change(
      _with(i, (r) => r.copyWith(skipped: false)),
      () => _api.itemAction(id, 'unskip'),
    );
  }

  Future<void> swap(int i, Activity a) async {
    final id = _id(i);
    if (id == null) return;
    await _change(
      _with(i, (r) => r.copyWith(activity: a, done: false, skipped: false)),
      () => _api.swap(id, slug: a.id),
    );
  }

  /// "Not today → something shorter": the server picks a shorter or gentler
  /// practice for the slot (`POST /wellness/routine/items/{id}/swap` with no
  /// slug). False when it could not: nothing else fits today, or offline;
  /// the reason is reported through [routineStatusProvider].
  Future<bool> swapShorter(int i) async {
    final id = _id(i);
    if (id == null) return false;
    try {
      final d = await _api.swap(id);
      if (ref.mounted) _apply(d);
      return true;
    } on ApiException catch (e) {
      if (ref.mounted) {
        ref
            .read(routineStatusProvider.notifier)
            .failed(e.offline ? l10n.wellOfflineNotSaved : e.message);
      }
      return false;
    }
  }

  /// "Minimum viable day": keep only the shortest open item.
  Future<void> lighten() async {
    if (state.isEmpty || isMinimumDay) return;
    final open = state.where((r) => !r.done).toList();
    final pool = open.isEmpty ? state : open;
    final shortest = [...pool]
      ..sort((a, b) => a.activity.minutes.compareTo(b.activity.minutes));
    await _change([shortest.first], () => _api.minimumDay(true), minimum: true);
  }

  /// Brings back the full plan, keeping progress made on the lighter day.
  Future<void> restoreFullDay() async {
    if (!isMinimumDay) return;
    await _change(state, () => _api.minimumDay(false), minimum: false);
  }

  Future<void> setMinimumDay(bool on) => on ? lighten() : restoreFullDay();

  /// Edit mode: put [a] in [slot], or clear the slot when [a] is null.
  Future<void> setSlot(RoutineSlot slot, Activity? a) async {
    final rest = state.where((r) => r.slot != slot).toList();
    if (a != null) rest.add(RoutineItem(activity: a, slot: slot));
    rest.sort((x, y) => x.slot.index.compareTo(y.slot.index));
    await _change(rest, () => _api.setSlot(slot, a?.id), minimum: false);
  }
}

final todayRoutineProvider =
    NotifierProvider<TodayRoutineNotifier, List<RoutineItem>>(
      TodayRoutineNotifier.new,
    );

final routineDoneCountProvider = Provider<int>(
  (ref) => ref.watch(todayRoutineProvider).where((r) => r.done).length,
);

/// Whether minimum-effort day is on.
final minimumDayProvider = Provider<bool>((ref) {
  ref.watch(todayRoutineProvider);
  return ref.read(todayRoutineProvider.notifier).isMinimumDay;
});

/// Minutes still open today (not done, not skipped).
final routineMinutesLeftProvider = Provider<int>(
  (ref) => ref
      .watch(todayRoutineProvider)
      .where((r) => !r.done && !r.skipped)
      .fold(0, (a, r) => a + r.activity.minutes),
);

/// Activities that suit each slot, best match first, each with its reason
/// (blueprint §5.4 durations and intent). Never includes anything this
/// person asked us to stop suggesting.
final slotChoicesProvider = FutureProvider.family<List<Activity>, RoutineSlot>(
  (ref, slot) => ref.watch(wellnessApiProvider).slotChoices(slot),
);
