import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/pro_clients_mobile.dart';
import 'web/pro_clients_web.dart';

/// Route `/pro/clients` · My Clients.
class ProClientsScreen extends StatelessWidget {
  const ProClientsScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const ProClientsMobile(),
    web: (_) => const ProClientsWeb(),
  );
}
