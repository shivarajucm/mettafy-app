import 'package:flutter/widgets.dart';

import 'web/admin_settings_web.dart';

/// Route `/admin/settings`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminSettingsScreen extends StatelessWidget {
  const AdminSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminSettingsWeb();
}
