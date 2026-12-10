import 'package:flutter/widgets.dart';

import 'web/admin_safety_web.dart';

/// Route `/admin/safety`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminSafetyScreen extends StatelessWidget {
  const AdminSafetyScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminSafetyWeb();
}
