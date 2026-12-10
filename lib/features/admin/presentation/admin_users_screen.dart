import 'package:flutter/widgets.dart';

import 'web/admin_users_web.dart';

/// Route `/admin/users`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminUsersScreen extends StatelessWidget {
  const AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminUsersWeb();
}
