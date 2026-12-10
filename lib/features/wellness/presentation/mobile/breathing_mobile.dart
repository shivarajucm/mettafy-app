import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import '../shared/breathing_widgets.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// MOB / Breathing — a one-minute hero, gentle exercises, safety, and an
/// eyes-open alternative for people who dislike breath focus.
class BreathingMobile extends ConsumerWidget {
  const BreathingMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final exercises = ref.watch(breathingExercisesProvider);
    return MfPhonePage(
      topBar: MfTopBar(
        title: context.l10n.wellBreathingTitle,
        onBack: () =>
            context.canPop() ? context.pop() : context.go(Routes.explore),
      ),
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
      children: [
        const MfRise(child: BreathingHero()),
        const MfRise(index: 1, child: BreathingSafetyNote()),
        if (exercises.isEmpty) const CatalogLoadState(count: 3),
        for (var i = 0; i < exercises.length; i++)
          MfRise(index: i + 2, child: BreathingExerciseCard(exercises[i])),
        MfRise(index: exercises.length + 2, child: const EyesOpenAlternative()),
        const WellnessFootnote(),
      ],
    );
  }
}
