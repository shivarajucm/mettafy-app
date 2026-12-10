import 'package:flutter/widgets.dart';

import 'web/admin_overview_web.dart';

/// Route `/admin`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminOverviewScreen extends StatelessWidget {
  const AdminOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminOverviewWeb();
}
