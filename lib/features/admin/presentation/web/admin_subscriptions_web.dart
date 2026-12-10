import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/data/billing_api.dart';
import '../../../billing/presentation/billing_widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// Settings tab that holds Plans & pricing.
const _pricingTab = 4;

/// WEB / Admin / Subscriptions — Mettafy Pro: prices, how many members hold
/// each plan (aggregated, groups under 20 never shown) and what Pro
/// includes (blueprint §18.2). Crisis and safety support are part of every
/// plan, including Free.
class AdminSubscriptionsWeb extends ConsumerWidget {
  const AdminSubscriptionsWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(billingSummaryProvider);
    final plans = ref.watch(adminProPlansProvider);

    void editPrices() {
      ref.read(settingsTabProvider.notifier).set(_pricingTab);
      context.go(Routes.adminSettings);
    }

    return AdminPage(
      title: 'Subscriptions',
      subtitle:
          'Mettafy Pro: prices, how many members hold each plan and what '
          'it includes.',
      actions: [
        MfButton.secondary(
          label: 'Edit prices',
          icon: Symbols.edit,
          size: MfButtonSize.dense,
          onPressed: editPrices,
        ),
      ],
      children: [
        AdminAsync<BillingSummary>(
          value: summary,
          skeletonRows: 2,
          onRetry: () => ref.invalidate(billingSummaryProvider),
          data: (s) => MfAutoGrid(
            minItemWidth: 200,
            gap: 16,
            children: [
              AdminKpi(
                label: 'Active Pro members',
                value: s.activePro.display,
                icon: Symbols.card_membership,
                note:
                    'Monthly ${s.monthly.display} · yearly ${s.yearly.display}',
              ),
              AdminKpi(
                label: 'Pro payments received',
                value: inr(s.subscriptionsInr),
                icon: Symbols.trending_up,
                tone: MfTone.ok,
                note: s.paymentMode == 'demo'
                    ? 'Demo payments, no money moved'
                    : 'All time, confirmed by Razorpay',
              ),
              AdminKpi(
                label: 'Ending, not renewing',
                value: s.ending.display,
                icon: Symbols.event_busy,
                tone: MfTone.info,
                note: 'Ended in the last 30 days: ${s.expired30Days.display}',
              ),
            ],
          ),
        ),
        const MfBanner(
          icon: Symbols.health_and_safety,
          tone: MfTone.ok,
          title: 'Crisis and safety support are on every plan',
          body:
              'They are never behind a subscription, a trial or a payment '
              'failure.',
        ),
        AdminAsync<List<AdminProPlan>>(
          value: plans,
          skeletonRows: 2,
          onRetry: () => ref.invalidate(adminProPlansProvider),
          data: (list) => AdminSplit(
            panel: const PlanPanel(),
            main: (context, split) => AdminTable<AdminProPlan>(
              semanticLabel: 'Plans',
              rows: list,
              idOf: (p) => p.code,
              selectedId:
                  ref.watch(planSelectedProvider) ?? list.firstOrNull?.code,
              minWidth: 560,
              onTap: (p) {
                ref.read(planSelectedProvider.notifier).set(p.code);
                if (!split) {
                  showAdminDetail(
                    context,
                    title: p.name,
                    builder: (_) => const PlanPanel(bare: true),
                  );
                }
              },
              rowLabel: (p) =>
                  '${p.name}, ${_price(p)}, '
                  '${_members(summary.value, p.code)} members, '
                  '${p.active ? 'on sale' : 'off sale'}',
              emptyTitle: 'No plans set up',
              emptyBody: 'Set Pro prices in Settings → Plans & pricing.',
              columns: [
                AdminColumn(
                  'Plan',
                  flex: 1.8,
                  cell: (_, p) => AdminCellStack(p.name, _price(p)),
                ),
                AdminColumn(
                  'Members',
                  flex: 1,
                  cell: (_, p) => AdminCellText(
                    _members(summary.value, p.code),
                    tabular: true,
                  ),
                ),
                AdminColumn(
                  'Status',
                  flex: .9,
                  cell: (_, p) => AdminBadge(
                    p.active ? 'On sale' : 'Off sale',
                    tone: p.active ? MfTone.ok : MfTone.neutral,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

String _price(AdminProPlan p) =>
    '${inr(p.priceInr)} a ${p.period}'
    '${p.savingPercent > 0 ? ' · saves ${p.savingPercent}%' : ''}';

String _members(BillingSummary? s, String code) {
  if (s == null) return '—';
  return switch (code) {
    'monthly' => s.monthly.display,
    'yearly' => s.yearly.display,
    _ => '—',
  };
}

class PlanPanel extends ConsumerWidget {
  const PlanPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final plans = ref.watch(adminProPlansProvider).value ?? const [];
    final info = ref.watch(plansProvider).value;
    if (plans.isEmpty) {
      return AdminPanel(
        bare: bare,
        label: 'Plan details',
        children: const [
          MfEmptyState(
            icon: Symbols.card_membership,
            title: 'No plan selected',
            body: 'Choose a plan to see what it includes.',
            dashed: false,
          ),
        ],
      );
    }
    final id = ref.watch(planSelectedProvider);
    final p = plans.firstWhere((x) => x.code == id, orElse: () => plans.first);

    return AdminPanel(
      bare: bare,
      label: 'Plan details',
      children: [
        AdminPanelHeader(
          eyebrow: 'Plan',
          title: p.name,
          badge: MfBadge(
            p.active ? 'On sale' : 'Off sale',
            tone: p.active ? MfTone.ok : MfTone.neutral,
          ),
          subtitle: _price(p),
        ),
        AdminFacts([
          (
            'Members',
            _members(ref.watch(billingSummaryProvider).value, p.code),
          ),
          if (p.monthlyEquivalentInr != null)
            ('Per month', inr(p.monthlyEquivalentInr!)),
          ('Renewal', 'Prepaid, no automatic renewal'),
        ], labelWidth: 110),
        if (info != null && info.perks.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AdminLabel('Includes'),
              const SizedBox(height: 6),
              for (final e in info.perks)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      MfIcon(Symbols.check, size: 18, color: c.okt),
                      const SizedBox(width: 8),
                      Expanded(child: Text(e, style: t.bodySmall)),
                    ],
                  ),
                ),
            ],
          ),
        const AdminFootnote(
          'Price changes are made in Settings → Plans & pricing and written '
          'to the audit log. Safety features cannot be removed from any plan.',
          icon: Symbols.lock,
        ),
      ],
    );
  }
}
