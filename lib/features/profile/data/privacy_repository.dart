import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../care/data/care_repository.dart' show myProfessionalNameProvider;
import 'privacy_api.dart';

/// ── Consents ────────────────────────────────────────────────────────────────
/// One record per processing purpose (blueprint §14.1): understandable,
/// granular, recorded and revocable. Keys match the backend's `/consents`.
enum ConsentPurpose {
  account('account', Symbols.person, required: true),
  personalisation('trends', Symbols.tune),
  clinicalSharing('clinical_sharing', Symbols.stethoscope),
  aiProcessing('ai_processing', Symbols.blur_on),
  audio('audio', Symbols.mic),
  video('video', Symbols.videocam),
  reminders('reminders', Symbols.notifications),
  improvement('research', Symbols.insights);

  const ConsentPurpose(this.key, this.icon, {this.required = false});

  /// Backend purpose key.
  final String key;
  final IconData icon;

  /// Needed for the account to exist; revoked only by deleting the account.
  final bool required;

  String get title => switch (this) {
    ConsentPurpose.account => l10n.profConsentAccountTitle,
    ConsentPurpose.personalisation => l10n.profConsentPersonalisationTitle,
    ConsentPurpose.clinicalSharing => l10n.profConsentClinicalTitle,
    ConsentPurpose.aiProcessing => l10n.profConsentAiTitle,
    ConsentPurpose.audio => l10n.profConsentAudioTitle,
    ConsentPurpose.video => l10n.profConsentVideoTitle,
    ConsentPurpose.reminders => l10n.profConsentRemindersTitle,
    ConsentPurpose.improvement => l10n.profConsentImprovementTitle,
  };

  /// The description with the person's professional filled in.
  String describe(String professional) => switch (this) {
    ConsentPurpose.account => l10n.profConsentAccountBody,
    ConsentPurpose.personalisation => l10n.profConsentPersonalisationBody,
    ConsentPurpose.clinicalSharing => l10n.profConsentClinicalBody(
      professional,
    ),
    ConsentPurpose.aiProcessing => l10n.profConsentAiBody,
    ConsentPurpose.audio => l10n.profConsentAudioBody,
    ConsentPurpose.video => l10n.profConsentVideoBody,
    ConsentPurpose.reminders => l10n.profConsentRemindersBody,
    ConsentPurpose.improvement => l10n.profConsentImprovementBody,
  };

  static ConsentPurpose? byKey(String k) {
    for (final p in values) {
      if (p.key == k) return p;
    }
    return null;
  }
}

/// The professional's name, or "your professional" before any booking.
final professionalLabelProvider = Provider<String>((ref) {
  ref.watch(languageProvider);
  return ref.watch(myProfessionalNameProvider) ?? l10n.profYourProfessional;
});

@immutable
class ConsentEvent {
  const ConsentEvent(this.purpose, this.at, this.granted, this.source);
  final ConsentPurpose purpose;
  final DateTime at;
  final bool granted;

  /// Backend source key: "onboarding", "settings", "booking"…
  final String source;

  /// Where the choice was made: "Onboarding", "Settings", "Booking"…
  String get via => switch (source) {
    'onboarding' => l10n.profViaOnboarding,
    'settings' || '' => l10n.profViaSettings,
    'capture' => l10n.profViaVoiceCheckIn,
    'booking' || 'care' => l10n.profViaBooking,
    'companion' => l10n.profViaCompanion,
    _ => source[0].toUpperCase() + source.substring(1).replaceAll('_', ' '),
  };
}

@immutable
class ConsentsState {
  const ConsentsState(this.granted, this.events);
  final Map<ConsentPurpose, bool> granted;

  /// Append-only audit trail, newest last.
  final List<ConsentEvent> events;

  bool isOn(ConsentPurpose p) => granted[p] ?? false;

  List<ConsentEvent> historyOf(ConsentPurpose p) => [
    for (final e in events.reversed)
      if (e.purpose == p) e,
  ];

