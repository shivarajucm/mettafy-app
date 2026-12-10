import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/api_providers.dart';
import '../../../core/i18n/i18n.dart';
import 'crisis_line.dart';

/// ── Crisis contacts ─────────────────────────────────────────────────────────
/// Verified, regularly checked crisis information (blueprint §10.2). Shown to
/// everyone, signed in or not, on every plan.
///
/// The bundled wording is read from the app's own string tables when shown
/// (never from the network), so it follows the app language and is always
/// available offline and signed out.
@immutable
class CrisisContact {
  const CrisisContact({
    String? name,
    required this.number,
    String? detail,
    required this.icon,
  }) : _name = name,
       _detail = detail;

  /// Name as given by the server; null for the bundled entries.
  final String? _name;
  final String number;

  /// Detail as given by the server; the bundled wording for the same
  /// number is preferred (it is fuller and in the app language).
  final String? _detail;
  final IconData icon;

  String get name =>
      _name ??
      (number == '112' ? l10n.safetyEmergencyServicesName : crisisLine);

  String get detail => _bundledDetail(number) ?? _detail ?? '';

  String get actionLabel => l10n.safetyCallNumber(number);
}

String? _bundledDetail(String number) => switch (number) {
  '112' => l10n.safetyEmergencyServicesDetail,
  crisisLineNumber => l10n.safetyCrisisLineDetail,
  _ => null,
};

/// Bundled list: always available, offline and signed out.
const bundledCrisisContacts = [
  CrisisContact(number: '112', icon: Symbols.emergency),
  CrisisContact(
    name: crisisLine,
    number: crisisLineNumber,
    icon: Symbols.support_agent,
  ),
];

const _cacheKey = 'mf.crisis_resources';

List<CrisisContact> _fromJson(List<dynamic> rows) => [
  for (final r in rows.cast<Map<String, dynamic>>())
    if ('${r['number'] ?? ''}'.isNotEmpty)
      CrisisContact(
        name: '${r['name']}',
        number: '${r['number']}',
        // The fuller bundled wording for the same number wins (see detail).
        detail: '${r['detail'] ?? ''}',
        icon: '${r['number']}' == '112'
            ? Symbols.emergency
            : Symbols.support_agent,
      ),
];

/// Crisis contacts from `GET /safety/resources` (no sign-in). The list is
/// usable at once: the last copy saved on this device, else the bundled
/// one; the server's copy replaces it when it arrives. Crisis help never
/// waits on the network and never fails.
class CrisisContactsNotifier extends Notifier<List<CrisisContact>> {
  @override
  List<CrisisContact> build() {
    Future.microtask(_load);
    return bundledCrisisContacts;
  }

  Future<void> _load() async {
    SharedPreferences? prefs;
    try {
      prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheKey);
      if (cached != null) {
        final list = _fromJson(jsonDecode(cached) as List);
        if (list.isNotEmpty && ref.mounted) state = list;
      }
    } catch (_) {}
    try {
      final j =
          await ref.read(apiClientProvider).get('/safety/resources')
              as Map<String, dynamic>;
      final rows = j['resources'] as List;
      final list = _fromJson(rows);
      if (list.isEmpty) return;
      if (ref.mounted) state = list;
      await prefs?.setString(_cacheKey, jsonEncode(rows));
    } catch (_) {
      // Offline or server down: keep what we have.
    }
  }
}

final crisisContactsProvider =
    NotifierProvider<CrisisContactsNotifier, List<CrisisContact>>(
      CrisisContactsNotifier.new,
    );

/// A message the person can copy and send to someone they trust.
String get trustedMessage => l10n.safetyTrustedMessage;
