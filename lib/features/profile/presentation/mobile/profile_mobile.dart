import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/privacy_panel.dart' show DeletionPendingBanner;
import '../shared/profile_cards.dart';

/// MOB / Profile — who you are, what you are working on, and every way out
/// to care, settings and help.
class ProfileMobile extends StatelessWidget {
  const ProfileMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    const cards = <Widget>[
      DeletionPendingBanner(),
      PersonSummaryCard(),
      GoalsCard(),
      ProPlanCard(),
      CareLinksCard(),
      MoreLinksCard(),
      AppearanceCard(),
      SignOutButton(),
    ];
    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(l.profProfileTitle, style: context.type.h2),
                      ),
                    ),
                    MfIconButton(
                      icon: Symbols.settings,
                      label: l.profSettingsTitle,
                      onPressed: () => context.go(Routes.settings),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              // Bottom space keeps the last card clear of the floating orb.
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
              sliver: SliverList.list(
                children: [
                  for (var i = 0; i < cards.length; i++) ...[
                    if (i > 0) const SizedBox(height: 16),
                    MfRise(index: i, child: cards[i]),
                  ],
                  const SizedBox(height: 16),
                  Text(
                    l.profDisclaimer,
                    textAlign: TextAlign.center,
                    style: context.type.caption.copyWith(color: c.tx3),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
