import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/widgets/widgets.dart';
import '../checkout/checkout.dart';
import '../data/billing_api.dart';

String get demoPaymentLabel => l10n.billDemoPaymentLabel;

final _inrFormat = NumberFormat.currency(
  locale: 'en_IN',
  symbol: '₹',
  decimalDigits: 0,
);

/// ₹1,23,456 (whole rupees).
String inr(num v) => _inrFormat.format(v.round());

/// The demo gateway: the person chooses how the "bank" answers. Returns
/// success | pending | failed, or null when closed.
Future<String?> showDemoPaymentSheet(
  BuildContext context, {
  required int amountInr,
  String? description,
  String? footnote,
}) {
  return showMfSheet<String>(
    context,
    title: demoPaymentLabel,
    builder: (ctx) {
      final c = ctx.mf;
      final l = ctx.l10n;
      void pick(String s) => Navigator.of(ctx).pop(s);
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfBanner(
            icon: Symbols.info,
            tone: MfTone.info,
            title: demoPaymentLabel,
            body: description == null
                ? l.billDemoBody(inr(amountInr))
                : l.billDemoBodyFor(inr(amountInr), description),
          ),
          const SizedBox(height: 12),
          MfOption(
            label: l.billDemoSucceeds,
            icon: Symbols.check_circle,
            iconTone: MfTone.ok,
            mark: MfOptionMark.chevron,
            onTap: () => pick('success'),
          ),
          const SizedBox(height: 8),
          MfOption(
            label: l.billDemoPending,
            icon: Symbols.hourglass_top,
            iconTone: MfTone.info,
            mark: MfOptionMark.chevron,
            onTap: () => pick('pending'),
          ),
          const SizedBox(height: 8),
          MfOption(
            label: l.billDemoFails,
            icon: Symbols.credit_card_off,
            iconTone: MfTone.err,
            mark: MfOptionMark.chevron,
            onTap: () => pick('failed'),
          ),
          if (footnote != null) ...[
            const SizedBox(height: 12),
            Text(footnote, style: ctx.type.caption.copyWith(color: c.tx2)),
          ],
        ],
      );
    },
  );
}

/// Buys or renews Mettafy Pro ([plan] = monthly | yearly): Razorpay on the
/// web, the demo picker when no keys are set.
Future<void> startProCheckout(
  BuildContext context,
  WidgetRef ref,
  String plan,
) async {
  final api = ref.read(billingApiProvider);
  try {
    final order = await api.checkout(plan);
    if (!context.mounted) return;
    String status;
    if (order.demo) {
      final outcome = await showDemoPaymentSheet(
        context,
        amountInr: order.amountInr,
        description: order.description,
      );
      if (outcome == null) return;
      status = await api.demo(order.orderId, outcome);
    } else {
      if (!razorpayCheckoutSupported) {
        showMfToast(context, l10n.billPayOnWeb, icon: Symbols.info);
        return;
      }
      final r = await openRazorpayCheckout(order);
      if (r == null) return;
      await api.verify(r);
      status = 'paid';
    }
    refreshBilling(ref);
    if (!context.mounted) return;
    await _afterProPayment(context, ref, order.orderId, status);
  } on CheckoutUnavailable catch (e) {
    if (context.mounted) showMfToast(context, e.message, icon: Symbols.info);
  } on ApiException catch (e) {
    if (context.mounted) {
      showMfToast(context, e.message, icon: Symbols.error);
    }
  }
}

Future<void> _afterProPayment(
  BuildContext context,
  WidgetRef ref,
  String orderId,
  String status,
) async {
  final l = context.l10n;
  switch (status) {
    case 'paid':
      showMfToast(context, l.billWelcomePro);
    case 'pending':
      final again = await showMfConfirm(
        context,
        title: l.billPendingTitle,
        body: l.billPendingBody,
        cancel: l.billLater,
        confirm: l.billCheckAgain,
      );
      if (again != true || !context.mounted) return;
      try {
        final s = await ref.read(billingApiProvider).check(orderId);
        refreshBilling(ref);
        if (!context.mounted) return;
        await _afterProPayment(context, ref, orderId, s);
      } on ApiException catch (e) {
        if (context.mounted) {
          showMfToast(context, e.message, icon: Symbols.error);
        }
      }
    default:
      showMfToast(context, l.billPaymentFailed, icon: Symbols.credit_card_off);
  }
}

/// "Pro" badge for the profile header.
class ProBadge extends StatelessWidget {
  const ProBadge({super.key});

  @override
  Widget build(BuildContext context) => MfBadge(
    context.l10n.billProBadge,
    tone: MfTone.primary,
    icon: Symbols.workspace_premium,
  );
}

/// Shown instead of an error when a view needs Mettafy Pro (HTTP 402).
class UpgradeCard extends StatelessWidget {
  const UpgradeCard({
    super.key,
    this.title,
    this.message,
    this.onBack,
    this.backLabel,
  });

  final String? title;
  final String? message;
  final VoidCallback? onBack;
  final String? backLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.workspace_premium, tone: MfTone.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title ?? l.billUpgradeTitle,
                    style: context.type.cardTitle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            message ?? l.billUpgradeBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              MfButton(
                label: l.billSeeMettafyPro,
                icon: Symbols.workspace_premium,
                onPressed: () => context.push(Routes.subscription),
              ),
              if (onBack != null)
                MfLink(backLabel ?? l.billUpgradeBack, onTap: onBack),
            ],
          ),
        ],
      ),
    );
  }
}

/// A quiet "Save ₹X with Pro" link for free members on the price step.
/// Never used on crisis-adjacent screens.
class SaveWithProLink extends StatelessWidget {
  const SaveWithProLink({super.key, required this.amountInr});
  final int amountInr;

  @override
  Widget build(BuildContext context) => amountInr <= 0
      ? const SizedBox.shrink()
      : Align(
          alignment: AlignmentDirectional.centerStart,
          child: MfLink(
            context.l10n.billSaveWithPro(inr(amountInr)),
            icon: Symbols.workspace_premium,
            onTap: () => context.push(Routes.subscription),
          ),
        );
}
