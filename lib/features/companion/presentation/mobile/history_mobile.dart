import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import '../shared/history_widgets.dart';

/// MOB / Companion / Conversation History.
class HistoryMobile extends ConsumerWidget {
  const HistoryMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return MfPhonePage(
      topBar: MfTopBar(
        title: l.compConversations,
        onBack: () => context.go(Routes.companion),
        actions: [
          MfIconButton(
            icon: Symbols.edit_square,
            label: l.compNewConversation,
            onPressed: () {
              ref.read(companionChatProvider.notifier).startNew();
              ref.read(companionViewProvider.notifier).go(CompanionView.topics);
              context.go(Routes.companion);
            },
          ),
        ],
      ),
      children: [
        const MfRise(child: HistoryPrivacyNote()),
        MfRise(
          index: 1,
          child: HistoryStatus(
            child: (list) => list.isEmpty
                ? const HistoryEmpty()
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ConversationList(
                        onOpen: (c) => showMfSheet<void>(
                          context,
                          scrollable: true,
                          builder: (_) => ConversationDetail(convo: c),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const DeleteAllButton(),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
