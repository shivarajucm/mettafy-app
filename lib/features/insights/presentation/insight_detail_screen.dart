import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../data/insights_repository.dart';
import 'mobile/insight_detail_mobile.dart';
import 'web/insight_detail_web.dart';

/// Route `/insights/:metric` · metric ids: mood, sleep, stress, energy,
/// practice, checkins. Unknown ids fall back to mood.
class InsightDetailScreen extends StatelessWidget {
  const InsightDetailScreen({super.key, required this.metric});

  final String metric;

  @override
  Widget build(BuildContext context) {
    final m = InsightMetric.fromId(metric);
    return ResponsiveLayout(
      mobile: (_) => InsightDetailMobile(metric: m),
      web: (_) => InsightDetailWeb(metric: m),
    );
  }
}
