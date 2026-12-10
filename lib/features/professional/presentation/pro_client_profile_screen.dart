import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/pro_client_profile_mobile.dart';
import 'web/pro_client_profile_web.dart';

/// Route `/pro/clients/:id` · WEB / Professional / Client Profile.
class ProClientProfileScreen extends StatelessWidget {
  const ProClientProfileScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => ProClientProfileMobile(id: id),
    web: (_) => ProClientProfileWeb(id: id),
  );
}
