import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/pro_benefits.dart';
import '../../../billing/presentation/pro_offer.dart'
    show preferredPlanProvider;
import '../../../billing/data/billing_api.dart';
import '../../../billing/presentation/billing_widgets.dart';
import 'settings_widgets.dart';

/// Settings → Subscription: Free vs Mettafy Pro (blueprint §18.2). Safety
/// support is outside every plan and says so first. Pro is prepaid (no
/// auto-renew): cancelling keeps Pro until the end of the paid period.
class SubscriptionPanel extends ConsumerStatefulWidget {
  const SubscriptionPanel({super.key});

  @override
  ConsumerState<SubscriptionPanel> createState() => _SubscriptionPanelState();
}

class _SubscriptionPanelState extends ConsumerState<SubscriptionPanel> {
  String _period = 'yearly';

  /// A plan was chosen before arriving (the Pro offer, or a renewal
  /// reminder's `?plan=`).
  bool _chosen = false;
  bool _readRoute = false;

  @override
  void initState() {
    super.initState();
    // The Pro offer may have chosen a plan already.
    final preferred = ref.read(preferredPlanProvider);
    if (preferred != null) {
      _period = preferred;
      _chosen = true;
      // Use it once; later visits start from the default again.
      Future.microtask(
        () => ref.read(preferredPlanProvider.notifier).set(null),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_readRoute) return;
    _readRoute = true;
    // `/settings/subscription?plan=yearly|monthly` (renewal reminders).
    final plan = _routePlan(context);
    if (plan == 'monthly' || plan == 'yearly') {
      _period = plan!;
      _chosen = true;
    }
  }

  static String? _routePlan(BuildContext context) {
    try {
      return GoRouterState.of(context).uri.queryParameters['plan'];
    } catch (_) {
      return null; // shown outside a route (previews)
    }
  }

  bool _busy = false;

  Future<void> _buy(String plan) async {
    setState(() => _busy = true);
    await startProCheckout(context, ref, plan);
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _cancel(BillingMe me) async {
    final l = context.l10n;
    final end = me.periodEnd == null ? null : formatDate(me.periodEnd!);
    final ok = await showMfConfirm(
      context,
      title: l.profCancelProTitle,
      body: end == null ? l.profCancelProNoRenew : l.profCancelProBody(end),
      cancel: l.profKeepPro,
      confirm: l.profCancelPro,
      destructive: true,
    );
    if (ok != true || !mounted) return;
    try {
      await ref.read(billingApiProvider).cancel();
      refreshBilling(ref);
      if (mounted) {
        showMfToast(
          context,
          end == null ? l.profProCancelled : l.profProCancelledUntil(end),
        );
      }
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message, icon: Symbols.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final meAsync = ref.watch(billingMeProvider);
    final plansAsync = ref.watch(plansProvider);
    final me = meAsync.value;
    final info = plansAsync.value;
    final pro = me?.pro ?? false;

    final plans = info?.plans ?? const <ProPlan>[];
    ProPlan? byCode(String code) {
      for (final p in plans) {
        if (p.code == code) return p;
      }
      return null;
    }

    final monthly = byCode('monthly');
    final yearly = byCode('yearly');
    final chosen = byCode(_period) ?? (plans.isEmpty ? null : plans.first);

    return PanelColumn(
      children: [
        MfCard(
          variant: MfCardVariant.soft,
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIcon(Symbols.volunteer_activism, color: c.pri),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.profCrisisFreeTitle, style: context.type.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      l.profCrisisFreeBody,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                    const SizedBox(height: 4),
                    MfLink(
                      l.profOpenHelpNow,
                      onTap: () => context.push(Routes.crisis),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (meAsync.hasError || plansAsync.hasError)
          MfErrorBanner(
            onRetry: () {
              ref.invalidate(billingMeProvider);
              ref.invalidate(plansProvider);
            },
          )
        else if (me == null || info == null)
          const MfSkeletonCard()
        else ...[
          if (pro) _ProStatus(me: me, onCancel: () => _cancel(me)),
          if (pro && me.endsWithin(7) && me.paymentMode != 'misconfigured')
            Builder(
              builder: (context) {
                final plan =
                    byCode(_chosen ? _period : (me.planCode ?? _period)) ??
                    chosen;
                if (plan == null) return const SizedBox.shrink();
                return _RenewSoon(
                  me: me,
                  plan: plan,
                  discountRate: info.discountRate,
                  busy: _busy,
                  onRenew: () => _buy(plan.code),
                );
              },
            ),
          if (!pro) const ProBenefitsGrid(),
          if (plans.length > 1)
            MfSegmented<String>(
              items: [for (final p in plans) p.code],
              value: chosen?.code ?? _period,
              onChanged: (v) => setState(() => _period = v),
              labelOf: (v) => v == 'yearly'
                  ? (yearly != null && yearly.savingPercent > 0
                        ? l.profYearlySave(yearly.savingPercent)
                        : l.profYearly)
                  : l.profMonthly,
            ),
          MfAutoGrid(
            minItemWidth: 260,
            gap: 16,
            maxColumns: 2,
            children: [
              _PlanCard(
                name: l.profPlanFree,
                price: '₹0',
                per: l.profPerAlways,
                current: !pro,
                features: info.freePerks,
              ),
              if (chosen != null)
                _PlanCard(
                  name: 'Mettafy Pro',
                  price: inr(chosen.priceInr),
                  per: chosen.yearly ? l.profPerYear : l.profPerMonth,
                  highlight: true,
                  current: pro,
                  subPrice: chosen.yearly
                      ? [
                          if (chosen.monthlyEquivalentInr != null)
                            l.profAboutPerMonth(
                              inr(chosen.monthlyEquivalentInr!),
                            ),
                          if (chosen.savingInr > 0)
                            monthly == null
                                ? l.profYouSaveVsMonthly(inr(chosen.savingInr))
                                : l.profYouSaveVs12(
                                    inr(chosen.savingInr),
                                    inr(monthly.priceInr),
                                  ),
                        ].join(' · ')
                      : null,
                  features: info.perks,
                  note: [
                    l.profPrepaidNote,
                    if (me.demo) '$demoPaymentLabel.',
                    if (me.paymentMode == 'misconfigured')
                      l.profPaymentsUnavailable,
                  ].join(' '),
                  action: me.paymentMode == 'misconfigured'
                      ? null
                      : MfButton(
                          label: pro
                              ? l.profAddMonths(chosen.yearly ? 12 : 1)
                              : chosen.yearly
                              ? l.profGetProYearly
                              : l.profGetProMonthly,
                          icon: Symbols.workspace_premium,
                          expand: true,
                          loading: _busy,
                          onPressed: _busy ? null : () => _buy(chosen.code),
                        ),
                ),
            ],
          ),
        ],
        SettingsGroup(
          children: [
            MfListRow(
              title: l.profConsultSeparate,
              subtitle: pro
                  ? l.profConsultSubPro(_pct(info?.discountRate))
                  : l.profConsultSubFree(_pct(info?.discountRate)),
              icon: Symbols.stethoscope,
              iconTone: MfTone.coral,
              onTap: () => context.go(Routes.care),
            ),
          ],
        ),
        const _Receipts(),
      ],
    );
  }
}

String _pct(double? rate) {
  final v = (rate ?? 0.15) * 100;
  return v == v.roundToDouble() ? v.round().toString() : v.toStringAsFixed(1);
}

/// Pro ends within 7 days: when, and renewing (time is added to the
/// current end, so nothing paid is lost). Calm, no countdown.
class _RenewSoon extends StatelessWidget {
  const _RenewSoon({
    required this.me,
    required this.plan,
    required this.discountRate,
    required this.busy,
    required this.onRenew,
  });

  final BillingMe me;
  final ProPlan plan;
  final double discountRate;
  final bool busy;
  final VoidCallback onRenew;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final end = localDate('d MMM').format(me.periodEnd!);
    final cancelled = me.cancelAtPeriodEnd || me.status == 'cancelled';
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MfIcon(Symbols.event, color: c.pri),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    plan.yearly
                        ? l.profEndsRenewYearly(end)
                        : l.profEndsRenewMonthly(end),
                    style: context.type.cardTitle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            [
              if (cancelled) l.profPlanEndsAsChosen(end),
              l.profRenewingAdds(plan.yearly ? 12 : 1, end, _pct(discountRate)),
            ].join(' '),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: plan.yearly
                ? l.profRenewYearlyPrice(inr(plan.priceInr))
                : l.profRenewMonthlyPrice(inr(plan.priceInr)),
            icon: Symbols.workspace_premium,
            loading: busy,
            onPressed: busy ? null : onRenew,
          ),
        ],
      ),
    );
  }
}

