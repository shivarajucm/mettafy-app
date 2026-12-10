import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/capture_review_mobile.dart';
import 'web/capture_review_web.dart';

/// Route `/capture/review` · cautious observations, limits and uncertainty,
/// keep, share or delete. Never a score, a probability or a diagnosis.
class CaptureReviewScreen extends StatelessWidget {
  const CaptureReviewScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const CaptureReviewMobile(),
    web: (_) => const CaptureReviewWeb(),
  );
}
