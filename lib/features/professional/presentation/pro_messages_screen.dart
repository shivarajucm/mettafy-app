import 'package:flutter/material.dart';

import 'mobile/pro_messages_mobile.dart';
import 'shared/pro_ui.dart';
import 'web/pro_messages_web.dart';

/// Route `/pro/messages` · secure messaging with clients.
class ProMessagesScreen extends StatelessWidget {
  const ProMessagesScreen({super.key});

  @override
  Widget build(BuildContext context) => proResponsive(
    mobile: (_) => const ProMessagesMobile(),
    web: (_) => const ProMessagesWeb(),
  );
}
