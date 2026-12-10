import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/privacy_panel.dart' show DeletionPendingBanner;
import '../shared/profile_cards.dart';

/// WEB / Profile — the same cards in two columns: you on the left, ways
/// onward on the right.
class ProfileWeb extends StatelessWidget {
  const ProfileWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);

    Widget column(List<Widget> cards, int offset) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(height: 24),
          MfRise(index: offset + i, child: cards[i]),
        ],
      ],
    );

    const left = <Widget>[
      DeletionPendingBanner(),
      PersonSummaryCard(wide: true),
      GoalsCard(),
      AppearanceCard(),
    ];
    const right = <Widget>[ProPlanCard(), CareLinksCard(), MoreLinksCard()];

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.profProfileTitle,
                subtitle: l.profProfileWebSubtitle,
                actions: [
                  MfButton.secondary(
                    label: l.profSettingsTitle,
                    icon: Symbols.settings,
                    onPressed: () => context.go(Routes.settings),
                  ),
                  const SizedBox(width: 160, child: SignOutButton()),
                ],
              ),
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, box) {
                if (box.maxWidth < 820) {
                  return column([...left, ...right], 1);
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: column(left, 1)),
                    const SizedBox(width: 24),
                    Expanded(child: column(right, 2)),
                  ],
                );
              },
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                l.profDisclaimer,
                style: context.type.caption.copyWith(color: c.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
