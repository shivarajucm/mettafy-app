import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/resources_mobile.dart';
import 'web/resources_web.dart';

/// Route `/resources` · guides, crisis resources and common questions.
class ResourcesScreen extends StatelessWidget {
  const ResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ResourcesMobile(),
    web: (_) => const ResourcesWeb(),
  );
}
