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
import '../shared/review_widgets.dart';

/// WEB / Capture / Result — observations and limits on the left; what to do
/// with it (talk, share, keep or delete) on the right.
class CaptureReviewWeb extends ConsumerWidget {
  const CaptureReviewWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final r = ref.watch(captureReviewProvider).value;
    final deleted = r?.summaryDeleted ?? false;
    final pad = MfBreakpoints.margin(context.mfSize);

    const left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [ObservationCard(), SizedBox(height: 16), LimitsCard()],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(l.capWhatNext, style: context.type.section),
        ),
        const SizedBox(height: 12),
        const TalkItThroughCard(),
        const SizedBox(height: 16),
        const ReviewActions(),
        const SizedBox(height: 16),
        const RetentionNote(),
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
                    MfBadge(l.capBadgeExperimental, tone: MfTone.cyan),
                    const SizedBox(height: 8),
                    MfPageHeader(
                      title: r?.title ?? l.capVoiceCheckInTitle,
                      subtitle: captureDateOf(r),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              MfRise(
                index: 1,
                child: r == null && !deleted
                    ? Align(
                        alignment: AlignmentDirectional.topStart,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: const CaptureReviewGate(),
                        ),
                      )
                    : deleted
                    ? Align(
                        alignment: AlignmentDirectional.topStart,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 560),
                          child: const CheckInDeleted(),
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, box) {
                          if (box.maxWidth < 860) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                left,
                                const SizedBox(height: 24),
                                right,
                              ],
                            );
                          }
                          return Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Expanded(flex: 3, child: left),
                              const SizedBox(width: 32),
                              Expanded(flex: 2, child: right),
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
