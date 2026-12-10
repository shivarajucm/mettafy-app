import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/billing/data/billing_models.dart';

void main() {
  final now = DateTime(2026, 12, 7, 10);

  BillingMe me(DateTime? end, {bool pro = true}) => BillingMe(
    pro: pro,
    paymentMode: 'demo',
    planCode: 'yearly',
    status: 'active',
    periodEnd: end,
  );

  test('ends within 7 days only for Pro with an end date', () {
    expect(me(now.add(const Duration(days: 6))).endsWithin(7, now: now), true);
    expect(me(now.add(const Duration(days: 9))).endsWithin(7, now: now), false);
    expect(
      me(now.add(const Duration(days: 2)), pro: false).endsWithin(7, now: now),
      false,
    );
    expect(me(null).endsWithin(7, now: now), false);
  });

  test('Pro ends before a session', () {
    final m = me(now.add(const Duration(days: 1)));
    expect(m.endsBefore(now.add(const Duration(days: 2))), true);
    expect(m.endsBefore(now.add(const Duration(hours: 12))), false);
  });

  test('quote and summary parse the new fields', () {
    final q = ConsultQuote.fromJson({
      'list_fee_inr': 1500,
      'pro_saving_inr': 225,
      'you_pay_inr': 1275,
      'pro': true,
      'pro_ends_before_session': true,
      'pro_period_end': '2026-12-08T10:00:00+00:00',
    });
    expect(q.proEndsBeforeSession, true);
    expect(q.proPeriodEnd, isNotNull);

    final s = BillingSummary.fromJson({
      'ending_7_days': {'value': 25, 'display': '25'},
      'expired_last_30_days': {'value': null, 'display': 'fewer than 20'},
    });
    expect(s.ending7Days.value, 25);
    expect(s.expired30Days.display, 'fewer than 20');

    final p = PlansInfo.fromJson({'consultation_discount_rate': 0.18});
    expect(p.discountRate, 0.18);
  });
}
