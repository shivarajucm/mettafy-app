import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../shared/appointment_detail_body.dart';
import '../shared/care_widgets.dart';

/// MOB / Appointment / Details.
class AppointmentDetailMobile extends ConsumerWidget {
  const AppointmentDetailMobile({
    super.key,
    required this.id,
    this.previewJoin = false,
  });
  final String id;
  final bool previewJoin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(appointmentByIdProvider(id));
    final now = ref.watch(careNowProvider);
    final l = context.l10n;
    return MfPhonePage(
      topBar: MfTopBar(
        title: l.careAppointmentTitle,
        onBack: () =>
            context.canPop() ? context.pop() : context.go(Routes.appointments),
        actions: [
          if (a != null)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: appointmentStatusBadge(a, now),
            ),
        ],
      ),
      children: [
        if (a == null)
          CareStatePanel(
            icon: Symbols.event_busy,
            tone: MfTone.neutral,
            title: l.careAppointmentNotFoundTitle,
            body: l.careAppointmentNotFoundBody,
            primary: l.careAllAppointments,
            onPrimary: () => context.go(Routes.appointments),
          )
        else
          AnimatedSwitcher(
            duration: context.motion(MfMotion.component),
            child: KeyedSubtree(
              key: ValueKey(a.status),
              child: AppointmentDetailBody(
                appointment: a,
                previewJoinOpen: previewJoin,
              ),
            ),
          ),
      ],
    );
  }
}
