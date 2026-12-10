import 'package:flutter/material.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/capture_intro_mobile.dart';
import 'web/capture_intro_web.dart';

/// Route `/capture` · explanation, then separate audio and video consent.
class CaptureScreen extends StatelessWidget {
  const CaptureScreen({super.key});

  @override
  Widget build(BuildContext context) => ResponsiveLayout(
    mobile: (_) => const CaptureIntroMobile(),
    web: (_) => const CaptureIntroWeb(),
  );
}
