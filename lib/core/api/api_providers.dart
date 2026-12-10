import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'api_client.dart';

/// One client for the app. Feature repositories take it via
/// `ref.watch(apiClientProvider)`.
final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());
