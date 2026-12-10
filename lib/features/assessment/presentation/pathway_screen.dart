import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/engine_api.dart';
import 'mobile/pathway_mobile.dart';
import 'web/pathway_web.dart';

/// Route `/assess/pathways/:id` · what a guided assessment involves, how
/// long each mode takes, why each step is asked, and what it cannot do.
class PathwayScreen extends ConsumerStatefulWidget {
  const PathwayScreen({super.key, required this.id});
  final String id;
  @override
  ConsumerState<PathwayScreen> createState() => _PathwayScreenState();
}

class _PathwayScreenState extends ConsumerState<PathwayScreen> {
  String? mode;
  bool starting = false;

  @override
  Widget build(BuildContext context) {
    final p = ref.watch(pathwayProvider(widget.id));
    final c = context.mf;
    return p.when(
      loading: () => Material(
        color: c.bg,
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Material(
        color: c.bg,
        child: SafeArea(
          child: Column(
            children: [
              MfTopBar(onBack: () => context.go(Routes.assess)),
              Padding(
                padding: const EdgeInsets.all(20),
                child: MfBanner(
                  icon: Icons.cloud_off,
                  title: context.l10n.engPathwayMissing,
                  tone: MfTone.warn,
                  action: MfButton.soft(
                    label: context.l10n.engTryAgain,
                    size: MfButtonSize.dense,
                    onPressed: () => ref.invalidate(pathwayProvider(widget.id)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      data: (p) {
        final m = mode ?? p.defaultMode;
        void change(String v) => setState(() => mode = v);
        return ResponsiveLayout(
          mobile: (_) => PathwayMobile(p: p, mode: m, onMode: change),
          web: (_) => PathwayWeb(p: p, mode: m, onMode: change),
        );
      },
    );
  }
}
