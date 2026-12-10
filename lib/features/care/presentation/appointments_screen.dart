import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/appointments_mobile.dart';
import 'web/appointments_web.dart';

/// Route `/appointments` · upcoming / past / cancelled.
class AppointmentsScreen extends StatelessWidget {
  const AppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const AppointmentsMobile(),
    web: (_) => const AppointmentsWeb(),
  );
}
