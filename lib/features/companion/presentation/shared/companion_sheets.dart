import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart'
    show myProfessionalNameProvider;
import '../../data/companion_repository.dart';
import '../../../safety/data/crisis_line.dart';

/// Where an answer came from: approved source, publisher, review.
Future<void> showSourceSheet(BuildContext context, CompanionSource s) {
  return showMfSheet<void>(
    context,
    title: context.l10n.compSourceSheetTitle,
    builder: (ctx) {
      final c = ctx.mf;
      final l = ctx.l10n;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.menu_book, tone: MfTone.cyan),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.label, style: ctx.type.cardTitle),
                    Text(
                      s.publisher,
                      style: ctx.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(s.detail, style: ctx.type.body),
          const SizedBox(height: 12),
          Row(
            children: [
              MfIcon(Symbols.verified_user, size: 16, color: c.tx2),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  s.reviewed,
                  style: ctx.type.caption.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          MfBanner(
            icon: Symbols.info,
            tone: MfTone.neutral,
            title: l.compExplainsTitle,
            body: l.compExplainsBody,
          ),
        ],
      );
    },
  );
}

/// The coral "Urgent help" button in the chat header.
Future<void> showUrgentHelpSheet(BuildContext context) {
  return showMfSheet<void>(
    context,
    title: context.l10n.compUrgentHelp,
    builder: (ctx) {
      final c = ctx.mf;
      final l = ctx.l10n;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l.compUrgentBody(crisisLine), style: ctx.type.body),
          const SizedBox(height: 8),
          Text(
            l.compUrgentAiNote,
            style: ctx.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          MfButton(
            label: l.compOpenHelpNow,
            icon: Symbols.support,
            expand: true,
            onPressed: () {
              Navigator.pop(ctx);
              context.go(Routes.crisis);
            },
          ),
          const SizedBox(height: 8),
          MfButton.secondary(
            label: l.compTalkToProfessional,
            expand: true,
            onPressed: () {
              Navigator.pop(ctx);
              context.go(Routes.care);
            },
          ),
        ],
      );
    },
  );
}

/// "Conversations and privacy" (more_vert): history, new, private mode,
/// summary, delete.
Future<void> showCompanionMenu(BuildContext context, WidgetRef ref) {
  return showMfSheet<void>(
    context,
    title: context.l10n.compMenuTitle,
    scrollable: true,
    builder: (ctx) => Consumer(
      builder: (ctx, ref, _) {
        final l = ctx.l10n;
        final chat = ref.watch(companionChatProvider);
        final n = ref.read(companionChatProvider.notifier);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            MfToggleRow(
              icon: Symbols.visibility_off,
              title: l.compPrivateConversation,
              description: chat.privateMode
                  ? l.compPrivateOn
                  : l.compPrivateOff,
              value: chat.privateMode,
              onChanged: n.setPrivate,
            ),
            const MfDivider(),
            MfListRow(
              icon: Symbols.history,
              title: l.compConversationHistory,
              onTap: () {
                Navigator.pop(ctx);
                context.go(Routes.companionHistory);
              },
            ),
            MfListRow(
              icon: Symbols.edit_square,
              title: l.compNewConversation,
              onTap: () {
                Navigator.pop(ctx);
                n.startNew();
                ref
                    .read(companionViewProvider.notifier)
                    .go(CompanionView.topics);
              },
            ),
            MfListRow(
              icon: Symbols.summarize,
              title: l.compEndSummarise,
              subtitle: chat.privateMode ? l.compShownOnceDiscarded : null,
              onTap: () {
                Navigator.pop(ctx);
                ref
                    .read(companionViewProvider.notifier)
                    .go(CompanionView.summary);
              },
            ),
            MfListRow(
              icon: Symbols.delete,
              title: l.compDeleteThisConversation,
              danger: true,
              onTap: () async {
                Navigator.pop(ctx);
                final ok = await confirmDeleteConversation(context);
                if (ok != true) return;
                try {
                  await n.clear();
                } on ApiException catch (e) {
                  if (context.mounted) showMfToast(context, e.message);
                  return;
                }
                if (context.mounted) {
                  showMfToast(context, context.l10n.compConversationDeleted);
                }
              },
            ),
          ],
        );
      },
    ),
  );
}

