import 'package:flutter/widgets.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';

/// Status → tone mapping for every admin status, so a status always looks the
/// same across screens. Safety statuses never use the error tone: a safety
/// event is something to review calmly, not an alarm.

extension ReviewStatusUi on ReviewStatus {
  MfTone get tone => switch (this) {
    ReviewStatus.draft => MfTone.neutral,
    ReviewStatus.inReview => MfTone.info,
    ReviewStatus.approved => MfTone.primary,
    ReviewStatus.published => MfTone.ok,
    ReviewStatus.retired => MfTone.neutral,
  };
}

extension AccountStatusUi on AccountStatus {
  MfTone get tone => switch (this) {
    AccountStatus.active => MfTone.ok,
    AccountStatus.locked => MfTone.warn,
    AccountStatus.suspended => MfTone.err,
    AccountStatus.pendingDeletion => MfTone.warn,
  };
}

extension CredentialStatusUi on CredentialStatus {
  MfTone get tone => switch (this) {
    CredentialStatus.pending => MfTone.info,
    CredentialStatus.verified => MfTone.ok,
    CredentialStatus.rejected => MfTone.warn,
  };
}

extension SafetyReviewUi on SafetyReview {
  MfTone get tone => switch (this) {
    SafetyReview.needsReview => MfTone.warn,
    SafetyReview.inReview => MfTone.info,
    SafetyReview.closed => MfTone.ok,
  };
}

extension AuditCategoryUi on AuditCategory {
  IconData get icon => switch (this) {
    AuditCategory.access => Symbols.folder_open,
    AuditCategory.admin => Symbols.edit_note,
    AuditCategory.approval => Symbols.verified,
    AuditCategory.security => Symbols.shield_lock,
    AuditCategory.data => Symbols.download,
    AuditCategory.safety => Symbols.health_and_safety,
  };

  MfTone get tone => switch (this) {
    AuditCategory.access => MfTone.info,
    AuditCategory.admin => MfTone.neutral,
    AuditCategory.approval => MfTone.primary,
    AuditCategory.security => MfTone.warn,
    AuditCategory.data => MfTone.cyan,
    AuditCategory.safety => MfTone.warn,
  };
}

/// Tone and label for a payment order status (billing orders).
MfTone orderStatusTone(String s) => switch (s) {
  'paid' => MfTone.ok,
  'pending' => MfTone.info,
  'failed' => MfTone.err,
  _ => MfTone.neutral,
};

String orderStatusLabel(String s) => switch (s) {
  'created' => 'Not completed',
  'pending' => 'Pending',
  'paid' => 'Paid',
  'failed' => 'Failed',
  'refunded' => 'Refunded',
  _ => adminHumanise(s),
};

/// Badge that never overflows a narrow table cell: it scales down instead.
class AdminBadge extends StatelessWidget {
  const AdminBadge(
    this.text, {
    super.key,
    this.tone = MfTone.neutral,
    this.icon,
  });
  final String text;
  final MfTone tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    widthFactor: 1,
    child: FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: MfBadge(text, tone: tone, icon: icon),
    ),
  );
}
