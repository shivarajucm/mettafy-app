import 'package:flutter/widgets.dart';

import 'web/admin_content_web.dart';

/// Route `/admin/content`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminContentScreen extends StatelessWidget {
  const AdminContentScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminContentWeb();
}
