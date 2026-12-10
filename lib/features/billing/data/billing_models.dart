import 'package:flutter/foundation.dart';

import '../../../core/i18n/i18n.dart';

/// Mettafy Pro plan price (`GET /billing/plans`). Amounts in whole rupees.
@immutable
class ProPlan {
  const ProPlan({
    required this.code,
    required this.period,
    required this.priceInr,
    this.monthlyEquivalentInr,
    this.savingInr = 0,
    this.savingPercent = 0,
  });

  /// monthly | yearly
  final String code;

  /// month | year
  final String period;
  final int priceInr;
  final int? monthlyEquivalentInr;
  final int savingInr;
  final int savingPercent;

  bool get yearly => code == 'yearly';

  factory ProPlan.fromJson(Map<String, dynamic> j) => ProPlan(
    code: j['code'] as String,
    period: j['period'] as String? ?? 'month',
    priceInr: (j['price_inr'] as num?)?.toInt() ?? 0,
    monthlyEquivalentInr: (j['monthly_equivalent_inr'] as num?)?.toInt(),
    savingInr: (j['saving_inr'] as num?)?.toInt() ?? 0,
    savingPercent: (j['saving_percent'] as num?)?.toInt() ?? 0,
  );
}

@immutable
class PlansInfo {
  const PlansInfo({
    required this.plans,
    required this.perks,
    required this.freePerks,
    required this.safetyNote,
    required this.paymentMode,
    this.demoLabel,
    this.discountRate = 0.15,
  });

  final List<ProPlan> plans;
  final List<String> perks;
  final List<String> freePerks;
  final String safetyNote;
  final String paymentMode;
  final String? demoLabel;

  /// Pro's consultation discount, as the admin set it (0.15 = 15%).
  final double discountRate;

  factory PlansInfo.fromJson(Map<String, dynamic> j) => PlansInfo(
    plans: [
      for (final p in (j['plans'] as List? ?? const []))
        ProPlan.fromJson((p as Map).cast<String, dynamic>()),
    ],
    perks: _strings(j['perks']),
    freePerks: _strings(j['free_perks']),
    safetyNote: j['safety_note'] as String? ?? l10n.billCrisisAlwaysFree,
    paymentMode: j['payment_mode'] as String? ?? 'demo',
    demoLabel: j['demo_label'] as String?,
    discountRate: (j['consultation_discount_rate'] as num?)?.toDouble() ?? 0.15,
  );
}

/// `GET /billing/me`.
@immutable
class BillingMe {
  const BillingMe({
    required this.pro,
    required this.paymentMode,
    this.planCode,
    this.status,
    this.periodEnd,
    this.cancelAtPeriodEnd = false,
    this.discountRate = 0,
    this.insightRanges = const ['week', 'month'],
    this.demoLabel,
  });

  static const free = BillingMe(pro: false, paymentMode: 'demo');

  final bool pro;

  /// razorpay | demo | misconfigured
  final String paymentMode;

  /// monthly | yearly, when there is (or was) a subscription.
  final String? planCode;

  /// active | cancelled | expired
  final String? status;
  final DateTime? periodEnd;
  final bool cancelAtPeriodEnd;
  final double discountRate;
  final List<String> insightRanges;
  final String? demoLabel;

  bool get demo => paymentMode == 'demo';
  bool get razorpay => paymentMode == 'razorpay';

  /// Pro, with the paid period ending within [days] of [now].
  bool endsWithin(int days, {DateTime? now}) {
    final end = periodEnd;
    if (!pro || end == null) return false;
    return end.difference(now ?? DateTime.now()) <= Duration(days: days);
  }

  /// Pro ends before [sessionStart].
  bool endsBefore(DateTime sessionStart) =>
      pro && periodEnd != null && periodEnd!.isBefore(sessionStart);

  factory BillingMe.fromJson(Map<String, dynamic> j) {
    final s = (j['subscription'] as Map?)?.cast<String, dynamic>();
    final e = (j['entitlements'] as Map?)?.cast<String, dynamic>() ?? {};
    final end = j['period_end'] as String?;
    return BillingMe(
      pro: j['plan'] == 'pro',
      paymentMode: j['payment_mode'] as String? ?? 'demo',
      planCode: s?['plan'] as String?,
      status: s?['status'] as String?,
      periodEnd: end == null ? null : DateTime.tryParse(end)?.toLocal(),
      cancelAtPeriodEnd: s?['cancel_at_period_end'] == true,
      discountRate: (e['consultation_discount_rate'] as num?)?.toDouble() ?? 0,
      insightRanges: _strings(e['insight_ranges']),
      demoLabel: j['demo_label'] as String?,
    );
  }
}

