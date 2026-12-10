import 'package:flutter/material.dart';

import 'web/pro_care_plans_web.dart';

/// Route /pro/care-plans · author care plans, goals and follow-up tasks.
/// Desktop-first; the wide layout adapts down to phone widths itself.
class ProCarePlansScreen extends StatelessWidget {
  const ProCarePlansScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProCarePlansWeb();
}
