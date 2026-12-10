import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/message_thread.dart';

/// MOB / Professional / Messages — the list, then a full-height thread.
class ProMessagesMobile extends StatefulWidget {
  const ProMessagesMobile({super.key});

  @override
  State<ProMessagesMobile> createState() => _ProMessagesMobileState();
}

class _ProMessagesMobileState extends State<ProMessagesMobile> {
  String? _open;

  @override
  Widget build(BuildContext context) {
    final open = _open;
    return PopScope(
      canPop: open == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _open = null);
      },
      child: ColoredBox(
        color: context.mf.sf,
        child: AnimatedSwitcher(
          duration: context.motion(MfMotion.screen),
          switchInCurve: MfMotion.enter,
          switchOutCurve: MfMotion.exit,
          child: open == null
              ? MfRise(
                  key: const ValueKey('list'),
                  child: ProThreadList(
                    selectedId: null,
                    onSelect: (id) => setState(() => _open = id),
                  ),
                )
              : ProMessageThread(
                  key: ValueKey(open),
                  clientId: open,
                  onBack: () => setState(() => _open = null),
                ),
        ),
      ),
    );
  }
}
