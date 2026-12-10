import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// Small repository over `/companion/*` and the `ai_processing` consent.
/// Returns plain JSON maps; `companion_repository.dart` maps them to models.
///
/// The plain POST for a message returns the whole reply at once (Flutter web's
/// `http` cannot stream); the app reveals it word by word itself.
class CompanionApi {
  const CompanionApi(this._api);
  final ApiClient _api;

  Future<void> allowAiProcessing() => _api.put('/consents/ai_processing', {
    'granted': true,
    'source': 'companion',
  });

  Future<bool> hasAiConsent() async {
    final j = await _api.get('/consents') as Map<String, dynamic>;
    return (j['current'] as Map?)?['ai_processing'] == true;
  }

  Future<List<Map<String, dynamic>>> conversations() async {
    final j =
        await _api.get('/companion/conversations') as Map<String, dynamic>;
    return (j['conversations'] as List).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> create({
    bool private = false,
    String mode = 'text',
  }) async =>
      await _api.post('/companion/conversations', {
            'private': private,
            'mode': mode,
          })
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> conversation(String id) async =>
      await _api.get('/companion/conversations/$id') as Map<String, dynamic>;

  Future<Map<String, dynamic>> send(
    String id,
    String text, {
    String mode = 'text',
  }) async =>
      await _api.post('/companion/conversations/$id/messages', {
            'text': text,
            'mode': mode,
          })
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> end(String id) async =>
      await _api.post('/companion/conversations/$id/end')
          as Map<String, dynamic>;

  Future<void> save(String id) =>
      _api.post('/companion/conversations/$id/save');

  Future<Map<String, dynamic>> update(
    String id, {
    bool? shared,
    bool? private,
  }) async =>
      await _api.patch('/companion/conversations/$id', {
            'shared': ?shared,
            'private': ?private,
          })
          as Map<String, dynamic>;

  Future<void> delete(String id) => _api.delete('/companion/conversations/$id');

  Future<void> deleteAll() => _api.delete('/companion/conversations');
}

final companionApiProvider = Provider<CompanionApi>(
  (ref) => CompanionApi(ref.watch(apiClientProvider)),
);
