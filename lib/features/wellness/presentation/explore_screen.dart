import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/explore_mobile.dart';
import 'web/explore_web.dart';

/// Route `/explore` · My Wellness hub ("Explore" tab on phones).
class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ExploreMobile(),
    web: (_) => const ExploreWeb(),
  );
}
