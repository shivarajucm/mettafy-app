import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/booking_steps.dart';
import '../shared/care_widgets.dart';

/// WEB / Care / Profile: profile on the left, booking panel on the right.
class ProfessionalProfileWeb extends StatelessWidget {
  const ProfessionalProfileWeb({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final p = pro;

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfRise(child: ProfileHeader(pro: p, large: true)),
        const SizedBox(height: 24),
        MfRise(index: 1, child: ScopeCard(pro: p)),
        const SizedBox(height: 16),
        MfRise(index: 2, child: AboutCard(pro: p)),
        const SizedBox(height: 16),
        MfRise(index: 3, child: CredentialsCard(pro: p)),
        const SizedBox(height: 16),
        MfRise(index: 4, child: ReviewsSection(pro: p)),
      ],
    );

    final side = MfRise(
      index: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConsultationsCard(pro: p),
          const SizedBox(height: 16),
          MfCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                NextAvailable(
                  pro: p,
                  onPick: (d) => context.go(bookLocation(p.id, at: d)),
                ),
                const SizedBox(height: 16),
                MfButton(
                  label: context.l10n.careSeeAllAvailability,
                  icon: Symbols.event_available,
                  expand: true,
                  onPressed: () => context.go(Routes.book(p.id)),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1120,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfBreadcrumbs([
              context.l10n.careFindAProfessional,
              p.name,
            ], onTap: (_) => context.go(Routes.care)),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, box) {
                if (box.maxWidth < 820) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [main, const SizedBox(height: 24), side],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: main),
                    const SizedBox(width: 24),
                    SizedBox(width: 360, child: side),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
