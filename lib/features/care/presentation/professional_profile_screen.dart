import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/responsive/responsive_layout.dart';
import '../data/care_repository.dart';
import 'booking_screen.dart';
import 'mobile/professional_profile_mobile.dart';
import 'web/professional_profile_web.dart';

/// Route `/care/pro/:id` · MOB / Care / Profile and Credentials.
class ProfessionalProfileScreen extends ConsumerWidget {
  const ProfessionalProfileScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pro = ref.watch(professionalByIdProvider(id));
    if (pro == null) return const CareNotFound();
    return ResponsiveLayout(
      mobile: (_) => ProfessionalProfileMobile(pro: pro),
      web: (_) => ProfessionalProfileWeb(pro: pro),
    );
  }
}
