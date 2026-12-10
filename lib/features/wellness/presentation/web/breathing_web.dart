import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import '../shared/breathing_widgets.dart';
import '../shared/wellness_states.dart';
import '../shared/wellness_cards.dart';

/// WEB / Breathing — hero and safety side by side, exercises in a grid.
class BreathingWeb extends ConsumerWidget {
  const BreathingWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final exercises = ref.watch(breathingExercisesProvider);
    final l = context.l10n;
    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                breadcrumbs: [l.wellMyWellness, l.wellBreathingTitle],
                title: l.wellBreathingTitle,
                subtitle: l.wellBreathingSubtitle,
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 820) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        BreathingHero(wide: true),
                        SizedBox(height: 16),
                        BreathingSafetyNote(),
                      ],
                    );
                  }
                  return const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: BreathingHero(wide: true)),
                      SizedBox(width: 24),
                      Expanded(flex: 2, child: BreathingSafetyNote()),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            MfSectionHeader(l.wellExercises),
            const SizedBox(height: 12),
            if (exercises.isEmpty) const CatalogLoadState(count: 3),
            MfRise(
              index: 2,
              child: MfAutoGrid(
                children: [
                  for (final a in exercises) BreathingExerciseCard(a),
                  const EyesOpenAlternative(),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const WellnessFootnote(),
          ],
        ),
      ),
    );
  }
}
