import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/capture_repository.dart';
import '../shared/capture_widgets.dart';

/// WEB / Capture — explanation and consent side by side: what is processed
/// and kept on the left, the separate choices on the right.
class CaptureIntroWeb extends ConsumerWidget {
  const CaptureIntroWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final consent = ref.watch(captureConsentProvider);
    final pad = MfBreakpoints.margin(context.mfSize);

    final explain = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CaptureExplainCards(),
        const SizedBox(height: 16),
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(l.capHowItWorks, style: context.type.section),
              ),
              const SizedBox(height: 12),
              for (final (i, s) in [
                l.capHowStep1,
                l.capHowStep2,
                l.capHowStep3,
                l.capHowStep4,
              ].indexed) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: c.soft,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${i + 1}',
                        style: context.type.caption.copyWith(
                          color: c.pri,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Text(s, style: context.type.bodySmall)),
                  ],
                ),
                const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ],
    );

    final consentCol = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(l.capConsentTitle, style: context.type.h3),
        ),
        const SizedBox(height: 4),
        Text(
          l.capConsentBody,
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 16),
        const CaptureConsentCard(),
        const SizedBox(height: 16),
        const CapturePrivacyNote(),
        const SizedBox(height: 24),
        MfButton(
          label: l.capAgreeContinue,
          size: MfButtonSize.large,
          expand: true,
          onPressed: consent.voice ? () => context.go(Routes.captureRun) : null,
        ),
        if (!consent.voice) ...[
          const SizedBox(height: 8),
          Text(
            l.capVoiceNeeded,
            textAlign: TextAlign.center,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.capUseQuestionnaire,
          expand: true,
          onPressed: () => context.go(Routes.assess),
        ),
      ],
    );

    return Material(
      color: c.bg,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          max: 1080,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfRise(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MfLink(
                      context.l10n.capAssessmentsLink,
                      icon: Symbols.arrow_back,
                      onTap: () => context.go(Routes.assess),
                    ),
                    const SizedBox(height: 12),
                    const CaptureBadges(),
                    const SizedBox(height: 8),
                    MfPageHeader(
                      title: l.capIntroTitle,
                      subtitle: l.capIntroBody,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              MfRise(
                index: 1,
                child: LayoutBuilder(
                  builder: (context, box) {
                    if (box.maxWidth < 860) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          explain,
                          const SizedBox(height: 32),
                          consentCol,
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: explain),
                        const SizedBox(width: 32),
                        Expanded(child: consentCol),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
