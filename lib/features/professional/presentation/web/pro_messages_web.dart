import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../shared/message_thread.dart';

/// WEB / Professional / Messages — conversation list and thread side by
/// side, filling the viewport below the top bar.
class ProMessagesWeb extends ConsumerStatefulWidget {
  const ProMessagesWeb({super.key});

  @override
  ConsumerState<ProMessagesWeb> createState() => _ProMessagesWebState();
}

class _ProMessagesWebState extends ConsumerState<ProMessagesWeb> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final pad = MfBreakpoints.margin(context.mfSize);
    final threads = [...ref.watch(threadsProvider)]
      ..sort((a, b) => b.last.at.compareTo(a.last.at));
    final selected =
        _selected ?? (threads.isEmpty ? null : threads.first.clientId);

    return Padding(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: 'Messages',
                subtitle:
                    'Secure conversations with your clients. Replies are not monitored outside your working hours, and clients are told so.',
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: MfRise(
                index: 1,
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: c.sf,
                    borderRadius: BorderRadius.circular(MfRadius.card),
                    border: Border.all(color: c.bd),
                    boxShadow: context.sh1,
                  ),
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final listW = box.maxWidth < 760 ? 260.0 : 340.0;
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(
                            width: listW,
                            child: ProThreadList(
                              selectedId: selected,
                              onSelect: (id) => setState(() => _selected = id),
                            ),
                          ),
                          const MfDivider(vertical: true),
                          Expanded(
                            child: selected == null
                                ? const Center(
                                    child: MfEmptyState(
                                      icon: Symbols.chat,
                                      title: 'No conversation selected',
                                      body:
                                          'Choose a client on the left, or start a new message.',
                                    ),
                                  )
                                : ProMessageThread(
                                    key: ValueKey(selected),
                                    clientId: selected,
                                  ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
