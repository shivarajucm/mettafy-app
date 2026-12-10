import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engine_api.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/pathway_parts.dart';

/// Desktop: steps on the left, the facts and the start button on the right.
class PathwayWeb extends ConsumerWidget {
  const PathwayWeb({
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
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(32, 16, 32, 40),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1040),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfLink(
                  context.l10n.engBackToAssess,
                  onTap: () => context.go(Routes.assess),
                ),
                const SizedBox(height: 16),
                PathwayHeader(p: p),
                const SizedBox(height: 24),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: MfCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            PathwayModePicker(
                              p: p,
                              mode: mode,
                              onChanged: onMode,
                            ),
                            const SizedBox(height: 8),
                            PathwaySteps(p: p, mode: mode),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          MfButton(
                            label: beginLabel(context, p, mode),
                            expand: true,
                            size: MfButtonSize.large,
                            onPressed: () =>
                                startPathway(context, ref, p, mode),
                          ),
                          const SizedBox(height: 16),
                          PathwayFacts(p: p),
                          const SizedBox(height: 8),
                          const NotDiagnosisCaption(),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
