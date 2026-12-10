import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/billing/presentation/pro_offer.dart';

void main() {
  final now = DateTime(2026, 12, 6, 18);
  final joined = DateTime(2026, 11, 1);

  bool show({
    List<DateTime> shown = const [],
    bool off = false,
    DateTime? joinedAt,
    DateTime? crisis,
  }) => ProOfferRules.shouldShow(
    now: now,
    shown: shown,
    optedOut: off,
    joinedAt: joinedAt ?? joined,
    lastCrisis: crisis,
  );

  test('shows for an established free member', () => expect(show(), isTrue));

  test('at most twice a calendar day', () {
    expect(show(shown: [DateTime(2026, 12, 6, 9)]), isTrue);
    expect(
      show(shown: [DateTime(2026, 12, 6, 9), DateTime(2026, 12, 6, 13)]),
      isFalse,
    );
  });

  test('at least 3 hours apart', () {
    expect(show(shown: [DateTime(2026, 12, 6, 16)]), isFalse);
    expect(show(shown: [DateTime(2026, 12, 6, 14, 59)]), isTrue);
  });

  test('yesterday does not count towards today', () {
    expect(
      show(shown: [DateTime(2026, 12, 5, 9), DateTime(2026, 12, 5, 20)]),
      isTrue,
    );
  });

  test('never in the first 24 hours', () {
    expect(show(joinedAt: DateTime(2026, 12, 6, 8)), isFalse);
  });

  test('never soon after the crisis screen', () {
    expect(show(crisis: DateTime(2026, 12, 6, 17, 45)), isFalse);
    expect(show(crisis: DateTime(2026, 12, 6, 17)), isTrue);
  });

  test('off for good once opted out', () => expect(show(off: true), isFalse));

  test('only on care, appointment and insights screens', () {
    for (final r in [
      '/care',
      '/care/pro/rahul-iyer',
      '/care/pro/rahul-iyer/book',
      '/appointments',
      '/appointments/apt-1042',
      '/insights',
      '/insights/report',
    ]) {
      expect(ProOfferRules.isTrigger(r), isTrue, reason: r);
    }
    for (final r in [
      '/home',
      '/help-now',
      '/checkin',
      '/companion',
      '/settings/subscription',
      '/appointments/apt-1042/feedback',
      '/care-plan',
    ]) {
      expect(ProOfferRules.isTrigger(r), isFalse, reason: r);
    }
  });
}