/// A receipt (`GET /billing/orders`).
@immutable
class BillingOrder {
  const BillingOrder({
    required this.id,
    required this.orderId,
    required this.purpose,
    required this.description,
    required this.amountInr,
    required this.status,
    required this.provider,
    this.createdAt,
    this.paidAt,
  });

  final String id;
  final String orderId;
  final String purpose;
  final String description;
  final double amountInr;

  /// pending | paid | failed | refunded
  final String status;
  final String provider;
  final DateTime? createdAt;
  final DateTime? paidAt;

  factory BillingOrder.fromJson(Map<String, dynamic> j) => BillingOrder(
    id: j['id'] as String,
    orderId: j['order_id'] as String? ?? '',
    purpose: j['purpose'] as String? ?? '',
    description: j['description'] as String? ?? '',
    amountInr: (j['amount_inr'] as num?)?.toDouble() ?? 0,
    status: j['status'] as String? ?? '',
    provider: j['provider'] as String? ?? '',
    createdAt: _date(j['created_at']),
    paidAt: _date(j['paid_at']),
  );
}

/// What Razorpay Checkout (or the demo picker) needs to take a payment.
@immutable
class CheckoutOrder {
  const CheckoutOrder({
    required this.provider,
    required this.orderId,
    required this.amountPaise,
    required this.currency,
    required this.name,
    required this.description,
    this.keyId,
    this.email,
    this.contactName,
    this.demoLabel,
  });

  /// razorpay | demo
  final String provider;
  final String orderId;
  final int amountPaise;
  final String currency;
  final String name;
  final String description;
  final String? keyId;
  final String? email;
  final String? contactName;
  final String? demoLabel;

  bool get demo => provider == 'demo';
  int get amountInr => amountPaise ~/ 100;

  factory CheckoutOrder.fromJson(Map<String, dynamic> j) {
    final pre = (j['prefill'] as Map?)?.cast<String, dynamic>() ?? {};
    return CheckoutOrder(
      provider: j['provider'] as String? ?? 'demo',
      orderId: j['order_id'] as String,
      amountPaise: (j['amount'] as num?)?.toInt() ?? 0,
      currency: j['currency'] as String? ?? 'INR',
      name: j['name'] as String? ?? 'Mettafy',
      description: j['description'] as String? ?? '',
      keyId: j['key_id'] as String?,
      email: pre['email'] as String?,
      contactName: pre['name'] as String?,
      demoLabel: j['demo_label'] as String?,
    );
  }
}

/// Razorpay Checkout's handler answer.
@immutable
class CheckoutResult {
  const CheckoutResult({
    required this.orderId,
    required this.paymentId,
    required this.signature,
  });
  final String orderId;
  final String paymentId;
  final String signature;
}

/// Consultation price for this member (`GET /billing/quote`, or the
/// appointment's `pricing`).
@immutable
class ConsultQuote {
  const ConsultQuote({
    required this.listFeeInr,
    required this.proSavingInr,
    required this.youPayInr,
    required this.pro,
    this.saveWithProInr = 0,
    this.proEndsBeforeSession = false,
    this.proPeriodEnd,
  });

  factory ConsultQuote.list(int fee) => ConsultQuote(
    listFeeInr: fee,
    proSavingInr: 0,
    youPayInr: fee,
    pro: false,
  );

  final int listFeeInr;
  final int proSavingInr;
  final int youPayInr;
  final bool pro;

  /// For free members: what Pro would save on this fee.
  final int saveWithProInr;

  /// Pro ends before the session. The discount still applies when paying
  /// now: the server prices again if payment comes after Pro ends.
  final bool proEndsBeforeSession;
  final DateTime? proPeriodEnd;

  factory ConsultQuote.fromJson(Map<String, dynamic> j) => ConsultQuote(
    listFeeInr: (j['list_fee_inr'] as num?)?.toInt() ?? 0,
    proSavingInr: (j['pro_saving_inr'] as num?)?.toInt() ?? 0,
    youPayInr: (j['you_pay_inr'] as num?)?.toInt() ?? 0,
    pro: j['pro'] == true,
    saveWithProInr: (j['save_with_pro_inr'] as num?)?.toInt() ?? 0,
    proEndsBeforeSession: j['pro_ends_before_session'] == true,
    proPeriodEnd: _date(j['pro_period_end']),
  );
}

