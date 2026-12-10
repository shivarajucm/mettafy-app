import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import '../shared/companion_sheets.dart';
import '../shared/companion_views.dart';
import '../shared/companion_widgets.dart';
import '../../../../core/flags/build_flags.dart';

/// MOB / Companion — one route, the views of the prototype.
class CompanionMobile extends ConsumerWidget {
  const CompanionMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(companionViewProvider);
    return AnimatedSwitcher(
      duration: context.motion(MfMotion.screen),
      switchInCurve: MfMotion.enter,
      switchOutCurve: MfMotion.exit,
      child: KeyedSubtree(
        key: ValueKey(view),
        child: switch (view) {
          CompanionView.intro => const CompanionIntroView(),
          CompanionView.chat => const _ChatMobile(),
          CompanionView.topics => const CompanionTopicsView(),
          CompanionView.mood => const CompanionMoodView(),
          CompanionView.reflect => const CompanionReflectView(),
          CompanionView.summary => const CompanionSummaryView(),
        },
      ),
    );
  }
}

/// MOB / Companion / Chat · Streaming.
class _ChatMobile extends ConsumerWidget {
  const _ChatMobile();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final chat = ref.watch(companionChatProvider);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: c.bd)),
              ),
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  MfIconButton(
                    icon: Symbols.arrow_back,
                    label: l.compBackToHome,
                    onPressed: () => context.go(Routes.home),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: GestureDetector(
                      onLongPress: designPreviews
                          ? () => showChatStatePicker(context, ref)
                          : null,
                      child: Semantics(
                        header: true,
                        child: CompanionIdentity(
                          privateMode: chat.privateMode,
                          state: chat.busy
                              ? MfOrbState.thinking
                              : MfOrbState.idle,
                        ),
                      ),
                    ),
                  ),
                  const UrgentHelpButton(),
                  const SizedBox(width: 4),
                  MfIconButton(
                    icon: Symbols.more_vert,
                    label: l.compMenuTitle,
                    onPressed: () => showCompanionMenu(context, ref),
                  ),
                ],
              ),
            ),
            const Expanded(child: ChatMessageList()),
            ChatComposer(
              bottomPadding: 16 + bottom,
              onPrompt: (p) => handleCompanionPrompt(ref, p),
            ),
          ],
        ),
      ),
    );
  }
}
