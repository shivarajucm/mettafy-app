import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../../../engage/presentation/shared/engage_cards.dart';
import '../shared/home_cards.dart';
import '../shared/setup_card.dart';
import '../shared/home_state_picker.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/flags/build_flags.dart';

/// WEB / Home / Dashboard — the same answers as the phone, unfolded:
/// hero + companion side by side, then an auto-fitting grid of cards.
class HomeWeb extends ConsumerWidget {
  const HomeWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final lead = ref.watch(homeLeadProvider);
    final name = ref.watch(sessionProvider).firstName;
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;

    final hero = lead == HomeLead.returning
        ? const WeekHeroCard(wide: true)
        : HomeLeadCard(lead: lead, wide: true);

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: lead == HomeLead.newUser
                    ? welcomeFor(name)
                    : greetingFor(DateTime.now(), name),
                subtitle: lead == HomeLead.newUser
                    ? l.homeWebSubtitleNew
                    : l.homeWebSubtitle,
                actions: [
                  MfButton.secondary(
                    label: l.homeDailyCheckIn,
                    icon: Symbols.mood,
                    onPressed: () => context.go(Routes.checkIn),
                  ),
                  MfButton(
                    label: l.homeContinueRoutine,
                    icon: Symbols.play_arrow,
                    onPressed: () => context.go(Routes.routine),
                  ),
                  if (designPreviews)
                    MfIconButton(
                      icon: Symbols.tune,
                      label: l.homePreviewStates,
                      variant: MfIconButtonVariant.surface,
                      onPressed: () => showHomeStatePicker(context, ref),
                    ),
                ],
              ),
            ),
            const MfRise(index: 1, child: SetupCard(wide: true)),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  final stacked = box.maxWidth < 820;
                  if (stacked) {
                    return Column(
                      children: [
                        hero,
                        const SizedBox(height: 24),
                        const CompanionPromptCard(),
                      ],
                    );
                  }
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 2, child: hero),
                        const SizedBox(width: 24),
                        const Expanded(child: CompanionPromptCard()),
                      ],
                    ),
                  );
                },
              ),
            ),
            MfRise(
              index: 2,
              child: EngageHomeCards(
                gap: 24,
                showWelcome: lead != HomeLead.newUser,
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 2,
              child: MfAutoGrid(
                children: [
                  const TodayRoutineCard(web: true),
                  const MoodWeekCard(),
                  const AssessmentSummaryCard(),
                  const SleepWeekCard(),
                  if (lead != HomeLead.appointment)
                    const UpcomingAppointmentCard()
                  else
                    const MoodCheckCard(),
                  const SupportCard(),
                ],
              ),
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                l.homeNotDiagnoseFooter,
                style: context.type.caption.copyWith(color: c.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
