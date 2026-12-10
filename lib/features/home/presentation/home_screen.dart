import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/home_mobile.dart';
import 'web/home_web.dart';

/// Route `/home` · lead card from `HomeLead`.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const HomeMobile(),
    web: (_) => const HomeWeb(),
  );
}
