import 'package:flutter/material.dart';

import 'web/pro_appointments_web.dart';

/// Route `/pro/appointments` · day and week calendar with agenda. Desktop
/// first; the same layout stacks and scrolls on narrow screens.
class ProAppointmentsScreen extends StatelessWidget {
  const ProAppointmentsScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProAppointmentsWeb();
}
