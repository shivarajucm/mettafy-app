import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../shared/client_list_parts.dart';

/// Phone layout of My Clients: search, scrolling filter chips and cards.
class ProClientsMobile extends ConsumerStatefulWidget {
  const ProClientsMobile({super.key});

  @override
  ConsumerState<ProClientsMobile> createState() => _ProClientsMobileState();
}

class _ProClientsMobileState extends ConsumerState<ProClientsMobile> {
  ClientFilter _filter = ClientFilter.all;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final all = ref.watch(proClientsProvider);
    final list = filterClients(all, _filter, _query);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        Semantics(
          header: true,
          child: Text('My Clients', style: context.type.h2),
        ),
        const SizedBox(height: 4),
        Text(
          '${all.length} people in your care',
          style: context.type.bodySmall.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 16),
        MfSearchField(
          hint: 'Search by name or language',
          label: 'Search clients',
          onChanged: (v) => setState(() => _query = v),
        ),
        const SizedBox(height: 12),
        ClientFilterChips(
          clients: all,
          value: _filter,
          scroll: true,
          onChanged: (f) => setState(() => _filter = f),
        ),
        const SizedBox(height: 16),
        if (list.isEmpty)
          MfEmptyState(
            icon: Symbols.search_off,
            title: 'No clients match',
            body: 'Try another name or clear the filter.',
            action: 'Clear filter',
            onAction: () => setState(() => _filter = ClientFilter.all),
          )
        else
          for (var i = 0; i < list.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            MfRise(
              index: i,
              child: ClientListCard(client: list[i]),
            ),
          ],
        const SizedBox(height: 16),
        const AuthorisedListNote(),
      ],
    );
  }
}
