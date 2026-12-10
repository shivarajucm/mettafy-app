import 'package:flutter/widgets.dart';

import 'web/admin_payments_web.dart';

/// Route `/admin/payments`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminPaymentsScreen extends StatelessWidget {
  const AdminPaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminPaymentsWeb();
}
