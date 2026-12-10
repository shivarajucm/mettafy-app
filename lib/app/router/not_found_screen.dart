import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import '../../core/session/app_session.dart';
import '../../shared/widgets/widgets.dart';
import 'routes.dart';

/// Shown for an address the app doesn't know (an old bookmark, a mistyped
/// link). Calm wording, a way back to the right home for this person, and
/// crisis help always one tap away. The technical error is never shown.
class NotFoundScreen extends ConsumerWidget {
  const NotFoundScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final s = ref.watch(sessionProvider);
    final l = context.l10n;
    final (home, label) = !s.signedIn
        ? (Routes.welcome, l.shellNotFoundGoStart)
        : switch (s.role) {
            AppRole.professional => (Routes.pro, l.shellNotFoundBackWorkspace),
            AppRole.admin => (Routes.admin, l.shellNotFoundBackAdmin),
            AppRole.consumer => (Routes.home, l.shellNotFoundBackHome),
          };

    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const MfIconTile(Symbols.explore_off, size: MfTileSize.large),
                  const SizedBox(height: 20),
                  Text(
                    l.shellNotFoundTitle,
                    textAlign: TextAlign.center,
                    style: t.h2,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l.shellNotFoundBody,
                    textAlign: TextAlign.center,
                    style: t.body.copyWith(color: c.tx2),
                  ),
                  const SizedBox(height: 24),
                  MfButton(
                    label: label,
                    icon: Symbols.arrow_back,
                    expand: true,
                    onPressed: () => context.go(home),
                  ),
                  const SizedBox(height: 8),
                  MfButton.ghost(
                    label: l.commonGetHelpNow,
                    expand: true,
                    onPressed: () => context.go(Routes.crisis),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
