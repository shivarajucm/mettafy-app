import 'package:flutter/material.dart';

import 'web/pro_availability_web.dart';

/// Route `/pro/availability` · weekly hours, exceptions, session types and
/// fees. Desktop first; the layout stacks on narrow screens.
class ProAvailabilityScreen extends StatelessWidget {
  const ProAvailabilityScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProAvailabilityWeb();
}
