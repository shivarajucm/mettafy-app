import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../shared/client_profile_parts.dart';
import '../shared/client_profile_tabs.dart';

/// WEB / Professional / Client Profile — faithful to the canvas: header
/// card, underline tabs, source legend, then a 2 : 1 split.
class ProClientProfileWeb extends ConsumerStatefulWidget {
  const ProClientProfileWeb({super.key, required this.id});
  final String id;

  @override
  ConsumerState<ProClientProfileWeb> createState() =>
      _ProClientProfileWebState();
}

class _ProClientProfileWebState extends ConsumerState<ProClientProfileWeb> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final client = ref.watch(proClientProvider(widget.id));
    if (client == null) {
      return ClientNotFound(onBack: () => context.go(Routes.proClients));
    }
    final pad = MfBreakpoints.margin(context.mfSize);

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(pad, pad, pad, pad + 16),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfBreadcrumbs(
                ['My Clients', client.name],
                onTap: (i) {
                  if (i == 0) context.go(Routes.proClients);
                },
              ),
            ),
            const SizedBox(height: 16),
            MfRise(index: 1, child: ClientHeaderCard(client: client)),
            const SizedBox(height: 24),
            MfRise(
              index: 2,
              child: MfUnderlineTabs(
                labels: profileTabs,
                index: _tab,
                onChanged: (i) => setState(() => _tab = i),
              ),
            ),
            const SizedBox(height: 24),
            ClientProfileTabBody(
              client: client,
              tab: _tab,
              onTab: (i) => setState(() => _tab = i),
            ),
            const SizedBox(height: 24),
            const RecordAccessNote(),
          ],
        ),
      ),
    );
  }
}
