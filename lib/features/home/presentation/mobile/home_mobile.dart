import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../shared/home_cards.dart';
import '../shared/setup_card.dart';
import '../../../engage/presentation/shared/engage_cards.dart';
import '../shared/home_state_picker.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/flags/build_flags.dart';

/// MOB / Home — answers three questions, top to bottom:
/// "How am I doing?", "What is one helpful thing I can do today?" and
/// "How do I get human help?"
class HomeMobile extends ConsumerWidget {
  const HomeMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final lead = ref.watch(homeLeadProvider);
    final name = ref.watch(sessionProvider).firstName;
    final l = context.l10n;
    final greet = lead == HomeLead.newUser
        ? welcomeFor(name)
        : greetingFor(DateTime.now(), name);

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onLongPress: designPreviews
                            ? () => showHomeStatePicker(context, ref)
                            : null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              localDate('EEEE, d MMMM').format(DateTime.now()),
                              style: context.type.caption.copyWith(
                                color: c.tx2,
                              ),
                            ),
                            Semantics(
                              header: true,
                              child: Text(greet, style: context.type.h2),
                            ),
                          ],
                        ),
                      ),
                    ),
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
                ),
              ),
            ),
            SliverPadding(
              // Bottom space keeps the last card clear of the floating orb.
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
              sliver: SliverList.list(
                children: [
                  MfRise(
                    child: AnimatedSwitcher(
                      duration: context.motion(MfMotion.screen),
                      child: KeyedSubtree(
                        key: ValueKey(lead),
                        child: HomeLeadCard(lead: lead),
                      ),
                    ),
                  ),
                  const MfRise(index: 1, child: SetupCard()),
                  MfRise(
                    index: 1,
                    child: EngageHomeCards(
                      showWelcome: lead != HomeLead.newUser,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const MfRise(index: 1, child: MoodCheckCard()),
                  if (lead != HomeLead.newUser) ...[
                    const SizedBox(height: 16),
                    const MfRise(index: 2, child: TodayRoutineCard()),
                  ],
                  // The routine card already lists today's suggestions with
                  // their reasons; without it, the next open one stands alone.
                  if (lead == HomeLead.newUser)
                    if (ref.watch(homeSuggestionProvider) case final a?) ...[
                      const SizedBox(height: 16),
                      MfRise(index: 3, child: SuggestionCard(activity: a)),
                    ],
                  const SizedBox(height: 16),
                  const MfRise(index: 4, child: QuickActionsGrid()),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
