import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';

/// Consents chosen during onboarding (`PUT /consents/{purpose}`), plus a
/// check for a session restored from a previous visit.
class OnboardingApi {
  const OnboardingApi(this._api);
  final ApiClient _api;

  /// Purpose name → granted. Recorded with source "onboarding".
  Future<void> saveConsents(Map<String, bool> choices) async {
    for (final e in choices.entries) {
      await _api.put('/consents/${e.key}', {
        'granted': e.value,
        'source': 'onboarding',
      });
    }
  }

  /// True when tokens from a previous visit are on this device. False as
  /// soon as sign-out starts, so Welcome never bounces a leaving person.
  bool get hasStoredSession => _api.tokens.hasSession;
}

final onboardingApiProvider = Provider<OnboardingApi>(
  (ref) => OnboardingApi(ref.watch(apiClientProvider)),
);
