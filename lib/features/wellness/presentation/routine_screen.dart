import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/routine_mobile.dart';
import 'web/routine_web.dart';

/// Route `/explore/routine` · the daily planner (blueprint §5.4).
class RoutineScreen extends StatelessWidget {
  const RoutineScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const RoutineMobile(),
    web: (_) => const RoutineWeb(),
  );
}
