import 'package:flutter/material.dart';

import '../../../../shared/widgets/widgets.dart';
import '../shared/settings_sections.dart';

/// Phone page for one settings section: back, title, the section body.
class SettingsDetailMobile extends StatelessWidget {
  const SettingsDetailMobile({super.key, required this.section});
  final SettingsSection section;

  @override
  Widget build(BuildContext context) => MfPhonePage(
    topBar: MfTopBar(title: section.label),
    padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 32),
    children: [settingsPanelFor(section)],
  );
}
