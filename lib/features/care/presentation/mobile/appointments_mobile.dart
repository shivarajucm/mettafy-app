import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/appointments_list.dart';

/// MOB / Appointments — upcoming, past and cancelled.
class AppointmentsMobile extends StatelessWidget {
  const AppointmentsMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return MfPhonePage(
      // Bottom space keeps the last card clear of the floating orb.
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
      topBar: MfTopBar(
        title: l.careAppointmentsTitle,
        actions: [
          MfIconButton(
            icon: Symbols.person_search,
            label: l.careFindAProfessional,
            onPressed: () => context.go(Routes.care),
          ),
        ],
      ),
      children: [
        const AppointmentTabs(),
        const AppointmentList(),
        const MfRise(index: 3, child: CarePlanLinkCard()),
        const ProSavingsNote(),
        Text(
          l.careRemindersPrivacyNote,
          textAlign: TextAlign.center,
          style: context.type.caption.copyWith(color: context.mf.tx3),
        ),
      ],
    );
  }
}
