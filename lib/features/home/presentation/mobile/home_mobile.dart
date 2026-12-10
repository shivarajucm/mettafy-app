import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../shared/home_cards.dart';
import '../shared/setup_card.dart';
import '../../../engage/presentation/shared/engage_cards.dart';
import '../shared/home_state_picker.dart';
import '../shared/daily_moment.dart';
import '../shared/come_back_cards.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/flags/build_flags.dart';

/// MOB / Home — a daily moment, top to bottom: a sky that follows the time
/// of day and the mood; "How are you right now?" (the page re-tunes to the
/// answer); one practice for today; then reasons to come back that ask
/// nothing in return. A low mood makes the page quieter and puts support
/// first.
class HomeMobile extends ConsumerWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final lead = ref.watch(homeLeadProvider);
    final name = homeFirstName(ref);
    final l = context.l10n;
    final newUser = lead == HomeLead.newUser;

    final header = HomeSkyHeader(
      greeting: homeGreeting(ref),
      onGreetingLongPress: designPreviews
          ? () => showHomeStatePicker(context, ref)
          : null,
      actions: [
        MfIconButton(
          icon: Symbols.notifications,
          label: l.homeNotifications,
          badge: ref.watch(unreadNotificationsProvider) > 0,
          onPressed: () => context.go(Routes.notifications),
        ),
        const SizedBox(width: 4),
        MfPressable(
          onTap: () => context.go(Routes.profile),
          semanticLabel: l.homeYourProfile,
          borderRadius: BorderRadius.circular(999),
          child: MfAvatar(
            name.trim().isEmpty ? '' : name.trim().characters.first,
          ),
        ),
      ],
    );

    const gap = SizedBox(height: 16);
    var i = 0;
    Widget rise(Widget w) => MfRise(index: (i++).clamp(0, 6), child: w);

    return Material(
      color: c.bg,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: header),
          SliverPadding(
            // Bottom space keeps the last card clear of the floating orb.
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 96),
            sliver: SliverList.list(
              children: [
                const LowMoodSupportStrip(),
                rise(const MoodCheckCard()),
                // Leads that need attention (a result, an appointment, a
                // check to finish, the first-week path) keep their place.
                if (lead != HomeLead.returning) ...[
                  gap,
                  rise(
                    AnimatedSwitcher(
                      duration: context.motion(MfMotion.screen),
                      child: KeyedSubtree(
                        key: ValueKey(lead),
                        child: HomeLeadCard(lead: lead),
                      ),
                    ),
                  ),
                ],
                gap,
                rise(const MomentCard()),
                rise(const SetupCard()),
                rise(EngageHomeCards(showWelcome: !newUser)),
                const CompanionFollowUpCard(gap: 16),
                const YourSkyCard(gap: 16),
                const PatternCard(gap: 16),
                const TomorrowNoteCard(gap: 16),
                const ThoughtCard(gap: 16),
                const RhythmCard(gap: 16),
                if (lead == HomeLead.returning) ...[
                  gap,
                  const WeekHeroCard(),
                ],
                gap,
                const QuickActionsGrid(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
