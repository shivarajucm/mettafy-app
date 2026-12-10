import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/capture_repository.dart';
import '../shared/capture_widgets.dart';

/// MOB / Capture / Explanation and MOB / Capture / Consent.
class CaptureIntroMobile extends ConsumerWidget {
  const CaptureIntroMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(captureIntroProvider);
    return AnimatedSwitcher(
      duration: context.motion(MfMotion.screen),
      child: KeyedSubtree(
        key: ValueKey(step),
        child: step == CaptureIntroStep.explain
            ? const _Explain()
            : const _Consent(),
      ),
    );
  }
}

class _Explain extends ConsumerWidget {
  const _Explain();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    return MfPhonePage(
      topBar: MfTopBar(
        backLabel: l.capBackToAssessments,
        onBack: () => context.go(Routes.assess),
      ),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          MfButton(
            label: l.capContinue,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => ref
                .read(captureIntroProvider.notifier)
                .go(CaptureIntroStep.consent),
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.capUseQuestionnaire,
            expand: true,
            onPressed: () => context.go(Routes.assess),
          ),
        ],
      ),
      children: [
        MfRise(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CaptureBadges(),
              const SizedBox(height: 8),
              Semantics(
                header: true,
                child: Text(l.capIntroTitle, style: context.type.h1),
              ),
              const SizedBox(height: 8),
              Text(
                l.capIntroBody,
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        const MfRise(index: 1, child: CaptureExplainCards()),
      ],
    );
  }
}

class _Consent extends ConsumerWidget {
  const _Consent();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final consent = ref.watch(captureConsentProvider);
    return MfPhonePage(
      topBar: MfTopBar(
        onBack: () => ref
            .read(captureIntroProvider.notifier)
            .go(CaptureIntroStep.explain),
        titleWidget: CaptureStepTitle(step: 1, label: l.capStepConsent),
      ),
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!consent.voice) ...[
            Text(
              l.capVoiceNeeded,
              textAlign: TextAlign.center,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 8),
          ],
          MfButton(
            label: l.capAgreeContinue,
            size: MfButtonSize.large,
            expand: true,
            onPressed: consent.voice
                ? () => context.go(Routes.captureRun)
                : null,
          ),
          if (!consent.voice) ...[
            const SizedBox(height: 8),
            MfButton.ghost(
              label: l.capUseQuestionnaire,
              expand: true,
              onPressed: () => context.go(Routes.assess),
            ),
          ],
        ],
      ),
      children: [
        MfRise(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(l.capConsentTitle, style: context.type.h2),
              ),
              const SizedBox(height: 8),
              Text(
                l.capConsentBody,
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        const MfRise(index: 1, child: CaptureConsentCard()),
        const MfRise(index: 2, child: CapturePrivacyNote()),
      ],
    );
  }
}
