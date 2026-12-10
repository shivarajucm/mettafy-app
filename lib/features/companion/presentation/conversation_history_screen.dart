import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/history_mobile.dart';
import 'web/history_web.dart';

/// Route `/companion/history` · past conversations, share and delete.
class ConversationHistoryScreen extends StatelessWidget {
  const ConversationHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const HistoryMobile(),
    web: (_) => const HistoryWeb(),
  );
}
