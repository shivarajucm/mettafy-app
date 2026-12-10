import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// Small repository over `/privacy/*`, `/consents`, the account endpoints
/// under `/me`, and the delete endpoints other modules already offer.
/// Returns plain JSON; the providers in this folder map it to models.
class PrivacyApi {
  const PrivacyApi(this._api);
  final ApiClient _api;

  // ── Consents ──
  Future<Map<String, dynamic>> consents() async =>
      await _api.get('/consents') as Map<String, dynamic>;

  Future<void> setConsent(String purpose, bool granted) => _api.put(
    '/consents/$purpose',
    {'granted': granted, 'source': 'settings'},
  );

  // ── Export ──
  Future<Map<String, dynamic>> exports() async =>
      await _api.get('/privacy/exports') as Map<String, dynamic>;

  Future<Map<String, dynamic>> requestExport() async =>
      await _api.post('/privacy/exports') as Map<String, dynamic>;

  Future<void> cancelExport(String id) =>
      _api.post('/privacy/exports/$id/cancel');

  /// The export document itself (JSON).
  Future<Map<String, dynamic>> downloadExport(String id) async =>
      await _api.get('/privacy/exports/$id/download') as Map<String, dynamic>;

  // ── What we hold, retention, who can see what ──
  Future<List<Map<String, dynamic>>> holdings() async {
    final j = await _api.get('/privacy/holdings') as Map<String, dynamic>;
    return (j['items'] as List).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> retention() async {
    final j = await _api.get('/privacy/retention') as Map<String, dynamic>;
    return (j['rules'] as List).cast<Map<String, dynamic>>();
  }

  Future<List<Map<String, dynamic>>> grants() async {
    final j = await _api.get('/privacy/grants') as Map<String, dynamic>;
    return (j['items'] as List).cast<Map<String, dynamic>>();
  }

  // ── Deletion ──
  Future<Map<String, dynamic>> deletion() async =>
      await _api.get('/privacy/deletion') as Map<String, dynamic>;

  Future<Map<String, dynamic>> cancelDeletion() async =>
      await _api.post('/privacy/deletion/cancel') as Map<String, dynamic>;

  // ── Quick deletes (each module's own endpoints) ──
  /// Deletes every kept recording; the check-in summaries stay.
  Future<int> deleteRecordings() async {
    final j = await _api.get('/capture/check-ins') as Map<String, dynamic>;
    var n = 0;
    for (final c in (j['check_ins'] as List).cast<Map<String, dynamic>>()) {
      if (c['recording_kept'] == true) {
        await _api.delete('/capture/check-ins/${c['id']}/recording');
        n++;
      }
    }
    return n;
  }

  Future<void> deleteConversations() => _api.delete('/companion/conversations');

  /// Deletes every screening result; shared copies go with them.
  Future<int> deleteScreeningResults() async {
    final j = await _api.get('/assessment/results') as Map<String, dynamic>;
    final rows = (j['results'] as List).cast<Map<String, dynamic>>();
    for (final r in rows) {
      await _api.delete('/assessment/results/${r['id']}');
    }
    return rows.length;
  }

  // ── Preferences, plan ──
  Future<void> putPreferences(String kind, Map<String, dynamic> value) =>
      _api.put('/privacy/preferences/$kind', value);

  Future<Map<String, dynamic>> plan() async =>
      await _api.get('/privacy/plan') as Map<String, dynamic>;

  // ── Account security ──
  Future<void> changePassword(String current, String next) =>
      _api.post('/me/password', {'current': current, 'new': next});

  /// Starts authenticator setup: `{secret, otpauth_uri}`.
  Future<Map<String, dynamic>> startTwoStep() async =>
      await _api.post('/me/mfa/setup') as Map<String, dynamic>;

  Future<void> confirmTwoStep(String code) =>
      _api.post('/me/mfa/confirm', {'code': code.trim()});
}

final privacyApiProvider = Provider<PrivacyApi>(
  (ref) => PrivacyApi(ref.watch(apiClientProvider)),
);
