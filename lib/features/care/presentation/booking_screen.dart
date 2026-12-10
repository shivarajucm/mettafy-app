import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/care_repository.dart';
import 'mobile/booking_mobile.dart';
import 'shared/care_widgets.dart';
import 'web/booking_web.dart';

/// Route `/care/pro/:id/book` · MOB / Booking / Calendar and Slots → Payment
/// → Confirmation. Query: `at` (time picked on the profile), `reschedule`
/// (appointment being moved; no payment step).
class BookingScreen extends ConsumerWidget {
  const BookingScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = GoRouterState.of(context).uri.queryParameters;
    if (ref.watch(professionalByIdProvider(id)) == null) {
      return const CareNotFound();
    }
    final key = (proId: id, reschedule: q['reschedule'], at: q['at']);
    return ResponsiveLayout(
      mobile: (_) => BookingMobile(bkey: key),
      web: (_) => BookingWeb(bkey: key),
    );
  }
}

/// Unknown professional id.
class CareNotFound extends StatelessWidget {
  const CareNotFound({super.key});

  @override
  Widget build(BuildContext context) => MfPhonePage(
    topBar: const MfTopBar(),
    children: [
      CareStatePanel(
        icon: Symbols.person_search,
        tone: MfTone.neutral,
        title: context.l10n.careProNotFoundTitle,
        body: context.l10n.careProNotFoundBody,
        primary: context.l10n.careFindAProfessional,
        onPrimary: () => context.go(Routes.care),
      ),
    ],
  );
}
