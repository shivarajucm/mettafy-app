import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import '../../../core/i18n/i18n.dart';
import '../data/billing_models.dart';

/// Web: Razorpay Checkout (https://razorpay.com/docs/payments/payment-gateway/web-integration/standard/).
/// Card, UPI and bank details are entered on Razorpay's window, never in
/// Mettafy.
bool get razorpayCheckoutSupported => true;

class CheckoutUnavailable implements Exception {
  const CheckoutUnavailable([this._message]);
  final String? _message;
  String get message => _message ?? l10n.billPayOnWeb;
  @override
  String toString() => message;
}

const _scriptUrl = 'https://checkout.razorpay.com/v1/checkout.js';

@JS('Razorpay')
external JSAny? get _razorpayGlobal;

@JS('Razorpay')
extension type _Razorpay._(JSObject _) implements JSObject {
  external factory _Razorpay(JSObject options);
  external void open();
  external void on(String event, JSFunction callback);
}

@JS('document')
external _Document get _document;

extension type _Document._(JSObject _) implements JSObject {
  external _Element createElement(String tag);
  external _Element get head;
}

extension type _Element._(JSObject _) implements JSObject {
  external set src(String value);
  external set async(bool value);
  external set onload(JSFunction? f);
  external set onerror(JSFunction? f);
  external void appendChild(_Element child);
}

Future<void>? _loading;

Future<void> _ensureScript() {
  if (_razorpayGlobal != null) return Future.value();
  return _loading ??= () {
    final done = Completer<void>();
    final s = _document.createElement('script')
      ..src = _scriptUrl
      ..async = true;
    s.onload = (() => done.complete()).toJS;
    s.onerror = ((JSAny? _) {
      _loading = null;
      done.completeError(CheckoutUnavailable(l10n.billCheckoutLoadFailed));
    }).toJS;
    _document.head.appendChild(s);
    return done.future;
  }();
}

/// Opens Razorpay Checkout for [order]. Returns the payment ids and
/// signature to verify on the server, or null when the window is closed.
Future<CheckoutResult?> openRazorpayCheckout(CheckoutOrder order) async {
  await _ensureScript();
  final done = Completer<CheckoutResult?>();
  final options =
      <String, Object?>{
            'key': order.keyId,
            'amount': order.amountPaise,
            'currency': order.currency,
            'name': order.name,
            'description': order.description,
            'order_id': order.orderId,
            'prefill': {'email': ?order.email, 'name': ?order.contactName},
            'theme': {'color': '#4F46E5'},
          }.jsify()!
          as JSObject;
  options['handler'] = ((JSObject r) {
    String read(String k) => (r[k] as JSString?)?.toDart ?? '';
    if (!done.isCompleted) {
      done.complete(
        CheckoutResult(
          orderId: read('razorpay_order_id').isEmpty
              ? order.orderId
              : read('razorpay_order_id'),
          paymentId: read('razorpay_payment_id'),
          signature: read('razorpay_signature'),
        ),
      );
    }
  }).toJS;
  final modal = JSObject();
  modal['ondismiss'] = (() {
    if (!done.isCompleted) done.complete(null);
  }).toJS;
  options['modal'] = modal;
  _Razorpay(options).open();
  return done.future;
}
