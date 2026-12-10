import 'package:flutter/material.dart';

import 'web/pro_assessments_web.dart';

/// Route /pro/assessments · shared screening results inbox.
/// Desktop-first; the wide layout adapts down to phone widths itself.
class ProAssessmentsScreen extends StatelessWidget {
  const ProAssessmentsScreen({super.key});

  @override
  Widget build(BuildContext context) => const ProAssessmentsWeb();
}
