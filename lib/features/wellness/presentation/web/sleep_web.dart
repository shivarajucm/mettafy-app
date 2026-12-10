import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_state.dart';
import '../shared/sleep_widgets.dart';
import '../shared/wellness_cards.dart';

/// WEB / Sleep and stress — wind-down and checklist on the left, the
/// week's sleep and stress tools on the right.
class SleepWeb extends ConsumerWidget {
  const SleepWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final stress = ref.watch(stressToolsProvider);
    final sleep = ref.watch(sleepPracticesProvider);
    final l = context.l10n;

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const WindDownHero(wide: true),
        const SizedBox(height: 24),
        const WindDownChecklistCard(),
        const SizedBox(height: 24),
        PracticeListCard(title: l.wellForSleep, items: sleep),
      ],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SleepCheckCard(),
        const SizedBox(height: 24),
        PracticeListCard(
          title: l.wellDayFeelsHeavy,
          subtitle: l.wellDayFeelsHeavySub,
          items: stress,
        ),
        const SizedBox(height: 24),
        const SteadyBedtimeCard(),
        const SizedBox(height: 24),
        const SleepCareNote(),
      ],
    );

    return WindDownDimmer(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              QuietRise(
                child: MfPageHeader(
                  breadcrumbs: [l.wellMyWellness, l.wellSleepStressTitle],
                  title: l.wellSleepStressTitle,
                  subtitle: l.wellSleepStressSubtitle,
                  actions: [
                    MfButton.secondary(
                      label: l.wellWindDownTime,
                      icon: Symbols.schedule,
                      onPressed: () => showSleepSettingsSheet(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              QuietRise(
                index: 1,
                child: LayoutBuilder(
                  builder: (context, box) {
                    if (box.maxWidth < 860) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [left, const SizedBox(height: 24), right],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: left),
                        const SizedBox(width: 24),
                        Expanded(flex: 2, child: right),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
              const WellnessFootnote(),
            ],
          ),
        ),
      ),
    );
  }
}
