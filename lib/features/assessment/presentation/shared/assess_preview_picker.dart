import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';

/// Design-review helper: preview every state on the assessment flow board
/// and the relevant edge states. Data (the check in progress, history,
/// offline) is real and comes from the API. Opened by long-pressing the "Assess" title
/// (phone) or the tune button (web), like Home's state picker.
Future<void> showAssessPreviewPicker(BuildContext context, WidgetRef ref) {
  void open(BuildContext ctx, String route) {
    Navigator.pop(ctx);
    context.go(route);
  }

  Widget opt(
    String label,
    String? desc,
    bool selected,
    VoidCallback onTap, {
    bool radio = true,
  }) => Padding(
    padding: const EdgeInsetsDirectional.only(bottom: 8),
    child: MfOption(
      label: label,
      description: desc,
      selected: selected,
      mark: radio ? MfOptionMark.radio : MfOptionMark.chevron,
      onTap: onTap,
    ),
  );

  final l = context.l10n;
  return showMfSheet<void>(
    context,
    title: l.assessPreviewTitle,
    scrollable: true,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        opt(
          l.assessPreviewTypical,
          null,
          false,
          () => open(ctx, '${Routes.result('phq9')}?demo=typical'),
          radio: false,
        ),
        opt(
          l.assessPreviewMild,
          null,
          false,
          () => open(ctx, '${Routes.result('phq9')}?demo=mild'),
          radio: false,
        ),
        opt(
          l.assessPreviewElevated,
          null,
          false,
          () => open(ctx, '${Routes.result('phq9')}?demo=elevated'),
          radio: false,
        ),
        opt(
          l.assessPreviewIncomplete,
          null,
          false,
          () => open(ctx, '${Routes.result('phq9')}?demo=incomplete'),
          radio: false,
        ),
        opt(
          l.assessPreviewReview,
          null,
          false,
          () => open(ctx, '${Routes.result('phq9')}?demo=review'),
          radio: false,
        ),
        opt(
          l.assessPreviewSafety,
          l.assessPreviewSafetyDetail,
          false,
          () => open(ctx, '${Routes.questionnaire('phq9')}?demo=safety'),
          radio: false,
        ),
        opt(
          l.assessPreviewExpired,
          l.assessExpiredTitle,
          false,
          () => open(ctx, '${Routes.questionnaire('wellbeing')}?demo=expired'),
          radio: false,
        ),
        opt(
          l.assessPreviewProcessing,
          l.assessProcessingTitle,
          false,
          () => open(ctx, '${Routes.questionnaire('phq9')}?demo=processing'),
          radio: false,
        ),
        opt(
          l.assessPreviewLocked,
          l.assessPreviewLockedDetail,
          false,
          () => open(ctx, Routes.instrument('asrs')),
          radio: false,
        ),
      ],
    ),
  );
}
