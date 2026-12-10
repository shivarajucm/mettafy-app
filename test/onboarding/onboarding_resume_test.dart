import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/core/session/app_session.dart';
import 'package:mettafy/features/onboarding/data/onboarding_repository.dart';
import 'package:mettafy/features/onboarding/data/onboarding_steps.dart';

/// A session that starts as given and can be switched without the API.
class _FakeSession extends SessionNotifier {
  _FakeSession(this._initial);
  final SessionState _initial;

  @override
  SessionState build() => _initial;

  void set(SessionState s) => state = s;
}

const _signedIn = SessionState(signedIn: true, userId: 'u1');

ProviderContainer _container(SessionState initial) {
  final c = ProviderContainer(
    overrides: [sessionProvider.overrideWith(() => _FakeSession(initial))],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('a new visitor starts at the account step', () {
    final c = _container(const SessionState());
    expect(c.read(onboardingProvider).step, OnboardingSteps.account);
    expect(c.read(onboardingProvider.notifier).canGoBack, isTrue);
  });

  test('someone signed in who has not finished starts after the account', () {
    final c = _container(_signedIn);
    expect(c.read(onboardingProvider).step, OnboardingSteps.age);
  });

  test('signing in while the flow sits on the account step skips it', () {
    final c = _container(const SessionState());
    c.listen(onboardingProvider, (_, _) {});
    expect(c.read(onboardingProvider).step, OnboardingSteps.account);
    (c.read(sessionProvider.notifier) as _FakeSession).set(_signedIn);
    expect(c.read(onboardingProvider).step, OnboardingSteps.age);
  });

  test('signed in, age is the first step: back stays and hides', () {
    final c = _container(_signedIn);
    final n = c.read(onboardingProvider.notifier);
    expect(n.canGoBack, isFalse);
    expect(n.back(), isTrue);
    expect(c.read(onboardingProvider).step, OnboardingSteps.age);
  });

  test('later steps still go back to age', () {
    final c = _container(_signedIn);
    final n = c.read(onboardingProvider.notifier);
    n.pick(OnboardingSteps.age, 0);
    expect(n.next(), isTrue);
    expect(c.read(onboardingProvider).step, OnboardingSteps.language);
    expect(n.canGoBack, isTrue);
    expect(n.back(), isTrue);
    expect(c.read(onboardingProvider).step, OnboardingSteps.age);
  });

  test('signing out forgets the answers and returns to the account step', () {
    final c = _container(_signedIn);
    c.listen(onboardingProvider, (_, _) {});
    (c.read(sessionProvider.notifier) as _FakeSession).set(
      const SessionState(),
    );
    expect(c.read(onboardingProvider).step, OnboardingSteps.account);
  });
}
