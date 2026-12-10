import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/accessibility/a11y_prefs.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import 'privacy_api.dart';

export '../../../core/accessibility/a11y_prefs.dart';

/// Preferences live in the account (`users.profile`), saved through
/// `PUT /privacy/preferences/{kind}` (validated server-side), so they follow
/// the person to every device.

/// ── Notifications ───────────────────────────────────────────────────────────
enum ReminderSlot {
  morning('morning', Symbols.wb_twilight, TimeOfDay(hour: 8, minute: 0)),
  midday('midday', Symbols.light_mode, TimeOfDay(hour: 13, minute: 0)),
  evening('evening', Symbols.wb_sunny, TimeOfDay(hour: 18, minute: 30)),
  windDown('wind_down', Symbols.bedtime, TimeOfDay(hour: 22, minute: 15));

  const ReminderSlot(this.key, this.icon, this.defaultTime);
  final String key;
  final IconData icon;
  final TimeOfDay defaultTime;

  String get label => switch (this) {
    ReminderSlot.morning => l10n.profSlotMorning,
    ReminderSlot.midday => l10n.profSlotMidday,
    ReminderSlot.evening => l10n.profSlotEvening,
    ReminderSlot.windDown => l10n.profSlotWindDown,
  };

  String get detail => switch (this) {
    ReminderSlot.morning => l10n.profSlotMorningDetail,
    ReminderSlot.midday => l10n.profSlotMiddayDetail,
    ReminderSlot.evening => l10n.profSlotEveningDetail,
    ReminderSlot.windDown => l10n.profSlotWindDownDetail,
  };
}

enum NotifyTopic {
  appointments,
  results,
  insights,
  companion;

  String get label => switch (this) {
    NotifyTopic.appointments => l10n.profTopicAppointments,
    NotifyTopic.results => l10n.profTopicResults,
    NotifyTopic.insights => l10n.profTopicInsights,
    NotifyTopic.companion => l10n.profTopicCompanion,
  };

  String get detail => switch (this) {
    NotifyTopic.appointments => l10n.profTopicAppointmentsDetail,
    NotifyTopic.results => l10n.profTopicResultsDetail,
    NotifyTopic.insights => l10n.profTopicInsightsDetail,
    NotifyTopic.companion => l10n.profTopicCompanionDetail,
  };
}

String _hhmm(TimeOfDay t) =>
    '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

TimeOfDay? _time(Object? v) {
  if (v is! String) return null;
  final p = v.split(':');
  if (p.length != 2) return null;
  final h = int.tryParse(p[0]), m = int.tryParse(p[1]);
  if (h == null || m == null) return null;
  return TimeOfDay(hour: h, minute: m);
}

@immutable
class NotificationPrefs {
  const NotificationPrefs({
    required this.slots,
    required this.times,
    required this.topics,
    this.pauseAll = false,
    this.quietHours = true,
    this.quietStart = const TimeOfDay(hour: 22, minute: 30),
    this.quietEnd = const TimeOfDay(hour: 7, minute: 0),
  });

  final Map<ReminderSlot, bool> slots;
  final Map<ReminderSlot, TimeOfDay> times;
  final Map<NotifyTopic, bool> topics;
  final bool pauseAll;
  final bool quietHours;
  final TimeOfDay quietStart;
  final TimeOfDay quietEnd;

  static const _defaultSlots = {
    ReminderSlot.morning: true,
    ReminderSlot.midday: false,
    ReminderSlot.evening: true,
    ReminderSlot.windDown: true,
  };
  static const _defaultTopics = {
    NotifyTopic.appointments: true,
    NotifyTopic.results: true,
    NotifyTopic.insights: true,
    NotifyTopic.companion: false,
  };

