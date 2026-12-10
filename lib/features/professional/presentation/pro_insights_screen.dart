import 'package:flutter/material.dart';

import 'web/pro_insights_web.dart';

/// Route `/pro/insights` · client trends, limited to shared data.
class ProInsightsScreen extends StatelessWidget {
  const ProInsightsScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProInsightsWeb();
}
