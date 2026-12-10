import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../core/session/app_session.dart';
import '../../../core/session/return_to.dart';
import '../data/onboarding_repository.dart';
import 'mobile/welcome_mobile.dart';
import 'web/welcome_web.dart';

/// Route `/welcome` · board step 01: create an account or sign in, plus
/// discreet entry points for professionals and administrators. A session
/// restored from a previous visit goes straight to its home instead.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key});

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final to = ref.read(restoredSessionRouteProvider);
      if (to == null) return;
      // A restored session still continues to a remembered deep link.
      final s = ref.read(sessionProvider);
      final next = s.role == AppRole.consumer && !s.onboarded
          ? null
          : ReturnTo.take(s.role);
      context.go(next ?? to);
    });
  }

  @override
  Widget build(BuildContext context) {
    void create() => context.go(Routes.onboarding);
    void signIn() => context.go(Routes.signIn);
    void pro() => context.go(Routes.proSignIn);
    void admin() => context.go(Routes.adminSignIn);
    return ResponsiveLayout(
      mobile: (_) => WelcomeMobile(
        onCreate: create,
        onSignIn: signIn,
        onProSignIn: pro,
        onAdminSignIn: admin,
      ),
      web: (_) => WelcomeWeb(
        onCreate: create,
        onSignIn: signIn,
        onProSignIn: pro,
        onAdminSignIn: admin,
      ),
    );
  }
}