  /// From `profile["notifications"]`; before that exists, from the
  /// onboarding answer (`profile["reminders"]["slots"]`).
  factory NotificationPrefs.fromProfile(Map<String, dynamic> profile) {
    final j = profile['notifications'];
    if (j is Map) {
      final slots = (j['slots'] as Map?) ?? const {};
      final quiet = (j['quiet_hours'] as Map?) ?? const {};
      final topics = (j['topics'] as Map?) ?? const {};
      return NotificationPrefs(
        slots: {
          for (final s in ReminderSlot.values)
            s: (slots[s.key] as Map?)?['on'] as bool? ?? _defaultSlots[s]!,
        },
        times: {
          for (final s in ReminderSlot.values)
            s: _time((slots[s.key] as Map?)?['time']) ?? s.defaultTime,
        },
        topics: {
          for (final t in NotifyTopic.values)
            t: topics[t.name] as bool? ?? _defaultTopics[t]!,
        },
        pauseAll: j['pause_all'] as bool? ?? false,
        quietHours: quiet['on'] as bool? ?? true,
        quietStart:
            _time(quiet['start']) ?? const TimeOfDay(hour: 22, minute: 30),
        quietEnd: _time(quiet['end']) ?? const TimeOfDay(hour: 7, minute: 0),
      );
    }
    final onboarding = profile['reminders'];
    final chosen = onboarding is Map && onboarding['slots'] is List
        ? (onboarding['slots'] as List).map((e) => '$e').toSet()
        : null;
    return NotificationPrefs(
      slots: {
        for (final s in ReminderSlot.values)
          s: chosen == null
              ? _defaultSlots[s]!
              : (chosen.contains(s.key) ||
                    (s == ReminderSlot.windDown && _defaultSlots[s]!)),
      },
      times: {for (final s in ReminderSlot.values) s: s.defaultTime},
      topics: _defaultTopics,
      pauseAll: onboarding is Map && onboarding['routine'] == false,
    );
  }

  Map<String, dynamic> toJson() => {
    'pause_all': pauseAll,
    'slots': {
      for (final s in ReminderSlot.values)
        s.key: {
          'on': slots[s] ?? false,
          'time': _hhmm(times[s] ?? s.defaultTime),
        },
    },
    'quiet_hours': {
      'on': quietHours,
      'start': _hhmm(quietStart),
      'end': _hhmm(quietEnd),
    },
    'topics': {for (final t in NotifyTopic.values) t.name: topics[t] ?? false},
  };

  NotificationPrefs copyWith({
    Map<ReminderSlot, bool>? slots,
    Map<ReminderSlot, TimeOfDay>? times,
    Map<NotifyTopic, bool>? topics,
    bool? pauseAll,
    bool? quietHours,
    TimeOfDay? quietStart,
    TimeOfDay? quietEnd,
  }) => NotificationPrefs(
    slots: slots ?? this.slots,
    times: times ?? this.times,
    topics: topics ?? this.topics,
    pauseAll: pauseAll ?? this.pauseAll,
    quietHours: quietHours ?? this.quietHours,
    quietStart: quietStart ?? this.quietStart,
    quietEnd: quietEnd ?? this.quietEnd,
  );
}

/// Saving state for a preferences panel: shown as a quiet line, never a
/// blocker (the change already applies on this device).
enum PrefsSave { idle, saving, saved, failed }

/// Debounced save of one preference kind.
class _Saver {
  _Saver(this.ref, this.kind, this.onState);
  final Ref ref;
  final String kind;
  final void Function(PrefsSave) onState;
  Timer? _timer;

  void schedule(Map<String, dynamic> Function() value) {
    _timer?.cancel();
    onState(PrefsSave.saving);
    _timer = Timer(const Duration(milliseconds: 600), () async {
      if (!ref.read(sessionProvider).signedIn) return onState(PrefsSave.idle);
      try {
        await ref.read(privacyApiProvider).putPreferences(kind, value());
      } catch (_) {
        return onState(PrefsSave.failed);
      }
      onState(PrefsSave.saved);
      // Keep the session's copy of the profile in step.
      try {
        await ref.read(sessionProvider.notifier).refreshMe();
      } catch (_) {}
    });
  }

  void dispose() => _timer?.cancel();
}

class PrefsSaveNotifier extends Notifier<PrefsSave> {
  @override
  PrefsSave build() => PrefsSave.idle;
  void set(PrefsSave s) => state = s;
}

final notificationSaveProvider = NotifierProvider<PrefsSaveNotifier, PrefsSave>(
  PrefsSaveNotifier.new,
);
final accessibilitySaveProvider =
    NotifierProvider<PrefsSaveNotifier, PrefsSave>(PrefsSaveNotifier.new);

class NotificationPrefsNotifier extends Notifier<NotificationPrefs> {
  late _Saver _saver;

  @override
  NotificationPrefs build() {
    ref.watch(sessionProvider.select((s) => s.userId));
    _saver = _Saver(
      ref,
      'notifications',
      (s) => ref.read(notificationSaveProvider.notifier).set(s),
    );
    ref.onDispose(_saver.dispose);
    return NotificationPrefs.fromProfile(ref.read(sessionProvider).profile);
  }

  void _set(NotificationPrefs next) {
    state = next;
    _saver.schedule(() => state.toJson());
  }

