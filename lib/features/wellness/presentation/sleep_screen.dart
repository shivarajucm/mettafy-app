import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/sleep_mobile.dart';
import 'web/sleep_web.dart';

/// Route `/explore/sleep` · Sleep and stress, with tonight's wind-down.
class SleepScreen extends StatelessWidget {
  const SleepScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const SleepMobile(),
    web: (_) => const SleepWeb(),
  );
}