  ConsentEvent? lastOf(ConsentPurpose p) {
    final h = historyOf(p);
    return h.isEmpty ? null : h.first;
  }

  factory ConsentsState.fromJson(Map<String, dynamic> j) {
    final current = (j['current'] as Map).cast<String, dynamic>();
    final history = (j['history'] as List).cast<Map<String, dynamic>>();
    return ConsentsState(
      {
        for (final p in ConsentPurpose.values)
          p: current[p.key] == true || (p.required && current[p.key] != false),
      },
      [
        // The API returns newest first; keep newest last here.
        for (final h in history.reversed)
          if (ConsentPurpose.byKey(h['purpose'] as String) case final p?)
            ConsentEvent(
              p,
              DateTime.parse(h['at'] as String).toLocal(),
              h['granted'] == true,
              h['source'] as String? ?? '',
            ),
      ],
    );
  }
}

class ConsentsNotifier extends AsyncNotifier<ConsentsState> {
  PrivacyApi get _api => ref.read(privacyApiProvider);

  @override
  Future<ConsentsState> build() async {
    ref.watch(sessionProvider.select((s) => s.userId));
    return ConsentsState.fromJson(await _api.consents());
  }

  /// Records a new choice; optimistic, rolled back (and rethrown) on
  /// failure. Required purposes cannot be revoked here.
  Future<void> set(ConsentPurpose p, bool on) async {
    final before = state.value;
    if (before == null) return;
    if (p.required && !on) return;
    if (before.isOn(p) == on) return;
    state = AsyncData(
      ConsentsState(
        {...before.granted, p: on},
        [...before.events, ConsentEvent(p, DateTime.now(), on, 'settings')],
      ),
    );
    try {
      await _api.setConsent(p.key, on);
    } catch (_) {
      if (ref.mounted) state = AsyncData(before);
      rethrow;
    }
  }
}

final consentsProvider = AsyncNotifierProvider<ConsentsNotifier, ConsentsState>(
  ConsentsNotifier.new,
);

/// ── Retention ───────────────────────────────────────────────────────────────
@immutable
class RetentionRule {
  const RetentionRule(this.dataType, this.icon, this.keptFor, this.detail);
  final String dataType;
  final IconData icon;
  final String keptFor;
  final String detail;
}

IconData _retentionIcon(String key) => switch (key) {
  'recordings' => Symbols.mic,
  'conversations' => Symbols.forum,
  'check_ins' => Symbols.mood,
  'screening_results' => Symbols.assignment,
  'unfinished_checks' => Symbols.pending_actions,
  'exports' => Symbols.download,
  'account' => Symbols.delete_forever,
  'unfinished_signup' => Symbols.person_off,
  'clinical_notes' => Symbols.clinical_notes,
  'payments' => Symbols.receipt_long,
  'audit' => Symbols.policy,
  _ => Symbols.folder,
};

/// Shown when the schedule can't be loaded (offline).
List<RetentionRule> _bundledRetention() => [
  RetentionRule(
    l10n.profRetRecordings,
    Symbols.mic,
    l10n.profRetRecordingsKept,
    l10n.profRetRecordingsDetail,
  ),
  RetentionRule(
    l10n.profRetConversations,
    Symbols.forum,
    l10n.profRetConversationsKept,
    l10n.profRetConversationsDetail,
  ),
  RetentionRule(
    l10n.profRetCheckIns,
    Symbols.mood,
    l10n.profRetWhileOpen,
    l10n.profRetDeletedWithAccount,
  ),
  RetentionRule(
    l10n.profRetScreening,
    Symbols.assignment,
    l10n.profRetWhileOpen,
    l10n.profRetDeletedWithAccount,
  ),
  RetentionRule(
    l10n.profRetClinicalNotes,
    Symbols.clinical_notes,
    l10n.profRetClinicalNotesKept,
    l10n.profRetClinicalNotesDetail,
  ),
];

