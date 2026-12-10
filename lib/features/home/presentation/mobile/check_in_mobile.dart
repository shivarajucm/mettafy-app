import 'package:flutter/material.dart';

import '../../../../shared/widgets/widgets.dart';
import '../shared/check_in_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// MOB / Home / Daily check-in — one column, Save pinned at the bottom.
class CheckInMobile extends StatelessWidget {
  const CheckInMobile({super.key, required this.draft, required this.actions});
  final CheckInDraft draft;
  final CheckInActions actions;

  @override
  Widget build(BuildContext context) {
    return MfPhonePage(
      topBar: MfTopBar(
        title: context.l10n.homeDailyCheckIn,
        onBack: actions.onCancel,
      ),
      footer: MfButton(
        label: context.l10n.homeSaveCheckIn,
        size: MfButtonSize.large,
        expand: true,
        loading: actions.saving,
        onPressed: draft.canSave ? actions.onSave : null,
      ),
      children: [
        MfRise(
          child: CheckInMoodCard(draft: draft, actions: actions),
        ),
        MfRise(
          index: 1,
          child: CheckInScalesCard(draft: draft, actions: actions),
        ),
        MfRise(
          index: 2,
          child: CheckInNoteCard(draft: draft, actions: actions),
        ),
        const MfRise(index: 3, child: CheckInPrivacyNote()),
      ],
    );
  }
}
