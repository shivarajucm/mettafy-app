import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import 'pro_format.dart';
import 'pro_ui.dart';
import '../../../safety/data/crisis_line.dart';

/// Secure message thread with one client. Fills the height it is given:
/// header, scrolling messages, composer.
class ProMessageThread extends ConsumerStatefulWidget {
  const ProMessageThread({
    super.key,
    required this.clientId,
    this.onBack,
    this.showHeader = true,
  });

  final String clientId;
  final VoidCallback? onBack;
  final bool showHeader;

  @override
  ConsumerState<ProMessageThread> createState() => _ProMessageThreadState();
}

class _ProMessageThreadState extends ConsumerState<ProMessageThread> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _markRead();
  }

  @override
  void didUpdateWidget(ProMessageThread old) {
    super.didUpdateWidget(old);
    if (old.clientId != widget.clientId) {
      _ctrl.clear();
      _markRead();
    }
  }

  void _markRead() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(threadsProvider.notifier).markRead(widget.clientId);
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _send() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    ref.read(threadsProvider.notifier).send(widget.clientId, text);
    _ctrl.clear();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          0,
          duration: context.motion(MfMotion.component),
          curve: MfMotion.standard,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final client = ref.watch(proClientProvider(widget.clientId));
    MessageThread? thread;
    for (final th in ref.watch(threadsProvider)) {
      if (th.clientId == widget.clientId) thread = th;
    }
    final messages = thread?.messages ?? const <ProMessage>[];

    if (client == null) {
      return const Center(
        child: MfEmptyState(
          icon: Symbols.person_off,
          title: 'Conversation not available',
          body: 'This client has no active care relationship with you.',
          tone: MfTone.neutral,
        ),
      );
    }

    // Newest at the bottom; list is reversed so it opens at the latest.
    final items = <Widget>[];
    for (var i = messages.length - 1; i >= 0; i--) {
      final m = messages[i];
      items.add(_Bubble(message: m, clientName: client.firstName));
      final prev = i > 0 ? messages[i - 1] : null;
      if (prev == null || !ProFormat.sameDay(prev.at, m.at)) {
        items.add(_DaySeparator(date: m.at));
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.showHeader)
          Container(
            padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: c.bd)),
            ),
            child: Row(
              children: [
                if (widget.onBack != null) ...[
                  MfIconButton(
                    icon: Symbols.arrow_back,
                    label: 'Back to conversations',
                    onPressed: widget.onBack,
                  ),
                  const SizedBox(width: 4),
                ] else
                  const SizedBox(width: 4),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Semantics(
                        header: true,
                        child: ClientCell(
                          client: client,
                          sub: 'Messaging is part of your care relationship',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          MfIcon(Symbols.lock, size: 14, color: c.tx2),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Secure messaging · end-to-end encrypted in transit and at rest',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: t.caption.copyWith(color: c.tx2),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: messages.isEmpty
              ? Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: MfEmptyState(
                      icon: Symbols.chat,
                      title: 'No messages yet',
                      body:
                          'Start a secure conversation with ${client.firstName}. They are notified in the app.',
                    ),
                  ),
                )
              : ListView.separated(
                  controller: _scroll,
                  reverse: true,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, i) => items[i],
                ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: c.bd)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: MfTextField(
                      controller: _ctrl,
                      hint: 'Write to ${client.firstName}',
                      dense: true,
                      maxLines: 4,
                      minLines: 1,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  MfIconButton(
                    icon: Symbols.send,
                    label: 'Send message',
                    variant: MfIconButtonVariant.soft,
                    onPressed: _send,
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Messages are part of the clinical record. For emergencies, the client is shown $crisisLine.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.message, required this.clientName});
  final ProMessage message;
  final String clientName;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final me = message.fromClinician;
    return Semantics(
      label:
          '${me ? 'You' : clientName}, ${ProFormat.time(message.at)}: ${message.text}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: me
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          MfChatBubble(fromMe: me, text: message.text),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: me
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            children: [
              Text(
                ProFormat.time(message.at),
                style: context.type.caption.copyWith(color: c.tx3),
              ),
              if (!me && !message.read) ...[
                const SizedBox(width: 6),
                const MfBadge('New', tone: MfTone.primary),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _DaySeparator extends StatelessWidget {
  const _DaySeparator({required this.date});
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Expanded(child: MfDivider()),
          const SizedBox(width: 12),
          Text(
            ProFormat.day(date),
            style: context.type.caption.copyWith(
              color: c.tx2,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(child: MfDivider()),
        ],
      ),
    );
  }
}

/// Conversation list shared by the web and phone layouts.
class ProThreadList extends ConsumerStatefulWidget {
  const ProThreadList({
    super.key,
    required this.selectedId,
    required this.onSelect,
  });
  final String? selectedId;
  final ValueChanged<String> onSelect;

  @override
  ConsumerState<ProThreadList> createState() => _ProThreadListState();
}

class _ProThreadListState extends ConsumerState<ProThreadList> {
  String _q = '';

  Future<void> _newMessage() async {
    final clients = ref.read(proClientsProvider);
    final id = await showMfSheet<String>(
      context,
      title: 'New message',
      scrollable: true,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Only clients with an active care relationship are listed.',
            style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
          ),
          const SizedBox(height: 8),
          for (final cl in clients)
            MfListRow(
              title: cl.name,
              subtitle: cl.status.label,
              leading: MfAvatar(cl.initials, size: 36),
              onTap: () => Navigator.of(ctx).pop(cl.id),
            ),
        ],
      ),
    );
    if (id != null) widget.onSelect(id);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final now = ref.watch(proNowProvider);
    final threads = [...ref.watch(threadsProvider)]
      ..sort((a, b) => b.last.at.compareTo(a.last.at));
    final rows = <(MessageThread, ProClient)>[];
    for (final th in threads) {
      final cl = ref.watch(proClientProvider(th.clientId));
      if (cl == null) continue;
      if (_q.isNotEmpty && !cl.name.toLowerCase().contains(_q.toLowerCase())) {
        continue;
      }
      rows.add((th, cl));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text('Conversations', style: t.section),
                ),
              ),
              MfButton.soft(
                label: 'New message',
                icon: Symbols.edit_square,
                size: MfButtonSize.dense,
                onPressed: _newMessage,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: MfSearchField(
            hint: 'Search conversations',
            dense: true,
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: rows.isEmpty
              ? Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No conversations match “$_q”.',
                    style: t.bodySmall.copyWith(color: c.tx2),
                  ),
                )
              : FocusTraversalGroup(
                  child: ListView.builder(
                    padding: const EdgeInsets.only(bottom: 16),
                    itemCount: rows.length,
                    itemBuilder: (_, i) {
                      final (th, cl) = rows[i];
                      final selected = cl.id == widget.selectedId;
                      final preview =
                          '${th.last.fromClinician ? 'You: ' : ''}${th.last.text}';
                      return MfPressable(
                        onTap: () => widget.onSelect(cl.id),
                        selected: selected,
                        pressScale: 1,
                        borderRadius: BorderRadius.zero,
                        semanticLabel:
                            '${cl.name}. ${th.unread > 0 ? '${th.unread} unread. ' : ''}$preview',
                        builder: (context, s, child) => AnimatedContainer(
                          duration: MfMotion.micro,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? c.soft
                                : (s.hovered
                                      ? c.sf2
                                      : c.sf2.withValues(alpha: 0)),
                            border: Border(bottom: BorderSide(color: c.bd)),
                          ),
                          child: child,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MfAvatar(cl.initials, size: 40),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          cl.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: th.unread > 0
                                              ? t.bodySmall.w7
                                              : t.bodySmall.w6,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        ProFormat.relative(th.last.at, now),
                                        style: t.caption.copyWith(color: c.tx2),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          preview,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: t.caption.copyWith(
                                            color: th.unread > 0 ? c.tx : c.tx2,
                                          ),
                                        ),
                                      ),
                                      if (th.unread > 0) ...[
                                        const SizedBox(width: 8),
                                        Container(
                                          constraints: const BoxConstraints(
                                            minWidth: 20,
                                          ),
                                          height: 20,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                          ),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: c.pri,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Text(
                                            '${th.unread}',
                                            style: t.caption.copyWith(
                                              color: c.onpri,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
