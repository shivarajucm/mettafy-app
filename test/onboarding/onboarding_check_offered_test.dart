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

ProviderContainer _container({required bool withCheck}) {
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
  return c;
}

void main() {
  test('the check part is offered when the server offers the check', () {
    final c = _container(withCheck: true);
    expect(c.read(onboardingProvider.notifier).checkOffered, isTrue);
  });

  test('a check the server does not offer is not offered', () {
    final c = _container(withCheck: false);
    expect(c.read(onboardingProvider.notifier).checkOffered, isFalse);
  });

  test('"About you" ends after preferences, never running into the check', () {
    for (final withCheck in [true, false]) {
      final c = _container(withCheck: withCheck);
      final n = c.read(onboardingProvider.notifier);
      n.startPart(SetupPart.about);
      for (var guard = 0; guard < 20; guard++) {
        if (c.read(onboardingProvider).partEnded) break;
        n.next();
      }
      final st = c.read(onboardingProvider);
      expect(st.partEnded, isTrue);
      expect(st.step, OnboardingSteps.preferences);
    }
  });
}
