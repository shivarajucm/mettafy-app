import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../shared/client_profile_parts.dart';
import '../shared/client_profile_tabs.dart';

/// Phone layout of the client profile: compact header, scrolling underline
/// tabs and a single column. Everything the wide layout shows is here, in
/// the same order.
class ProClientProfileMobile extends ConsumerStatefulWidget {
  const ProClientProfileMobile({super.key, required this.id});
  final String id;

  @override
  ConsumerState<ProClientProfileMobile> createState() =>
      _ProClientProfileMobileState();
}

class _ProClientProfileMobileState
    extends ConsumerState<ProClientProfileMobile> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final client = ref.watch(proClientProvider(widget.id));
    if (client == null) {
      return ClientNotFound(onBack: () => context.go(Routes.proClients));
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: MfButton.ghost(
            label: 'My Clients',
            icon: Symbols.arrow_back,
            size: MfButtonSize.dense,
            semanticLabel: 'Back to My Clients',
            onPressed: () => context.go(Routes.proClients),
          ),
        ),
        const SizedBox(height: 8),
        MfRise(child: ClientHeaderCard(client: client, compact: true)),
        const SizedBox(height: 16),
        MfUnderlineTabs(
          labels: profileTabs,
          index: _tab,
          onChanged: (i) => setState(() => _tab = i),
        ),
        const SizedBox(height: 16),
        ClientProfileTabBody(
          client: client,
          tab: _tab,
          wide: false,
          onTab: (i) => setState(() => _tab = i),
        ),
        const SizedBox(height: 16),
        const RecordAccessNote(),
      ],
    );
  }
}
