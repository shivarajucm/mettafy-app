import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/responsive/responsive_layout.dart';
import 'mobile/appointment_detail_mobile.dart';
import 'web/appointments_web.dart';
import '../../../core/flags/build_flags.dart';

/// Route `/appointments/:id` · MOB / Appointment / Details + Cancellation.
/// On tablet and desktop the list stays beside the detail.
/// Design review (debug builds): `?preview=join` shows the join window open.
class AppointmentDetailScreen extends StatelessWidget {
  const AppointmentDetailScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    final preview =
        designPreviews &&
        GoRouterState.of(context).uri.queryParameters['preview'] == 'join';
    return ResponsiveLayout(
      mobile: (_) => AppointmentDetailMobile(id: id, previewJoin: preview),
      web: (_) => AppointmentsWeb(selectedId: id, previewJoin: preview),
    );
  }
}
