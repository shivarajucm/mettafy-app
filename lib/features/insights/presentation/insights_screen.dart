import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/insights_mobile.dart';
import 'web/insights_web.dart';

/// Route `/insights` · data state from `insightsDataProvider`
/// (ready / loading / empty / building baseline / error).
class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const InsightsMobile(),
    web: (_) => const InsightsWeb(),
  );
}