Future<bool?> confirmDeleteConversation(
  BuildContext context, {
  bool all = false,
}) => showMfConfirm(
  context,
  title: all
      ? context.l10n.compDeleteAllTitle
      : context.l10n.compDeleteOneTitle,
  body: all ? context.l10n.compDeleteAllBody : context.l10n.compDeleteOneBody,
  confirm: all ? context.l10n.compDeleteAll : context.l10n.compDelete,
  destructive: true,
);

/// Per-conversation actions on the history list.
Future<void> showConversationActions(
  BuildContext context,
  WidgetRef ref,
  ConversationSummary convo,
) {
  final l = context.l10n;
  return showMfSheet<void>(
    context,
    title: convo.title,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        MfListRow(
          icon: convo.shared ? Symbols.share_off : Symbols.share,
          title: convo.shared
              ? l.compStopSharing
              : l.compShareWith(
                  ref.read(myProfessionalNameProvider) ??
                      l.compYourProfessional,
                ),
          subtitle: convo.shared ? l.compSharedSubtitle : l.compShareSubtitle,
          onTap: () async {
            Navigator.pop(ctx);
            if (!convo.hasSummary) {
              showMfToast(context, l.compShareNeedsSummary);
              return;
            }
            try {
              await ref
                  .read(conversationHistoryProvider.notifier)
                  .toggleShare(convo.id);
            } on ApiException catch (e) {
              if (context.mounted) showMfToast(context, e.message);
              return;
            }
            if (context.mounted) {
              showMfToast(
                context,
                convo.shared ? l.compSharingStopped : l.compSummaryShared,
              );
            }
          },
        ),
        MfListRow(
          icon: Symbols.delete,
          title: l.compDeleteConversation,
          danger: true,
          onTap: () async {
            Navigator.pop(ctx);
            final ok = await confirmDeleteConversation(context);
            if (ok != true) return;
            try {
              await ref
                  .read(conversationHistoryProvider.notifier)
                  .delete(convo.id);
            } on ApiException catch (e) {
              if (context.mounted) showMfToast(context, e.message);
              return;
            }
            if (context.mounted) {
              showMfToast(
                context,
                l.compConversationDeleted,
                icon: Symbols.delete,
              );
            }
          },
        ),
      ],
    ),
  );
}

/// Design-review helper: preview each chat state (long-press the companion
/// name on phones, or the tune button on web).
Future<void> showChatStatePicker(BuildContext context, WidgetRef ref) {
  final n = ref.read(companionChatProvider.notifier)
    ..reduceMotion = context.reduceMotion;
  final v = ref.read(companionViewProvider.notifier);
  final l = context.l10n;
  final options = <(String, String, VoidCallback)>[
    (l.compPrevIntro, l.compIntroTitle, () => v.go(CompanionView.intro)),
    (
      l.compPrevStreaming,
      l.compPrevStreamingDesc,
      () => n.send(l.compPromptCantSwitchOff),
    ),
    (l.compPrevFailed, l.compPrevFailedDesc, n.previewFailed),
    (l.compPrevSafety, l.compPrevSafetyDesc, n.previewSafety),
    (l.compNewConversation, l.compPrevNewDesc, n.startNew),
    (
      l.compPrivateConversation,
      l.compPrevPrivateDesc,
      () => n.setPrivate(true),
    ),
    (
      l.compPrevTopics,
      l.compStartConversation,
      () => v.go(CompanionView.topics),
    ),
    (l.compMoodCheckIn, l.compOneMin, () => v.go(CompanionView.mood)),
    (
      l.compGuidedReflection,
      l.compPrevReflectDesc,
      () => v.go(CompanionView.reflect),
    ),
    (
      l.compSessionSummary,
      l.compPrevSummaryDesc,
      () => v.go(CompanionView.summary),
    ),
  ];
  return showMfSheet<void>(
    context,
    title: l.compPreviewStateTitle,
    scrollable: true,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final o in options) ...[
          MfOption(
            label: o.$1,
            description: o.$2,
            mark: MfOptionMark.chevron,
            onTap: () {
              Navigator.pop(ctx);
              v.go(CompanionView.chat);
              o.$3();
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    ),
  );
}