  void setSlot(ReminderSlot s, bool on) =>
      _set(state.copyWith(slots: {...state.slots, s: on}));
  void setTime(ReminderSlot s, TimeOfDay t) =>
      _set(state.copyWith(times: {...state.times, s: t}));
  void setTopic(NotifyTopic t, bool on) =>
      _set(state.copyWith(topics: {...state.topics, t: on}));
  void setPauseAll(bool v) => _set(state.copyWith(pauseAll: v));
  void setQuietHours(bool v) => _set(state.copyWith(quietHours: v));
  void setQuietStart(TimeOfDay t) => _set(state.copyWith(quietStart: t));
  void setQuietEnd(TimeOfDay t) => _set(state.copyWith(quietEnd: t));
}

final notificationPrefsProvider =
    NotifierProvider<NotificationPrefsNotifier, NotificationPrefs>(
      NotificationPrefsNotifier.new,
    );

/// ── Accessibility ───────────────────────────────────────────────────────────
/// The live values are `a11yPrefsProvider` (core), applied app-wide. These
/// helpers convert to and from `profile["accessibility"]`.

/// Text sizes offered (tested at 1.0, 1.3 and 2.0 per the handoff).
const textScaleSteps = <double>[0.9, 1.0, 1.15, 1.3, 1.5, 2.0];

Map<String, dynamic> a11yToJson(A11yPrefs a) => {
  'text_scale': a.textScale,
  'reduce_motion': a.reduceMotion,
  'captions': a.captions,
  'transcripts': a.transcripts,
  'high_contrast': a.highContrast,
  'haptics': a.haptics,
  'breath_count': a.breathCount,
};

/// From `profile["accessibility"]`; before that exists, from the
/// onboarding answer (`profile["access"]`).
A11yPrefs a11yFromProfile(Map<String, dynamic> profile) {
  const d = A11yPrefs();
  final j = profile['accessibility'];
  if (j is Map) {
    final scale = (j['text_scale'] as num?)?.toDouble() ?? d.textScale;
    return A11yPrefs(
      textScale: textScaleSteps.reduce(
        (a, b) => (a - scale).abs() <= (b - scale).abs() ? a : b,
      ),
      reduceMotion: j['reduce_motion'] as bool? ?? d.reduceMotion,
      captions: j['captions'] as bool? ?? d.captions,
      transcripts: j['transcripts'] as bool? ?? d.transcripts,
      highContrast: j['high_contrast'] as bool? ?? d.highContrast,
      haptics: j['haptics'] as bool? ?? d.haptics,
      breathCount: j['breath_count'] as bool? ?? d.breathCount,
    );
  }
  final o = profile['access'];
  if (o is Map) {
    return d.copyWith(
      textScale: o['larger_text'] == true ? 1.15 : null,
      reduceMotion: o['reduce_motion'] as bool?,
      captions: o['captions'] as bool?,
    );
  }
  return d;
}

/// Saves accessibility changes to the account (debounced).
class AccessibilitySaver extends Notifier<void> {
  late _Saver _saver;

  @override
  void build() {
    _saver = _Saver(
      ref,
      'accessibility',
      (s) => ref.read(accessibilitySaveProvider.notifier).set(s),
    );
    ref.onDispose(_saver.dispose);
  }

  /// Applies at once (app-wide) and saves to the account.
  void update(A11yPrefs Function(A11yPrefs) f) {
    ref.read(a11yPrefsProvider.notifier).update(f);
    _saver.schedule(() => a11yToJson(ref.read(a11yPrefsProvider)));
  }
}

final accessibilitySaverProvider = NotifierProvider<AccessibilitySaver, void>(
  AccessibilitySaver.new,
);

/// Restores the person's accessibility choices from their account when they
/// sign in (and returns to defaults on sign-out), so they apply on every
/// device. Keep it alive by watching it from the app root:
/// `ref.watch(profilePrefsSyncProvider)` in `MettafyApp.build`. The profile
/// and settings screens also watch it.
final profilePrefsSyncProvider = Provider<void>((ref) {
  void apply(String? uid) {
    final session = ref.read(sessionProvider);
    final next = uid == null
        ? const A11yPrefs()
        : a11yFromProfile(session.profile);
    ref.read(a11yPrefsProvider.notifier).update((_) => next);
  }

  ref.listen<String?>(sessionProvider.select((s) => s.userId), (prev, next) {
    if (prev != next) apply(next);
  });
  // Already signed in when first read (e.g. restored session).
  final uid = ref.read(sessionProvider).userId;
  if (uid != null) {
    Future.microtask(() => apply(ref.read(sessionProvider).userId));
  }
});
