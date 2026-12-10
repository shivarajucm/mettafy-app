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
  group('Get started', () {
    test('asks age first, before any account exists', () {
      final c = _container(const SessionState());
      expect(c.read(onboardingProvider).step, OnboardingSteps.age);
      final n = c.read(onboardingProvider.notifier);
      expect(n.canGoBack, isTrue);
      // Back from age leaves to Welcome.
      expect(n.back(), isFalse);
    });

    test('18 or over goes on to the account, and back returns to age', () {
      final c = _container(const SessionState());
      final n = c.read(onboardingProvider.notifier);
      n.pick(OnboardingSteps.age, 0);
      expect(n.next(), isTrue);
      expect(c.read(onboardingProvider).step, OnboardingSteps.account);
      expect(n.back(), isTrue);
      expect(c.read(onboardingProvider).step, OnboardingSteps.age);
    });

    test('under 18 stops without creating anything', () {
      final c = _container(const SessionState());
      final n = c.read(onboardingProvider.notifier);
      n.pick(OnboardingSteps.age, 1);
      expect(n.next(), isFalse);
      expect(c.read(onboardingProvider).underage, isTrue);
      expect(c.read(onboardingProvider).step, OnboardingSteps.age);
    });

    test('signed in already: age is the only step, back stays', () {
      final c = _container(_signedIn);
      final n = c.read(onboardingProvider.notifier);
      expect(c.read(onboardingProvider).step, OnboardingSteps.age);
      expect(n.canGoBack, isFalse);
      expect(n.back(), isTrue);
    });

    test('signing out forgets the answers', () {
      final c = _container(_signedIn);
      c.listen(onboardingProvider, (_, _) {});
      final n = c.read(onboardingProvider.notifier);
      n.pick(OnboardingSteps.age, 1);
      (c.read(sessionProvider.notifier) as _FakeSession).set(
        const SessionState(),
      );
      expect(c.read(onboardingProvider).picks, isEmpty);
    });
  });

  group('Home setup parts', () {
    test('a part opens at its first step and ends after its last', () {
      final c = _container(_signedIn);
      final n = c.read(onboardingProvider.notifier);
      n.startPart(SetupPart.routine);
      expect(c.read(onboardingProvider).step, OnboardingSteps.recommendations);
      expect(n.canGoBack, isTrue);
      expect(n.next(), isTrue);
      expect(c.read(onboardingProvider).step, OnboardingSteps.routine);
      n.next();
      // The step stays; the screen saves and returns Home.
      expect(c.read(onboardingProvider).partEnded, isTrue);
      expect(c.read(onboardingProvider).step, OnboardingSteps.routine);
    });

    test('back on the first step of a part leaves to Home', () {
      final c = _container(_signedIn);
      final n = c.read(onboardingProvider.notifier);
      n.startPart(SetupPart.about);
      expect(n.back(), isFalse);
    });

    test('"later" on the check introduction ends the part as deferred', () {
      final c = _container(_signedIn);
      final n = c.read(onboardingProvider.notifier);
      n.startPart(SetupPart.check);
      n.deferCheck();
      final st = c.read(onboardingProvider);
      expect(st.partEnded, isTrue);
      expect(st.statusOf(SetupPart.check), 'deferred');
    });

    test('a part opened later shows what was saved before', () {
      final c = _container(
        const SessionState(
          signedIn: true,
          userId: 'u1',
          profile: {
            'goals': ['focus'],
            'routine_times': ['evening'],
          },
        ),
      );
      final n = c.read(onboardingProvider.notifier);
      n.startPart(SetupPart.routine);
      final st = c.read(onboardingProvider);
      expect(st.picksFor(OnboardingSteps.goals), [
        false,
        false,
        false,
        false,
        true,
        false,
      ]);
      expect(st.routine, [false, false, true]);
    });

    test('the plan never claims goals that were not chosen', () {
      final c = _container(_signedIn);
      c.read(onboardingProvider.notifier).startPart(SetupPart.routine);
      final goals = c.read(onboardingProvider).picksFor(OnboardingSteps.goals);
      expect(goals.any((g) => g), isFalse);
    });

    test('each part saves only its own profile keys', () {
      const st = OnboardingState();
      expect(
        st.profileFor(SetupPart.routine).keys,
        unorderedEquals(OnboardingState.partKeys[SetupPart.routine]!),
      );
      expect(st.profileFor(SetupPart.about).containsKey('privacy'), isFalse);
    });
  });

  group('Setup status', () {
    test('nothing done for a new account', () {
      final s = SetupStatus.of(const {'setup': <String, dynamic>{}});
      expect(SetupPart.values.any(s.done), isFalse);
      expect(s.acknowledged, isFalse);
    });

    test('accounts from the old all-in-one onboarding are already set up', () {
      final s = SetupStatus.of(const {
        'goals': ['sleep'],
      });
      expect(SetupPart.values.every(s.done), isTrue);
      expect(s.acknowledged, isTrue);
    });

    test('reads each part and the dismissal', () {
      final s = SetupStatus.of(const {
        'setup': {'about': 'done', 'check': 'paused', 'acknowledged': true},
      });
      expect(s.done(SetupPart.about), isTrue);
      expect(s.done(SetupPart.check), isFalse);
      expect(s.parts['check'], 'paused');
      expect(s.acknowledged, isTrue);
    });
  });
}
