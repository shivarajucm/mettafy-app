import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/settings_detail_mobile.dart';
import 'mobile/settings_mobile.dart';
import 'shared/settings_sections.dart';
import 'web/settings_web.dart';

/// Route `/settings` · grouped list on phones; section list + detail pane on
/// tablet and desktop. [section] is set on a section's own route
/// (`/settings/privacy`…): phones show that section's detail page, wide
/// screens keep the same list + pane with that section selected.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, this.section});

  final SettingsSection? section;

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => section == null
        ? const SettingsMobile()
        : SettingsDetailMobile(section: section!),
    web: (_) => SettingsWeb(section: section),
  );
}
