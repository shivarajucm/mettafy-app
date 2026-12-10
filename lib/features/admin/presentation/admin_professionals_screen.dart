import 'package:flutter/widgets.dart';

import 'web/admin_professionals_web.dart';

/// Route `/admin/professionals`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminProfessionalsScreen extends StatelessWidget {
  const AdminProfessionalsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminProfessionalsWeb();
}
