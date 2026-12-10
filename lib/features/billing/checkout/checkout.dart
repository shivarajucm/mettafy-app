/// Razorpay Checkout. On the web it loads Razorpay's script and opens its
/// own secure window; elsewhere it isn't available yet ("Pay on the web
/// for now").
library;

export 'checkout_stub.dart' if (dart.library.js_interop) 'checkout_web.dart';
