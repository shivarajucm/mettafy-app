import 'package:flutter/widgets.dart';

import 'web/admin_subscriptions_web.dart';

/// Route `/admin/subscriptions`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminSubscriptionsScreen extends StatelessWidget {
  const AdminSubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminSubscriptionsWeb();
}
