import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/assessment_repository.dart';
import 'mobile/instrument_intro_mobile.dart';
import 'shared/assess_widgets.dart';
import 'web/instrument_intro_web.dart';

/// Route `/assess/:id` · MOB / Assessment / Details and Consent.
/// Focused screenings show MOB / States / Permission Denied instead.
class InstrumentIntroScreen extends ConsumerWidget {
  const InstrumentIntroScreen({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ins = ref.watch(instrumentProvider(id));
    if (ins == null) return const CheckNotFound();
    if (ins.locked) return _LockedCheck(title: ins.title);
    return ResponsiveLayout(
      mobile: (_) => InstrumentIntroMobile(instrument: ins),
      web: (_) => InstrumentIntroWeb(instrument: ins),
    );
  }
}

/// One responsive layout: centred message, one clear way forward.
class _LockedCheck extends StatelessWidget {
  const _LockedCheck({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    final body = Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LockedCheckBody(),
              if (context.isWide) ...[
                const SizedBox(height: 32),
                const LockedCheckActions(),
              ],
            ],
          ),
        ),
      ),
    );
    return Material(
      color: context.mf.bg,
      child: SafeArea(
        child: Column(
          children: [
            MfTopBar(title: title, onBack: () => context.go(Routes.assess)),
            Expanded(child: body),
            if (!context.isWide)
              const Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
                child: LockedCheckActions(),
              ),
          ],
        ),
      ),
    );
  }
}