final retentionProvider = FutureProvider<List<RetentionRule>>((ref) async {
  ref.watch(languageProvider);
  try {
    final rows = await ref.read(privacyApiProvider).retention();
    return [
      for (final r in rows)
        RetentionRule(
          r['data_type'] as String,
          _retentionIcon(r['key'] as String),
          r['kept_for'] as String,
          r['detail'] as String,
        ),
    ];
  } catch (_) {
    return _bundledRetention();
  }
});

/// ── Who can see what ────────────────────────────────────────────────────────
@immutable
class VisibilityRule {
  const VisibilityRule(this.who, this.icon, this.sees, this.never);
  final String who;
  final IconData icon;
  final String sees;
  final String? never;
}

final visibilityProvider = Provider<List<VisibilityRule>>((ref) {
  ref.watch(languageProvider);
  return [
    VisibilityRule(l10n.profSeeYou, Symbols.person, l10n.profSeeYouSees, null),
    VisibilityRule(
      l10n.profSeePro,
      Symbols.stethoscope,
      l10n.profSeeProSees,
      l10n.profSeeProNever,
    ),
    VisibilityRule(
      l10n.profSeeAi,
      Symbols.blur_on,
      l10n.profSeeAiSees,
      l10n.profSeeAiNever,
    ),
    VisibilityRule(
      l10n.profSeeAdmins,
      Symbols.admin_panel_settings,
      l10n.profSeeAdminsSees,
      l10n.profSeeAdminsNever,
    ),
    VisibilityRule(
      l10n.profSeeOthers,
      Symbols.domain,
      l10n.profSeeOthersSees,
      l10n.profSeeOthersNever,
    ),
  ];
});

/// A professional who can see something right now (`/privacy/grants`).
@immutable
class ProfessionalGrant {
  const ProfessionalGrant({
    required this.name,
    required this.state,
    required this.categories,
    this.expiresAt,
    this.appointmentCode,
  });

  final String name;

  /// active | expiring | paused
  final String state;
  final List<String> categories;
  final DateTime? expiresAt;
  final String? appointmentCode;

  bool get paused => state == 'paused';

  String get categoriesLabel => categories.isEmpty
      ? l10n.profGrantNothing
      : categories
            .map(
              (c) => switch (c) {
                'screening_results' => l10n.profGrantCatScreening,
                'trends' => l10n.profGrantCatTrends,
                'ai_summary' => l10n.profGrantCatAiSummaries,
                'check_ins' => l10n.profGrantCatCheckIns,
                _ => c.replaceAll('_', ' '),
              },
            )
            .join(', ');
}

final grantsProvider = FutureProvider<List<ProfessionalGrant>>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  final rows = await ref.read(privacyApiProvider).grants();
  return [
    for (final g in rows)
      ProfessionalGrant(
        name: g['name'] as String,
        state: g['state'] as String,
        categories: (g['categories'] as List).cast<String>(),
        expiresAt: g['expires_at'] == null
            ? null
            : DateTime.parse(g['expires_at'] as String).toLocal(),
        appointmentCode: g['appointment_code'] as String?,
      ),
  ];
});

/// ── Data held (Data access) ─────────────────────────────────────────────────
@immutable
class DataHolding {
  const DataHolding(this.key, this.label, this.count, this.summary, this.icon);
  final String key;
  final String label;
  final int count;

  /// "42 entries"
  final String summary;
  final IconData icon;
}

IconData _holdingIcon(String key) => switch (key) {
  'profile' => Symbols.person,
  'check_ins' => Symbols.mood,
  'screening_results' => Symbols.assignment,
  'conversations' => Symbols.forum,
  'recordings' => Symbols.mic,
  'capture_check_ins' => Symbols.graphic_eq,
  'practice_sessions' => Symbols.self_improvement,
  'sleep' => Symbols.bedtime,
  'appointments' => Symbols.calendar_month,
  'consents' => Symbols.fact_check,
  _ => Symbols.folder,
};

final dataHoldingsProvider = FutureProvider<List<DataHolding>>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  final rows = await ref.read(privacyApiProvider).holdings();
  return [
    for (final h in rows)
      DataHolding(
        h['key'] as String,
        h['label'] as String,
        (h['count'] as num).toInt(),
        h['summary'] as String,
        _holdingIcon(h['key'] as String),
      ),
  ];
});

