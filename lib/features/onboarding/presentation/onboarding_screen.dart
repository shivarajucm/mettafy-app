import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/flags/build_flags.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../core/session/app_session.dart';
import '../../../core/session/return_to.dart';
import '../data/onboarding_repository.dart';
import 'mobile/onboarding_mobile.dart';
import 'web/onboarding_web.dart';

/// Route `/onboarding` · "Get started": are you 18 or over, then the
/// account. Everything else is the setup card on Home ([SetupScreen]).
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
    // Get started ends when the account is ready: straight to Home (or the
    // page the person was heading for). The rest waits on Home's card.
    ref.listen(sessionProvider.select((s) => s.onboarded), (was, now) {
      if (now && was != true) {
        context.go(ReturnTo.take(AppRole.consumer) ?? Routes.home);
      }
    });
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
