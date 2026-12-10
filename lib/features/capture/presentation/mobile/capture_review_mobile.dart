import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/capture_repository.dart';
import '../shared/review_widgets.dart';

/// MOB / Capture / Result and Limitations (+ Delete Recording sheet).
class CaptureReviewMobile extends ConsumerWidget {
  const CaptureReviewMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final r = ref.watch(captureReviewProvider).value;
    final deleted = r?.summaryDeleted ?? false;
    return MfPhonePage(
      topBar: MfTopBar(
        backLabel: l.capBackToAssessments,
        onBack: () => context.go(Routes.assess),
        titleWidget: Semantics(
          header: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                r?.title ?? l.capVoiceCheckInTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.section,
              ),
              Text(
                captureDateOf(r),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: MfBadge(l.capBadgeExperimental, tone: MfTone.cyan),
          ),
        ],
      ),
      children: deleted
          ? const [MfRise(child: CheckInDeleted())]
          : r == null
          ? const [MfRise(child: CaptureReviewGate())]
          : const [
              MfRise(child: ObservationCard()),
              MfRise(index: 1, child: LimitsCard()),
              MfRise(index: 2, child: TalkItThroughCard()),
              MfRise(index: 3, child: ReviewActions()),
              MfRise(index: 4, child: RetentionNote()),
            ],
    );
  }
}
