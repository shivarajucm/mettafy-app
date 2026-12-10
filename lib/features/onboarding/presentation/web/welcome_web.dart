import 'package:flutter/material.dart';

import '../shared/welcome_hero.dart';
import 'onboarding_split.dart';
import '../../../../core/i18n/i18n.dart';

/// WEB / Welcome — brand story on the left, the welcome card on the right.
class WelcomeWeb extends StatelessWidget {
  const WelcomeWeb({
    super.key,
    required this.onCreate,
    required this.onSignIn,
    required this.onProSignIn,
    required this.onAdminSignIn,
  });

  final VoidCallback onCreate, onSignIn, onProSignIn, onAdminSignIn;

  static SplitStory get story => SplitStory(
    title: l10n.onbWelcomeStoryTitle,
    body: l10n.onbWelcomeStoryBody,
  );

  @override
  Widget build(BuildContext context) => OnboardingSplit(
    story: story,
    child: WelcomeHero(
      compact: true,
      onCreate: onCreate,
      onSignIn: onSignIn,
      onProSignIn: onProSignIn,
      onAdminSignIn: onAdminSignIn,
    ),
  );
}
