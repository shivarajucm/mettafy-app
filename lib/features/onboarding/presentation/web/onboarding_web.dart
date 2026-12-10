import 'package:flutter/material.dart';

import '../shared/onboarding_step_view.dart';
import 'onboarding_split.dart';
import 'welcome_web.dart';

/// WEB / Onboarding — story panel on the left, the same flow in a raised
/// phone-sized card on the right.
class OnboardingWeb extends StatelessWidget {
  const OnboardingWeb({super.key});

  @override
  Widget build(BuildContext context) => OnboardingSplit(
    story: WelcomeWeb.story,
    child: const OnboardingStepView(),
  );
}
