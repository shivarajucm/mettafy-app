import 'package:flutter/material.dart';

import 'web/pro_overview_web.dart';

/// Route `/pro` · Overview. One responsive layout (desktop-first, stacks on
/// narrow screens).
class ProOverviewScreen extends StatelessWidget {
  const ProOverviewScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProOverviewWeb();
}
