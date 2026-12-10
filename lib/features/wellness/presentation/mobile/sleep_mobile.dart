import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_state.dart';
import '../shared/sleep_widgets.dart';
import '../shared/wellness_cards.dart';

/// MOB / Sleep / Dashboard — tonight's wind-down, the checklist, last
/// night's check, stress tools. Once wind-down starts the page dims and
/// nothing animates.
class SleepMobile extends ConsumerWidget {
  const SleepMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stress = ref.watch(stressToolsProvider);
    final sleep = ref.watch(sleepPracticesProvider);
    final l = context.l10n;
    final children = <Widget>[
      const WindDownHero(),
      const WindDownChecklistCard(),
      const SleepCheckCard(),
      const SteadyBedtimeCard(),
      PracticeListCard(title: l.wellForSleep, items: sleep),
      PracticeListCard(
        title: l.wellDayFeelsHeavy,
        subtitle: l.wellDayFeelsHeavySub,
        items: stress,
      ),
      const SleepCareNote(),
      const WellnessFootnote(),
    ];
    return WindDownDimmer(
      child: MfPhonePage(
        topBar: MfTopBar(
          title: l.wellSleepStressTitle,
          onBack: () =>
              context.canPop() ? context.pop() : context.go(Routes.explore),
          actions: [
            MfIconButton(
              icon: Symbols.settings,
              label: l.wellSleepSettings,
              onPressed: () => showSleepSettingsSheet(context),
            ),
          ],
        ),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
        children: [
          for (var i = 0; i < children.length; i++)
            QuietRise(index: i, child: children[i]),
        ],
      ),
    );
  }
}
