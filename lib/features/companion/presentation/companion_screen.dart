import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/companion_mobile.dart';
import 'web/companion_web.dart';

/// Route `/companion` · AI companion chat and its guided views
/// (`CompanionView`: intro, chat, topics, mood, reflect, summary).
class CompanionScreen extends StatelessWidget {
  const CompanionScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const CompanionMobile(),
    web: (_) => const CompanionWeb(),
  );
}
