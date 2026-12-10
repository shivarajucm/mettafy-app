import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engine_api.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/pathway_parts.dart';

class PathwayMobile extends ConsumerWidget {
  const PathwayMobile({
    super.key,
    required this.p,
    required this.mode,
    required this.onMode,
  });
  final Pathway p;
  final String mode;
  final ValueChanged<String> onMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    return Material(
      color: c.bg,
      child: SafeArea(
        child: Column(
          children: [
            MfTopBar(onBack: () => context.go(Routes.assess)),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                children: [
                  PathwayHeader(p: p),
                  const SizedBox(height: 20),
                  PathwayModePicker(p: p, mode: mode, onChanged: onMode),
                  const SizedBox(height: 8),
                  PathwaySteps(p: p, mode: mode),
                  const SizedBox(height: 16),
                  PathwayFacts(p: p),
                  const SizedBox(height: 8),
                  const NotDiagnosisCaption(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: MfButton(
                label: beginLabel(context, p, mode),
                expand: true,
                onPressed: () => startPathway(context, ref, p, mode),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
