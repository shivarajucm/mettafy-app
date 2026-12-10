import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/api_providers.dart';
import '../../../core/session/app_session.dart';
import 'billing_models.dart';

export 'billing_models.dart';

/// Small repository over `/billing/*` (Mettafy Pro, payment orders,
/// receipts, and the admin's prices and rates).
class BillingApi {
  const BillingApi(this._c);
  final ApiClient _c;

  Future<Map<String, dynamic>> _map(Future<dynamic> f) async =>
      (await f as Map).cast<String, dynamic>();

  Future<PlansInfo> plans() async =>
      PlansInfo.fromJson(await _map(_c.get('/billing/plans')));

  Future<BillingMe> me() async =>
      BillingMe.fromJson(await _map(_c.get('/billing/me')));

  Future<ConsultQuote> quote(int feeInr) async => ConsultQuote.fromJson(
    await _map(_c.get('/billing/quote', query: {'fee_inr': feeInr})),
  );

  Future<CheckoutOrder> checkout(String plan) async => CheckoutOrder.fromJson(
    await _map(_c.post('/billing/checkout', {'plan': plan})),
  );

  /// Razorpay's answer, checked on the server (HMAC signature).
  Future<void> verify(CheckoutResult r) => _c.post('/billing/verify', {
    'order_id': r.orderId,
    'payment_id': r.paymentId,
    'signature': r.signature,
  });

  /// Demo gateway only: outcome is success | pending | failed. Returns the
  /// order's status.
  Future<String> demo(String orderId, String outcome) async {
    final j = await _map(
      _c.post('/billing/demo/$orderId', {'outcome': outcome}),
    );
    return ((j['order'] as Map?)?['status'] as String?) ?? '';
  }

  /// Asks the gateway again. Returns the order's status.
  Future<String> check(String orderId) async {
    final j = await _map(_c.post('/billing/orders/$orderId/check'));
    return ((j['order'] as Map?)?['status'] as String?) ?? '';
  }

  Future<BillingMe> cancel() async =>
      BillingMe.fromJson(await _map(_c.post('/billing/cancel')));

  Future<List<BillingOrder>> orders() async {
    final j = await _map(_c.get('/billing/orders'));
    return [
      for (final o in (j['items'] as List? ?? const []))
        BillingOrder.fromJson((o as Map).cast<String, dynamic>()),
    ];
  }

  // ── Admin ──
  Future<BillingAdminSettings> adminSettings() async =>
      BillingAdminSettings.fromJson(
        await _map(_c.get('/billing/admin/settings')),
      );

  Future<BillingAdminSettings> saveAdminSettings({
    required int monthlyInr,
    required int yearlyInr,
    required double platformFeeRate,
    required double proDiscountRate,
  }) async => BillingAdminSettings.fromJson(
    await _map(
      _c.put('/billing/admin/settings', {
        'monthly_inr': monthlyInr,
        'yearly_inr': yearlyInr,
        'platform_fee_rate': platformFeeRate,
        'pro_discount_rate': proDiscountRate,
      }),
    ),
  );

  Future<BillingSummary> adminSummary() async =>
      BillingSummary.fromJson(await _map(_c.get('/billing/admin/summary')));
}

final billingApiProvider = Provider<BillingApi>(
  (ref) => BillingApi(ref.watch(apiClientProvider)),
);

/// The signed-in person's plan, entitlements and payment mode.
final billingMeProvider = FutureProvider<BillingMe>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.read(billingApiProvider).me();
});

/// Pro prices and perks.
final plansProvider = FutureProvider<PlansInfo>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.read(billingApiProvider).plans();
});

/// Receipts for Pro and consultations.
final ordersProvider = FutureProvider<List<BillingOrder>>((ref) async {
  ref.watch(sessionProvider.select((s) => s.userId));
  return ref.read(billingApiProvider).orders();
});

/// This member's price for a consultation listed at the given fee.
final consultQuoteProvider = FutureProvider.family<ConsultQuote, int>((
  ref,
  fee,
) async {
  ref.watch(billingMeProvider);
  return ref.read(billingApiProvider).quote(fee);
});

/// True when the person has Pro (false while loading or on error).
final isProProvider = Provider<bool>(
  (ref) => ref.watch(billingMeProvider).value?.pro ?? false,
);

/// After a payment or cancel: everything that depends on the plan.
void refreshBilling(WidgetRef ref) {
  ref.invalidate(billingMeProvider);
  ref.invalidate(ordersProvider);
}

/// Admin: prices and rates.
final billingAdminSettingsProvider = FutureProvider<BillingAdminSettings>(
  (ref) => ref.watch(billingApiProvider).adminSettings(),
);

/// Admin: aggregated Pro and revenue figures ("fewer than 20" rule).
final billingSummaryProvider = FutureProvider<BillingSummary>(
  (ref) => ref.watch(billingApiProvider).adminSummary(),
);
