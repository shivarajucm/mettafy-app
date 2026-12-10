import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/breathing_mobile.dart';
import 'web/breathing_web.dart';

/// Route `/explore/breathing` · gentle breathing exercises.
class BreathingScreen extends StatelessWidget {
  const BreathingScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const BreathingMobile(),
    web: (_) => const BreathingWeb(),
  );
}
