import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/find_professional_mobile.dart';
import 'web/find_professional_web.dart';

/// Route `/care` · MOB / Care / Find a Professional + Filters.
class FindProfessionalScreen extends StatelessWidget {
  const FindProfessionalScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const FindProfessionalMobile(),
    web: (_) => const FindProfessionalWeb(),
  );
}