class _ProStatus extends StatelessWidget {
  const _ProStatus({required this.me, required this.onCancel});
  final BillingMe me;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final end = me.periodEnd == null ? '' : formatDate(me.periodEnd!);
    final cancelled = me.cancelAtPeriodEnd || me.status == 'cancelled';
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text('Mettafy Pro', style: context.type.section),
                ),
              ),
              const ProBadge(),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            cancelled
                ? l.profProCancelledStatus(end)
                : me.planCode == 'yearly'
                ? l.profPaidUntilYearly(end)
                : l.profPaidUntilMonthly(end),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          if (!cancelled) ...[
            const SizedBox(height: 12),
            MfButton.ghost(label: l.profCancelPro, onPressed: onCancel),
          ],
        ],
      ),
    );
  }
}

class _Receipts extends ConsumerWidget {
  const _Receipts();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final orders = ref.watch(ordersProvider);
    return SettingsGroup(
      title: l.profBillingHistory,
      children: [
        ...orders.when(
          loading: () => [const MfSkeletonCard()],
          error: (_, _) => [
            MfErrorBanner(onRetry: () => ref.invalidate(ordersProvider)),
          ],
          data: (items) => items.isEmpty
              ? [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      l.profNoPayments,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ),
                ]
              : [
                  for (final o in items)
                    MfListRow(
                      title: o.description,
                      subtitle: [
                        if (o.createdAt != null) formatDate(o.createdAt!),
                        l.profReceipt(o.id),
                        if (o.provider == 'demo') l.profDemoNoMoney,
                      ].join(' · '),
                      icon: o.purpose == 'subscription'
                          ? Symbols.workspace_premium
                          : Symbols.stethoscope,
                      chevron: false,
                      trailing: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(inr(o.amountInr), style: context.type.body),
                          Text(
                            _statusLabel(o.status),
                            style: context.type.caption.copyWith(
                              color: o.status == 'failed' ? c.err : c.tx2,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
        ),
      ],
    );
  }

  static String _statusLabel(String s) => switch (s) {
    'paid' => l10n.profStatusPaid,
    'refunded' => l10n.profStatusRefunded,
    'failed' => l10n.profStatusFailed,
    'pending' => l10n.profStatusPending,
    _ => s,
  };
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.name,
    required this.price,
    required this.per,
    required this.features,
    required this.current,
    this.highlight = false,
    this.action,
    this.note,
    this.subPrice,
  });

  final String name;
  final String price;
  final String per;
  final List<String> features;
  final bool current;
  final bool highlight;
  final Widget? action;

  /// A line under the features (e.g. "prepaid").
  final String? note;

  /// A line under the price (yearly saving).
  final String? subPrice;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(20),
      selected: current,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(name, style: context.type.section),
                ),
              ),
              if (current)
                MfBadge(
                  context.l10n.profYourPlan,
                  tone: MfTone.primary,
                  icon: Symbols.check,
                )
              else if (highlight)
                MfBadge(context.l10n.profMoreSupport, tone: MfTone.cyan),
            ],
          ),
          const SizedBox(height: 8),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(text: price, style: context.type.h2),
                TextSpan(
                  text: '  $per',
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          if (subPrice != null && subPrice!.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(subPrice!, style: context.type.caption.copyWith(color: c.ok)),
          ],
          const SizedBox(height: 12),
          for (final f in features)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MfIcon(Symbols.check, size: 18, color: c.pri),
                  const SizedBox(width: 8),
                  Expanded(child: Text(f, style: context.type.bodySmall)),
                ],
              ),
            ),
          if (note != null && note!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(note!, style: context.type.caption.copyWith(color: c.tx2)),
          ],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}
