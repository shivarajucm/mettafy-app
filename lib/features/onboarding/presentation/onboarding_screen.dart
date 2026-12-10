import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../data/onboarding_repository.dart';
import 'mobile/onboarding_mobile.dart';
import 'web/onboarding_web.dart';

/// Route `/onboarding` · steps 2 and 4–20 of "Onboarding · all 20 steps".
/// Answers are kept in [onboardingProvider], so leaving and coming back
/// resumes where the person stopped.
class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (!ref.read(onboardingProvider.notifier).back()) {
          context.go(Routes.welcome);
        }
      },
      child: ResponsiveLayout(
        mobile: (_) => const OnboardingMobile(),
        web: (_) => const OnboardingWeb(),
      ),
    );
  }
}
