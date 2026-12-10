import 'package:flutter/material.dart';

import 'web/pro_settings_web.dart';

/// Route `/pro/settings` · profile, credentials, security, notifications
/// and the log of the professional's own record access.
class ProSettingsScreen extends StatelessWidget {
  const ProSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProSettingsWeb();
}
