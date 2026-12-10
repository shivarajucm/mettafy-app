import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/flags/build_flags.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../data/onboarding_repository.dart';
import 'mobile/onboarding_mobile.dart';
import 'web/onboarding_web.dart';

/// Route `/onboarding` · steps 2 and 4–20 of "Onboarding · all 20 steps".
/// Answers are kept in [onboardingProvider], so leaving and coming back
/// resumes where the person stopped.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  @override
  void initState() {
    super.initState();
    // Design review: jump straight to a step (debug builds only).
    if (designPreviews) {
      final s =
          int.tryParse(Uri.base.queryParameters['step'] ?? '') ??
          int.tryParse(
            Uri.tryParse(Uri.base.fragment)?.queryParameters['step'] ?? '',
          );
      if (s != null) {
        Future.microtask(
          () => ref.read(onboardingProvider.notifier).previewStep(s),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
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
