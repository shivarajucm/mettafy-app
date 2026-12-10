import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/design_system/design_system.dart';
import '../../core/flags/feature_flags.dart';
import '../../core/i18n/i18n.dart';
import '../../core/responsive/breakpoints.dart';
import '../../shared/widgets/widgets.dart';
import '../router/routes.dart';
import '../../features/billing/presentation/pro_offer.dart';
import 'nav_destinations.dart';
import 'shell_chrome.dart';

/// Consumer application shell.
///
///  * phone   → bottom navigation (5 tabs) + floating companion orb
///  * tablet  → 72 px rail + top bar
///  * desktop → 256 px sidebar + top bar
///
/// Same routes behind all three.
class ConsumerShell extends ConsumerWidget {
  const ConsumerShell({super.key, required this.child, required this.location});

  final Widget child;
  final String location;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ProOfferWatcher(location: location, child: _build(context, ref));

  Widget _build(BuildContext context, WidgetRef ref) {
    final size = context.mfSize;
    final companionOn = ref.watch(featureFlagsProvider).isOn(Feature.companion);

    if (size == MfSize.phone) {
      final flow = isPhoneFlow(location);
      return Scaffold(
        backgroundColor: context.mf.bg,
        body: Stack(
          children: [
            Positioned.fill(child: child),
            if (!flow && companionOn)
              PositionedDirectional(
                end: 16,
                bottom: 16,
                child: MfOrb(
                  size: 56,
                  label: context.l10n.shellOpenCompanion,
                  onTap: () => context.go(Routes.companion),
                ),
              ),
          ],
        ),
        bottomNavigationBar: flow
            ? null
            : MfBottomNav(items: consumerTabs, location: location),
      );
    }

    final collapsed = size == MfSize.tablet;
    return Scaffold(
      backgroundColor: context.mf.bg,
      body: Row(
        children: [
          MfSidebar(
            items: [
              for (final d in consumerSidebar)
                if (companionOn || d.route != Routes.companion) d,
            ],
            location: location,
            collapsed: collapsed,
            footer: [MfHelpNowItem(collapsed: collapsed)],
          ),
          Expanded(
            child: Column(
              children: [
                const MfDesktopTopBar(),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
