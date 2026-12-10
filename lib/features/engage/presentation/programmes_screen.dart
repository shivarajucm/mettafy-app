import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/programmes_mobile.dart';
import 'web/programmes_web.dart';

/// Route `/explore/programmes` · multi-day programmes.
class ProgrammesScreen extends StatelessWidget {
  const ProgrammesScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ProgrammesMobile(),
    web: (_) => const ProgrammesWeb(),
  );
}

/// Route `/explore/programmes/:id` · one programme and its days.
class ProgrammeScreen extends StatelessWidget {
  const ProgrammeScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => ProgrammeMobile(id: id),
    web: (_) => ProgrammeWeb(id: id),
  );
}
