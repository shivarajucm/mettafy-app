import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../home/data/home_api.dart' show localDay;

/// Small repository over `/insights` (and the trends consent). Returns plain
/// JSON maps; `insights_repository.dart` maps them to models.
class InsightsApi {
  const InsightsApi(this._api);
  final ApiClient _api;

  Future<Map<String, dynamic>> overview(String range) async =>
      await _api.get(
            '/insights/overview',
            query: {'range': range, 'day': localDay()},
          )
          as Map<String, dynamic>;

  Future<Map<String, dynamic>> metric(String metric, String range) async =>
      await _api.get(
            '/insights/metrics/$metric',
            query: {'range': range, 'day': localDay()},
          )
          as Map<String, dynamic>;

  Future<void> dismissCard(String id) =>
      _api.post('/insights/cards/${Uri.encodeComponent(id)}/dismiss');

  Future<Map<String, dynamic>> report(String period) async =>
      await _api.get(
            '/insights/report',
            query: {'period': period, 'day': localDay()},
          )
          as Map<String, dynamic>;

  /// The report as JSON with only [sections] (PDF comes later).
  Future<Map<String, dynamic>> export(
    String period,
    List<String> sections,
  ) async {
    final q = [
      'period=$period',
      'day=${localDay()}',
      for (final s in sections) 'sections=${Uri.encodeQueryComponent(s)}',
    ].join('&');
    return await _api.get('/insights/report/export?$q') as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> share({
    required String period,
    required List<String> sections,
    String? professionalUserId,
  }) async =>
      await _api.post('/insights/report/shares', {
            'period': period,
            'sections': sections,
            'professional_id': professionalUserId,
            'day': localDay(),
          })
          as Map<String, dynamic>;

  Future<List<Map<String, dynamic>>> shares() async {
    final j = await _api.get('/insights/report/shares') as Map<String, dynamic>;
    return (j['items'] as List).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> withdraw(String id) async =>
      await _api.delete('/insights/report/shares/$id') as Map<String, dynamic>;

  /// Turns on the `trends` consent from the Insights consent prompt.
  Future<void> allowTrends() =>
      _api.put('/consents/trends', {'granted': true, 'source': 'insights'});
}

final insightsApiProvider = Provider<InsightsApi>(
  (ref) => InsightsApi(ref.watch(apiClientProvider)),
);
