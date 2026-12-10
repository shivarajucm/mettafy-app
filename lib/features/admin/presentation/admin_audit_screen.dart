import 'package:flutter/widgets.dart';

import 'web/admin_audit_web.dart';

/// Route `/admin/audit`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminAuditScreen extends StatelessWidget {
  const AdminAuditScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminAuditWeb();
}
