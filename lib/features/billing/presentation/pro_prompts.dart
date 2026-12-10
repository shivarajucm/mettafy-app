import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/models/models.dart';
import '../../../shared/widgets/widgets.dart';
import '../../care/data/care_repository.dart';
import '../data/billing_api.dart';

/// Quiet, always-dismissable-by-ignoring pointers to Mettafy Pro.
///
/// Placement rule: only where the saving is relevant (profile, finding a
/// professional, appointments). Never on Home, crisis, check-ins or the AI
/// companion. Nothing shows while the plan is loading or unknown.

/// The Pro consultation discount in whole percent, as the server prices it
/// (admin-editable). Worked out from a ₹1,000 quote so it never drifts from
/// what booking charges.
final proDiscountPercentProvider = FutureProvider<int>((ref) async {
  ref.watch(billingMeProvider);
  final q = await ref.read(billingApiProvider).quote(1000);
  final saving = q.pro ? q.proSavingInr : q.saveWithProInr;
  return (saving / 10).round();
});

/// Free member whose plan has loaded (so prompts never flash for Pro members).
bool _isKnownFree(WidgetRef ref) {
  final me = ref.watch(billingMeProvider).value;
  return me != null && !me.pro;
}

String _inr(int v) => NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 0,
).format(v);

/// Profile: a small card. Free → what Pro gives; Pro → plan status.
class ProPlanCard extends ConsumerWidget {
  const ProPlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(billingMeProvider).value;
    final pct = ref.watch(proDiscountPercentProvider).value;
    if (me == null || pct == null) return const SizedBox.shrink();
    final c = context.mf;
    final l = context.l10n;

    final String title;
    final String subtitle;
    if (me.pro) {
      title = 'Mettafy Pro';
      subtitle = me.periodEnd == null
          ? l.billPlanCardPro(pct)
          : l.billPlanCardProUntil(
              pct,
              localDate('d MMM y').format(me.periodEnd!),
            );
    } else {
      final plans = ref.watch(plansProvider).value?.plans ?? const [];
      final yearly = plans.where((p) => p.yearly).firstOrNull;
      final from = yearly?.monthlyEquivalentInr;
      title = l.billGetMettafyPro;
      subtitle = from == null
          ? l.billPlanCardFree(pct)
          : l.billPlanCardFreeFrom(pct, _inr(from));
    }

    return MfCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: MfListRow(
        title: title,
        subtitle: subtitle,
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: c.soft,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: MfIcon(Symbols.workspace_premium, color: c.pri, size: 22),
        ),
        onTap: () => context.push(Routes.subscription),
      ),
    );
  }
}

/// Find a professional: one line under the results count, free members only.
class ProConsultNote extends ConsumerWidget {
  const ProConsultNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pct = ref.watch(proDiscountPercentProvider).value;
    if (!_isKnownFree(ref) || pct == null || pct <= 0) {
      return const SizedBox.shrink();
    }
    final c = context.mf;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          MfIcon(Symbols.workspace_premium, size: 16, color: c.pri),
          Text(
            l.billConsultNote(pct),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          MfLink(l.billSeePro, onTap: () => context.push(Routes.subscription)),
        ],
      ),
    );
  }
}

/// Appointments: what Pro would have saved on the free member's paid
/// bookings in the last 12 months. Shows only when there is a real saving.
class ProSavingsNote extends ConsumerWidget {
  const ProSavingsNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pct = ref.watch(proDiscountPercentProvider).value;
    if (!_isKnownFree(ref) || pct == null || pct <= 0) {
      return const SizedBox.shrink();
    }
    final now = ref.watch(careNowProvider);
    final since = now.subtract(const Duration(days: 365));
    var listed = 0;
    for (final d in ref.watch(careDetailsProvider).values) {
      final a = d.appointment;
      if (d.paymentState != 'paid' ||
          a.status == AppointmentStatus.cancelled ||
          a.start.isBefore(since)) {
        continue;
      }
      listed += d.pricing?.listFeeInr ?? a.feeInr;
    }
    final saved = (listed * pct / 100).floor();
    if (saved <= 0) return const SizedBox.shrink();
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.normal,
      child: Row(
        children: [
          MfIcon(Symbols.workspace_premium, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              context.l10n.billSavingsNote(_inr(saved)),
              style: context.type.bodySmall,
            ),
          ),
          const SizedBox(width: 8),
          MfLink(
            context.l10n.billSeePro,
            onTap: () => context.push(Routes.subscription),
          ),
        ],
      ),
    );
  }
}
