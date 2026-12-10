import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/assess_centre_mobile.dart';
import 'web/assess_centre_web.dart';

/// Route `/assess` · MOB / Assessment / Centre.
class AssessCentreScreen extends StatelessWidget {
  const AssessCentreScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const AssessCentreMobile(),
    web: (_) => const AssessCentreWeb(),
  );
}
