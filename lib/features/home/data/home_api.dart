import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// The person's local date as the API expects it (`YYYY-MM-DD`).
String localDay([DateTime? at]) =>
    DateFormat('yyyy-MM-dd').format(at ?? DateTime.now());

/// Small repository over `/home`, `/checkins` and `/notifications`.
/// Returns plain JSON maps; `home_repository.dart` maps them to models.
class HomeApi {
  const HomeApi(this._api);
  final ApiClient _api;

  Future<Map<String, dynamic>> summary({
    bool? appointmentSoon,
    String? assessment,
  }) async =>
      await _api.get(
            '/home/summary',
            query: {
              'day': localDay(),
              'appointment_soon': appointmentSoon,
              'assessment': assessment,
            },
          )
          as Map<String, dynamic>;

  Future<Map<String, dynamic>?> todayCheckIn() async =>
      await _api.get('/checkins/today', query: {'day': localDay()})
          as Map<String, dynamic>?;

  Future<List<Map<String, dynamic>>> checkIns({int days = 7}) async {
    final j =
        await _api.get('/checkins', query: {'days': days, 'until': localDay()})
            as Map<String, dynamic>;
    return (j['items'] as List).cast<Map<String, dynamic>>();
  }

  Future<Map<String, dynamic>> saveCheckIn(Map<String, dynamic> body) async =>
      await _api.post('/checkins', {...body, 'day': localDay()})
          as Map<String, dynamic>;

  Future<List<Map<String, dynamic>>> notifications() async {
    final j = await _api.get('/notifications') as Map<String, dynamic>;
    return (j['items'] as List).cast<Map<String, dynamic>>();
  }

  Future<void> markRead(String id) => _api.post('/notifications/$id/read');

  Future<void> markAllRead() => _api.post('/notifications/read-all');
}

final homeApiProvider = Provider<HomeApi>(
  (ref) => HomeApi(ref.watch(apiClientProvider)),
);
