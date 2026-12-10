import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import '../shared/history_widgets.dart';

/// WEB / Companion / Conversation History — list and summary side by side.
class HistoryWeb extends ConsumerWidget {
  const HistoryWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(conversationHistoryProvider);
    final list = history.value ?? const <ConversationSummary>[];
    final selectedId = ref.watch(selectedConversationProvider);
    final selected =
        list.where((c) => c.id == selectedId).firstOrNull ?? list.firstOrNull;
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;

    return Material(
      color: context.mf.bg,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfRise(
                child: MfPageHeader(
                  breadcrumbs: [l.compCompanion, l.compConversations],
                  title: l.compConversations,
                  subtitle: l.compHistorySubtitle,
                  actions: [
                    MfButton.secondary(
                      label: l.compBackToChat,
                      icon: Symbols.arrow_back,
                      onPressed: () => context.go(Routes.companion),
                    ),
                    MfButton(
                      label: l.compNewConversation,
                      icon: Symbols.edit_square,
                      onPressed: () {
                        ref.read(companionChatProvider.notifier).startNew();
                        ref
                            .read(companionViewProvider.notifier)
                            .go(CompanionView.topics);
                        context.go(Routes.companion);
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (!history.hasValue)
                MfRise(
                  index: 1,
                  child: HistoryStatus(child: (_) => const SizedBox.shrink()),
                )
              else if (list.isEmpty)
                const MfRise(index: 1, child: HistoryEmpty())
              else
                MfRise(
                  index: 1,
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final listCol = Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const HistoryPrivacyNote(),
                          const SizedBox(height: 16),
                          ConversationList(
                            selectedId: selected?.id,
                            onOpen: (c) => ref
                                .read(selectedConversationProvider.notifier)
                                .select(c.id),
                          ),
                          const SizedBox(height: 8),
                          const DeleteAllButton(),
                        ],
                      );
                      final detail = selected == null
                          ? const SizedBox.shrink()
                          : MfCard(
                              padding: const EdgeInsets.all(24),
                              child: ConversationDetail(convo: selected),
                            );
                      if (box.maxWidth < 820) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            listCol,
                            const SizedBox(height: 24),
                            detail,
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(width: 380, child: listCol),
                          const SizedBox(width: 24),
                          Expanded(child: detail),
                        ],
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
