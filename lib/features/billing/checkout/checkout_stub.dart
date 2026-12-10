import '../../../core/i18n/i18n.dart';
import '../data/billing_models.dart';

/// Native builds: Razorpay's web checkout isn't available here yet.
bool get razorpayCheckoutSupported => false;

class CheckoutUnavailable implements Exception {
  const CheckoutUnavailable([this._message]);
  final String? _message;
  String get message => _message ?? l10n.billPayOnWeb;
  @override
  String toString() => message;
}

/// Always throws [CheckoutUnavailable] off the web.
Future<CheckoutResult?> openRazorpayCheckout(CheckoutOrder order) async =>
    throw const CheckoutUnavailable();
