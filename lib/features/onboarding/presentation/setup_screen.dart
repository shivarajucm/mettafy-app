import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/not_found_screen.dart';
import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/onboarding_repository.dart';
import 'shared/onboarding_step_view.dart';
import 'web/onboarding_split.dart';

/// Route `/setup/:part` · one part of the Home setup card (about you, the
/// wellbeing check-in, the first routine). Saves when the part ends and
/// returns Home; back on its first screen returns Home without saving.
class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key, required this.part});
  final String part;

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  late final SetupPart? _part = SetupPart.byName(widget.part);

  @override
  void initState() {
    super.initState();
    final part = _part;
    if (part == null) return;
    Future.microtask(
      () => ref.read(onboardingProvider.notifier).startPart(part),
    );
  }

  Future<void> _save() async {
    final n = ref.read(onboardingProvider.notifier);
    final l = context.l10n;
    try {
      await n.savePart();
    } on ApiException catch (e) {
      n.resumePart();
      if (mounted) showMfToast(context, e.message, icon: Symbols.error);
      return;
    }
    if (!mounted) return;
    showMfToast(context, l.setupSaved);
    context.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final part = _part;
    if (part == null) return const NotFoundScreen();
    ref.listen(onboardingProvider.select((s) => s.partEnded), (was, now) {
      if (now && was != true) _save();
    });
    // Until startPart has run, the flow is still on Get started.
    final ready = ref.watch(onboardingProvider.select((s) => s.part == part));
    final view = ready
        ? const OnboardingStepView()
        : const ColoredBox(color: Colors.transparent);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (!ref.read(onboardingProvider.notifier).back()) {
          context.go(Routes.home);
        }
      },
      child: ResponsiveLayout(
        mobile: (_) => view,
        web: (_) => OnboardingSplit(story: SplitStory.onboarding, child: view),
      ),
    );
  }
}
