import 'package:flutter/material.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/check_in_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// WEB / Home / Daily check-in — mood and scales on the left, the private
/// note and actions on the right; stacks below 820 px of content.
class CheckInWeb extends StatelessWidget {
  const CheckInWeb({super.key, required this.draft, required this.actions});
  final CheckInDraft draft;
  final CheckInActions actions;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;
    final buttons = Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.end,
      children: [
        MfButton.secondary(label: l.homeCancel, onPressed: actions.onCancel),
        MfButton(
          label: l.homeSaveCheckIn,
          loading: actions.saving,
          onPressed: draft.canSave ? actions.onSave : null,
        ),
      ],
    );

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CheckInMoodCard(draft: draft, actions: actions),
        const SizedBox(height: 24),
        CheckInScalesCard(draft: draft, actions: actions),
      ],
    );
    final right = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CheckInNoteCard(draft: draft, actions: actions),
        const SizedBox(height: 24),
        const CheckInPrivacyNote(),
        const SizedBox(height: 24),
        buttons,
      ],
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1040,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                eyebrow: l.homeEyebrow,
                title: l.homeDailyCheckIn,
                subtitle: l.homeCheckInSubtitle,
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 820) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [left, const SizedBox(height: 24), right],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: left),
                      const SizedBox(width: 24),
                      Expanded(flex: 2, child: right),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                l.homeNotDiagnoseFooter,
                style: context.type.caption.copyWith(color: context.mf.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
