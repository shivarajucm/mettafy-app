import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/report_mobile.dart';
import 'web/report_web.dart';

/// Route `/insights/report` · a summary the person can keep or share with a
/// professional: period, sections, preview, consent, PDF export.
class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ReportMobile(),
    web: (_) => const ReportWeb(),
  );
}