// ── Admin ───────────────────────────────────────────────────────────────────

@immutable
class BillingAdminSettings {
  const BillingAdminSettings({
    required this.monthlyInr,
    required this.yearlyInr,
    required this.platformFeeRate,
    required this.proDiscountRate,
    required this.paymentMode,
    this.example = const {},
  });

  final int monthlyInr;
  final int yearlyInr;
  final double platformFeeRate;
  final double proDiscountRate;
  final String paymentMode;

  /// Worked example on a ₹1,500 fee (list_fee, discount, member_pays,
  /// platform_fee, professional_payout, mettafy_net).
  final Map<String, dynamic> example;

  factory BillingAdminSettings.fromJson(Map<String, dynamic> j) {
    int price(String code) {
      for (final p in (j['plans'] as List? ?? const [])) {
        final m = (p as Map).cast<String, dynamic>();
        if (m['code'] == code) return (m['price_inr'] as num?)?.toInt() ?? 0;
      }
      return 0;
    }

    return BillingAdminSettings(
      monthlyInr: price('monthly'),
      yearlyInr: price('yearly'),
      platformFeeRate: (j['platform_fee_rate'] as num?)?.toDouble() ?? 0,
      proDiscountRate: (j['pro_discount_rate'] as num?)?.toDouble() ?? 0,
      paymentMode: j['payment_mode'] as String? ?? 'demo',
      example: (j['example'] as Map?)?.cast<String, dynamic>() ?? const {},
    );
  }
}

/// A k-anonymised count: `display` is "fewer than 20" when suppressed.
typedef KCount = ({int? value, String display});

@immutable
class BillingSummary {
  BillingSummary({
    required this.activePro,
    required this.monthly,
    required this.yearly,
    required this.ending,
    KCount? ending7Days,
    KCount? expired30Days,
    required this.subscriptionsInr,
    required this.consultationsInr,
    required this.refundedInr,
    required this.notice,
    required this.paymentMode,
  }) : ending7Days =
           ending7Days ?? (value: null, display: l10n.billFewerThan20),
       expired30Days =
           expired30Days ?? (value: null, display: l10n.billFewerThan20);

  final KCount activePro;
  final KCount monthly;
  final KCount yearly;
  final KCount ending;

  /// Live Pro periods ending within 7 days (renewed or not).
  final KCount ending7Days;

  /// Pro periods that ended in the last 30 days and weren't renewed.
  final KCount expired30Days;
  final int subscriptionsInr;
  final int consultationsInr;
  final int refundedInr;
  final String notice;
  final String paymentMode;

  factory BillingSummary.fromJson(Map<String, dynamic> j) {
    KCount k(Object? raw) {
      final m = (raw as Map?)?.cast<String, dynamic>() ?? const {};
      return (
        value: (m['value'] as num?)?.toInt(),
        display: m['display'] as String? ?? l10n.billFewerThan20,
      );
    }

    final by = (j['by_plan'] as Map?)?.cast<String, dynamic>() ?? const {};
    final r = (j['revenue'] as Map?)?.cast<String, dynamic>() ?? const {};
    return BillingSummary(
      activePro: k(j['active_pro']),
      monthly: k(by['monthly']),
      yearly: k(by['yearly']),
      ending: k(j['ending_at_period_end']),
      ending7Days: k(j['ending_7_days']),
      expired30Days: k(j['expired_last_30_days']),
      subscriptionsInr: (r['subscriptions_inr'] as num?)?.toInt() ?? 0,
      consultationsInr:
          (r['consultations_collected_inr'] as num?)?.toInt() ?? 0,
      refundedInr: (r['refunded_inr'] as num?)?.toInt() ?? 0,
      notice: j['notice'] as String? ?? '',
      paymentMode: j['payment_mode'] as String? ?? 'demo',
    );
  }
}

List<String> _strings(Object? raw) => [
  for (final s in (raw as List? ?? const [])) s as String,
];

DateTime? _date(Object? raw) =>
    raw is String ? DateTime.tryParse(raw)?.toLocal() : null;
