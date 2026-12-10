import 'package:flutter/material.dart';

import 'web/pro_reports_web.dart';

/// Route `/pro/reports` · caseload and outcome summaries, export.
class ProReportsScreen extends StatelessWidget {
  const ProReportsScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProReportsWeb();
}
