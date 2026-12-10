import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/api/api_client.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import '../shared/companion_sheets.dart';
import '../shared/companion_views.dart';
import '../shared/companion_widgets.dart';
import '../../../../core/flags/build_flags.dart';

/// WEB / Companion — chat in the centre at reading width, with a right-side
/// context panel on desktop (identity, guides, suggestion, privacy, help).
class CompanionWeb extends ConsumerWidget {
  const CompanionWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final view = ref.watch(companionViewProvider);
    return AnimatedSwitcher(
      duration: context.motion(MfMotion.screen),
      child: KeyedSubtree(
        key: ValueKey(view),
        child: switch (view) {
          CompanionView.intro => const CompanionIntroView(),
          CompanionView.chat => const _ChatWeb(),
          CompanionView.topics => const CompanionTopicsView(),
          CompanionView.mood => const CompanionMoodView(),
          CompanionView.reflect => const CompanionReflectView(),
          CompanionView.summary => const CompanionSummaryView(),
        },
      ),
    );
  }
}

class _ChatWeb extends ConsumerWidget {
  const _ChatWeb();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final chat = ref.watch(companionChatProvider);
    final desktop = context.isDesktop;
    final pad = MfBreakpoints.margin(context.mfSize);
    const readWidth = 760.0;
    final l = context.l10n;

    final header = Container(
      padding: EdgeInsetsDirectional.fromSTEB(pad, 12, pad - 8, 12),
      decoration: BoxDecoration(
        color: c.bg,
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: CompanionIdentity(
                  orbSize: 40,
                  title: l.compAiCompanion,
                  privateMode: chat.privateMode,
                  state: chat.busy ? MfOrbState.thinking : MfOrbState.idle,
                ),
              ),
            ),
          ),
          if (designPreviews) ...[
            MfIconButton(
              icon: Symbols.tune,
              label: l.compPreviewStates,
              onPressed: () => showChatStatePicker(context, ref),
            ),
            const SizedBox(width: 8),
          ],
          const UrgentHelpButton(withLabel: true),
          const SizedBox(width: 8),
          MfIconButton(
            icon: Symbols.mic,
            label: l.compSwitchToVoice,
            variant: MfIconButtonVariant.surface,
            onPressed: () => context.go(Routes.companionVoice),
          ),
          const SizedBox(width: 8),
          MfIconButton(
            icon: Symbols.history,
            label: l.compConversationHistory,
            variant: MfIconButtonVariant.surface,
            onPressed: () => context.go(Routes.companionHistory),
          ),
          if (!desktop) ...[
            const SizedBox(width: 8),
            MfIconButton(
              icon: Symbols.more_vert,
              label: l.compMenuTitle,
              onPressed: () => showCompanionMenu(context, ref),
            ),
          ],
          const SizedBox(width: 8),
        ],
      ),
    );

    final chatColumn = Column(
      children: [
        header,
        Expanded(
          child: ChatMessageList(
            maxWidth: readWidth,
            padding: EdgeInsets.fromLTRB(pad, 24, pad, 24),
          ),
        ),
        Container(
          color: c.sf,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: readWidth + 48),
              child: ChatComposer(
                onPrompt: (p) => handleCompanionPrompt(ref, p),
              ),
            ),
          ),
        ),
      ],
    );

    if (!desktop) return Material(color: c.bg, child: chatColumn);

    return Material(
      color: c.bg,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: chatColumn),
          Container(
            width: MfBreakpoints.rightPanelMax,
            decoration: BoxDecoration(
              color: c.sf,
              border: BorderDirectional(start: BorderSide(color: c.bd)),
            ),
            child: const _ContextPanel(),
          ),
        ],
      ),
    );
  }
}

/// Right panel: who the companion is, guides, a suggestion, privacy, help.
class _ContextPanel extends ConsumerWidget {
  const _ContextPanel();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final chat = ref.watch(companionChatProvider);
    final n = ref.read(companionChatProvider.notifier);
    final view = ref.read(companionViewProvider.notifier);
    final suggested = chat.messages
        .where((m) => m.kind == MessageKind.activity && m.activity != null)
        .lastOrNull;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfRise(
            child: MfArtPanel(
              art: MfArt.ai,
              radius: MfRadius.card,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MfOrb(size: 48, label: l.compOrbLabel),
                  const SizedBox(height: 12),
                  Text(
                    l.compAnAiNotClinician,
                    style: t.section.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l.compPanelBody,
                    style: t.bodySmall.copyWith(
                      color: Colors.white.withValues(alpha: .9),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          MfRise(index: 1, child: MfSectionHeader(l.compGuides)),
          const SizedBox(height: 4),
          MfRise(
            index: 1,
            child: Column(
              children: [
                MfListRow(
                  icon: Symbols.edit_note,
                  iconTone: MfTone.primary,
                  title: l.compGuidedReflection,
                  subtitle: l.compReflectMeta,
                  onTap: () => view.go(CompanionView.reflect),
                ),
                MfListRow(
                  icon: Symbols.mood,
                  iconTone: MfTone.primary,
                  title: l.compMoodCheckIn,
                  subtitle: l.compOneMin,
                  onTap: () => view.go(CompanionView.mood),
                ),
                MfListRow(
                  icon: Symbols.summarize,
                  iconTone: MfTone.primary,
                  title: l.compEndSummarise,
                  subtitle: l.compSummaryOfConversation,
                  onTap: () => view.go(CompanionView.summary),
                ),
              ],
            ),
          ),
          if (suggested != null) ...[
            const SizedBox(height: 20),
            MfRise(index: 2, child: MfSectionHeader(l.compSuggestedForYou)),
            const SizedBox(height: 12),
            MfRise(
              index: 2,
              child: ActivitySuggestionCard(
                activity: suggested.activity!,
                subtitle: suggested.reason == null
                    ? l.compMinutes(suggested.activity!.minutes)
                    : l.compMinutesReason(
                        suggested.activity!.minutes,
                        suggested.reason!,
                      ),
                maxWidthFactor: 1,
              ),
            ),
          ],
          const SizedBox(height: 24),
          MfRise(index: 3, child: MfSectionHeader(l.compPrivacy)),
          const SizedBox(height: 4),
          MfRise(
            index: 3,
            child: Column(
              children: [
                MfToggleRow(
                  title: l.compPrivateConversation,
                  description: l.compPrivateShort,
                  value: chat.privateMode,
                  onChanged: n.setPrivate,
                ),
                MfListRow(
                  icon: Symbols.history,
                  title: l.compConversationHistory,
                  onTap: () => context.go(Routes.companionHistory),
                ),
                MfListRow(
                  icon: Symbols.delete,
                  title: l.compDeleteThisConversation,
                  danger: true,
                  onTap: () async {
                    final ok = await confirmDeleteConversation(context);
                    if (ok != true) return;
                    try {
                      await n.clear();
                    } on ApiException catch (e) {
                      if (context.mounted) showMfToast(context, e.message);
                      return;
                    }
                    if (context.mounted) {
                      showMfToast(context, l.compConversationDeleted);
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const MfRise(index: 4, child: NeedHelpCard()),
          const SizedBox(height: 16),
          Text(
            l.compWellbeingDisclaimer,
            style: t.caption.copyWith(color: c.tx3),
          ),
        ],
      ),
    );
  }
}
