import 'package:flutter/widgets.dart';

import 'web/admin_wellness_web.dart';

/// Route `/admin/wellness`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminWellnessScreen extends StatelessWidget {
  const AdminWellnessScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminWellnessWeb();
}
