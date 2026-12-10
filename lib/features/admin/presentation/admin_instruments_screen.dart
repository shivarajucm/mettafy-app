import 'package:flutter/widgets.dart';

import 'web/admin_instruments_web.dart';

/// Route `/admin/instruments`. The administrator workspace is desktop-first; the web
/// layout reflows down to phone widths (tables become stacked rows).
class AdminInstrumentsScreen extends StatelessWidget {
  const AdminInstrumentsScreen({super.key});

  @override
  Widget build(BuildContext context) => const AdminInstrumentsWeb();
}
