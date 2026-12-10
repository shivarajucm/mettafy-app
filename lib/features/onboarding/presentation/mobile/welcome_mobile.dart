import 'package:flutter/material.dart';

import '../shared/welcome_hero.dart';

/// MOB / Onboarding / 01 Welcome.
class WelcomeMobile extends StatelessWidget {
  const WelcomeMobile({
    super.key,
    required this.onCreate,
    required this.onSignIn,
    required this.onProSignIn,
    required this.onAdminSignIn,
  });

  final VoidCallback onCreate, onSignIn, onProSignIn, onAdminSignIn;

  @override
  Widget build(BuildContext context) => WelcomeHero(
    onCreate: onCreate,
    onSignIn: onSignIn,
    onProSignIn: onProSignIn,
    onAdminSignIn: onAdminSignIn,
  );
}