/// Quick deletes. Check-ins have no delete endpoint yet, so they are not
/// offered here (they go with the account).
enum QuickDelete { recordings, conversations, screeningResults }

/// ── Export / delete requests ────────────────────────────────────────────────
enum ExportStatus { none, preparing, ready }

@immutable
class DataRequests {
  const DataRequests({
    this.export = ExportStatus.none,
    this.exportId,
    this.exportRequestedAt,
    this.exportExpiresAt,
    this.included = const [],
    this.notIncluded = const [],
    this.deleteRequestedAt,
    this.deleteOn,
  });

  final ExportStatus export;
  final String? exportId;
  final DateTime? exportRequestedAt;
  final DateTime? exportExpiresAt;

  /// Labels of the sections in the export, and those not included yet.
  final List<String> included;
  final List<String> notIncluded;

  final DateTime? deleteRequestedAt;

  /// Deletion completes 30 days after the request unless cancelled.
  final DateTime? deleteOn;

  bool get deletePending => deleteOn != null;
}

DateTime? _date(Object? v) =>
    v == null ? null : DateTime.parse(v as String).toLocal();

class DataRequestsNotifier extends AsyncNotifier<DataRequests> {
  PrivacyApi get _api => ref.read(privacyApiProvider);

  @override
  Future<DataRequests> build() async {
    final uid = ref.watch(sessionProvider.select((s) => s.userId));
    if (uid == null) return const DataRequests();
    final results = await Future.wait([_api.exports(), _api.deletion()]);
    return _from(results[0], results[1]);
  }

  static DataRequests _from(
    Map<String, dynamic> exports,
    Map<String, dynamic> deletion,
  ) {
    final open = exports['open'] as Map<String, dynamic>?;
    List<String> labels(Object? v) => [
      for (final x in (v as List? ?? const []).cast<Map<String, dynamic>>())
        x['label'] as String,
    ];
    return DataRequests(
      export: switch (open?['status']) {
        'preparing' => ExportStatus.preparing,
        'ready' => ExportStatus.ready,
        _ => ExportStatus.none,
      },
      exportId: open?['id'] as String?,
      exportRequestedAt: _date(open?['requested_at']),
      exportExpiresAt: _date(open?['expires_at']),
      included: labels(open?['included']),
      notIncluded: labels(open?['not_included']),
      deleteRequestedAt: deletion['pending'] == true
          ? _date(deletion['requested_at'])
          : null,
      deleteOn: deletion['pending'] == true
          ? _date(deletion['delete_on'])
          : null,
    );
  }

  Future<void> _reload() async {
    final results = await Future.wait([_api.exports(), _api.deletion()]);
    if (ref.mounted) state = AsyncData(_from(results[0], results[1]));
  }

  Future<void> requestExport() async {
    await _api.requestExport();
    await _reload();
  }

  /// Checks whether a preparing export is ready.
  Future<void> refresh() => _reload();

  Future<void> cancelExport() async {
    final id = state.value?.exportId;
    if (id == null) return;
    await _api.cancelExport(id);
    await _reload();
  }

  /// The export document (JSON).
  Future<Map<String, dynamic>> download() async {
    final id = state.value?.exportId;
    if (id == null) throw StateError('No export');
    return _api.downloadExport(id);
  }

  Future<void> cancelDelete() async {
    await _api.cancelDeletion();
    await _reload();
  }

  Future<void> quickDelete(QuickDelete what) async {
    switch (what) {
      case QuickDelete.recordings:
        await _api.deleteRecordings();
      case QuickDelete.conversations:
        await _api.deleteConversations();
      case QuickDelete.screeningResults:
        await _api.deleteScreeningResults();
    }
    ref.invalidate(dataHoldingsProvider);
  }
}

final dataRequestsProvider =
    AsyncNotifierProvider<DataRequestsNotifier, DataRequests>(
      DataRequestsNotifier.new,
    );
