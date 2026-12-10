import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/assess_history_mobile.dart';
import 'web/assess_history_web.dart';

/// Route `/assess/history` · MOB / Assessment / History.
class AssessHistoryScreen extends StatelessWidget {
  const AssessHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const AssessHistoryMobile(),
    web: (_) => const AssessHistoryWeb(),
  );
}
