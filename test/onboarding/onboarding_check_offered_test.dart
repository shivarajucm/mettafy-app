import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/core/session/app_session.dart';
import 'package:mettafy/features/assessment/data/assessment_repository.dart';
import 'package:mettafy/features/assessment/data/instrument_registry.dart';
import 'package:mettafy/features/onboarding/data/onboarding_repository.dart';
import 'package:mettafy/features/onboarding/data/onboarding_steps.dart';

class _Session extends SessionNotifier {
  @override
  SessionState build() => const SessionState(signedIn: true, userId: 'u1');
}

/// The catalogue as the server sent it, without calling the API.
class _Catalogue extends AssessInstrumentsNotifier {
  _Catalogue({required this.withCheck});
  final bool withCheck;

  @override
  AssessCatalogue build() => AssessCatalogue(
    {if (withCheck) 'wellbeing': InstrumentRegistry.wellbeing},
    const [],
    fromServer: true,
  );
}

OnboardingNotifier _atPreferences({required bool withCheck}) {
  final c = ProviderContainer(
    overrides: [
      sessionProvider.overrideWith(_Session.new),
      assessInstrumentsProvider.overrideWith(
        () => _Catalogue(withCheck: withCheck),
      ),
    ],
  );
  addTearDown(c.dispose);
  c.listen(onboardingProvider, (_, _) {});
  final n = c.read(onboardingProvider.notifier);
  for (var guard = 0; guard < 20; guard++) {
    final step = c.read(onboardingProvider).step;
    if (step == OnboardingSteps.preferences) break;
    n.pick(step, 0);
    if (!n.next()) n.skip();
  }
  expect(c.read(onboardingProvider).step, OnboardingSteps.preferences);
  return n;
}

void main() {
  test('the starting check is asked when the server offers it', () {
    final n = _atPreferences(withCheck: true);
    expect(n.checkOffered, isTrue);
    n.next();
    expect(n.state.step, OnboardingSteps.assessIntro);
  });

  test('a check the server does not offer is skipped, not asked unscored', () {
    final n = _atPreferences(withCheck: false);
    expect(n.checkOffered, isFalse);
    n.next();
    expect(n.state.step, OnboardingSteps.consent);
    expect(n.state.checkDeferred, isTrue);
    // Back from consent returns past the hidden check steps.
    n.back();
    expect(n.state.step, OnboardingSteps.preferences);
  });
}
