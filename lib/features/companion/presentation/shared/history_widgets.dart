import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import 'companion_sheets.dart';
import 'companion_views.dart';
import 'companion_widgets.dart';

/// "Only you can see these…" (.card.soft with lock).
class HistoryPrivacyNote extends StatelessWidget {
  const HistoryPrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.lock, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.l10n.compHistoryPrivacy,
              style: context.type.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// List of past conversations in one card, each row with an actions button.
class ConversationList extends ConsumerWidget {
  const ConversationList({super.key, required this.onOpen, this.selectedId});
  final ValueChanged<ConversationSummary> onOpen;
  final String? selectedId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final list = ref.watch(conversationHistoryProvider).value ?? const [];
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        children: [
          for (var i = 0; i < list.length; i++)
            Container(
              decoration: BoxDecoration(
                color: list[i].id == selectedId ? c.soft : null,
                border: i == list.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: c.bd)),
              ),
              padding: const EdgeInsetsDirectional.fromSTEB(16, 4, 4, 4),
              child: Row(
                children: [
                  Expanded(
                    child: MfPressable(
                      onTap: () => onOpen(list[i]),
                      pressScale: .99,
                      selected: list[i].id == selectedId,
                      semanticLabel:
                          '${list[i].title}, ${list[i].date}. ${list[i].snippet}',
                      borderRadius: BorderRadius.circular(MfRadius.dense),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    list[i].title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.type.cardTitle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  list[i].date,
                                  style: context.type.caption.copyWith(
                                    color: c.tx2,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              list[i].snippet,
                              style: context.type.bodySmall.copyWith(
                                color: c.tx2,
                              ),
                            ),
                            if (list[i].shared) ...[
                              const SizedBox(height: 6),
                              MfBadge(
                                l.compSummaryShared,
                                tone: MfTone.coral,
                                icon: Symbols.share,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  MfIconButton(
                    icon: Symbols.more_vert,
                    label: l.compConvoActions,
                    color: c.tx2,
                    onPressed: () =>
                        showConversationActions(context, ref, list[i]),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Empty history (everything deleted, or nothing yet).
class HistoryEmpty extends ConsumerWidget {
  const HistoryEmpty({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MfEmptyState(
    icon: Symbols.forum,
    title: context.l10n.compNoConversations,
    body: context.l10n.compNoConversationsBody,
    action: context.l10n.compStartConversation,
    onAction: () {
      ref.read(companionViewProvider.notifier).go(CompanionView.topics);
      context.go(Routes.companion);
    },
  );
}

Future<void> deleteAllConversations(BuildContext context, WidgetRef ref) async {
  final ok = await confirmDeleteConversation(context, all: true);
  if (ok != true) return;
  try {
    await ref.read(conversationHistoryProvider.notifier).deleteAll();
  } on ApiException catch (e) {
    if (context.mounted) showMfToast(context, e.message);
    return;
  }
  if (context.mounted) showMfToast(context, context.l10n.compAllDeleted);
}

class DeleteAllButton extends ConsumerWidget {
  const DeleteAllButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Center(
    child: DangerGhostButton(
      label: context.l10n.compDeleteAllConversations,
      onPressed: () => deleteAllConversations(context, ref),
    ),
  );
}

/// A conversation's AI summary (used on the wide layout and the phone sheet).
class ConversationDetail extends ConsumerWidget {
  const ConversationDetail({super.key, required this.convo});
  final ConversationSummary convo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    Widget block(String eyebrow, String body) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(eyebrow.toUpperCase(), style: t.eyebrow.copyWith(color: c.tx2)),
        const SizedBox(height: 4),
        Text(body, style: t.body),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(convo.title, style: t.h3),
              ),
            ),
            MfBadge(l.compAiSummary, tone: MfTone.cyan),
          ],
        ),
        const SizedBox(height: 4),
        Text(convo.date, style: t.caption.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        MfCard(
          padding: const EdgeInsets.all(20),
          child: convo.hasSummary
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final b in convo.bullets)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsetsDirectional.only(
                                top: 9,
                                end: 10,
                              ),
                              child: Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: c.cyt,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                            Expanded(child: Text(b, style: t.body)),
                          ],
                        ),
                      ),
                  ],
                )
              : block(l.compNotSummarised, l.compNotSummarisedBody),
        ),
        if (convo.activity != null) ...[
          const SizedBox(height: 16),
          ActivitySuggestionCard(
            activity: convo.activity!,
            eyebrow: l.compRecommendedNext,
            subtitle: l.compActivityLine(
              convo.activity!.title,
              convo.activity!.minutes,
            ),
            maxWidthFactor: 1,
          ),
        ],
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: MfButton.secondary(
                label: l.compContinueConversation,
                onPressed: () async {
                  try {
                    await ref
                        .read(companionChatProvider.notifier)
                        .open(convo.id);
                  } on ApiException catch (e) {
                    if (context.mounted) showMfToast(context, e.message);
                    return;
                  }
                  ref
                      .read(companionViewProvider.notifier)
                      .go(CompanionView.chat);
                  if (context.mounted) context.go(Routes.companion);
                },
              ),
            ),
            const SizedBox(width: 8),
            MfIconButton(
              icon: Symbols.more_vert,
              label: l.compConvoActions,
              variant: MfIconButtonVariant.surface,
              onPressed: () => showConversationActions(context, ref, convo),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          convo.label.isNotEmpty
              ? l.compLabelSentence(convo.label)
              : l.compSummariesDisclaimer,
          style: t.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}

/// Loading and error states for the history list.
class HistoryStatus extends ConsumerWidget {
  const HistoryStatus({super.key, required this.child});
  final Widget Function(List<ConversationSummary> list) child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final h = ref.watch(conversationHistoryProvider);
    if (h.hasValue) return child(h.value!);
    if (h.hasError) {
      final e = h.error;
      return MfErrorBanner(
        title: context.l10n.compHistoryLoadError,
        body: e is ApiException ? e.message : context.l10n.compCheckConnection,
        onRetry: () => ref.invalidate(conversationHistoryProvider),
      );
    }
    return const Column(
      children: [
        MfSkeletonCard(lines: 2),
        SizedBox(height: 12),
        MfSkeletonCard(lines: 2),
      ],
    );
  }
}
