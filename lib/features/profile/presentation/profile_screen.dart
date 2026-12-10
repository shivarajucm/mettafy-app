import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/profile_mobile.dart';
import 'web/profile_web.dart';

/// Route `/profile` · person summary, goals, quick links, theme, sign out
/// and the design-review entry.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ProfileMobile(),
    web: (_) => const ProfileWeb(),
  );
}
