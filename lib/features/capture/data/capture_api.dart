import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// Small repository over `/capture/*` and the capture-related consents
/// (`audio`, `video`, `clinical_sharing`). Returns plain JSON maps.
///
/// The app has no recorder yet, so it posts a simulated check-in (no file).
/// `POST /capture/check-ins/upload` takes a real WAV/WebM/Ogg file once a
/// recorder exists (needs multipart support in `ApiClient`).
class CaptureApi {
  const CaptureApi(this._api);
  final ApiClient _api;

  Future<Map<String, bool>> consents() async {
    final j = await _api.get('/consents') as Map<String, dynamic>;
    return (j['current'] as Map).map((k, v) => MapEntry('$k', v == true));
  }

  Future<void> setConsent(String purpose, bool granted) =>
      _api.put('/consents/$purpose', {'granted': granted, 'source': 'capture'});

  Future<Map<String, dynamic>> createSimulated({
    required bool video,
    required bool keep,
    required bool share,
    required bool hadNoise,
    required int seconds,
    required int questions,
  }) async =>
      await _api.post('/capture/check-ins', {
            'video': video,
            'keep': keep,
            'share': share,
            'had_noise': hadNoise,
            'seconds': seconds,
            'questions': questions,
          })
          as Map<String, dynamic>;

  Future<List<Map<String, dynamic>>> list() async {
    final j = await _api.get('/capture/check-ins') as Map<String, dynamic>;
    return (j['check_ins'] as List).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> review(String id) async =>
      await _api.get('/capture/check-ins/$id') as Map<String, dynamic>;

  Future<Map<String, dynamic>> setShared(String id, bool shared) async =>
      await _api.patch('/capture/check-ins/$id', {'shared': shared})
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> deleteRecording(String id) async =>
      await _api.delete('/capture/check-ins/$id/recording')
          as Map<String, dynamic>;

  Future<void> delete(String id) => _api.delete('/capture/check-ins/$id');
}

final captureApiProvider = Provider<CaptureApi>(
  (ref) => CaptureApi(ref.watch(apiClientProvider)),
);
