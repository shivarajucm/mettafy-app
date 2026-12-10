import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/billing_widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Payments — Pro and consultation payment orders and
/// refunds, as stored: amounts, statuses and gateway ids. Members appear by
/// masked email and account id; card data never reaches Mettafy. Every
/// view is written to the audit log.
class AdminPaymentsWeb extends ConsumerWidget {
  const AdminPaymentsWeb({super.key});

  static const _statuses = ['paid', 'pending', 'failed', 'refunded', 'created'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(paymentsTabProvider);
    final orders = ref.watch(adminOrdersProvider);
    final status = ref.watch(paymentStatusProvider);
    final counts = orders.value?.counts ?? const <String, int>{};
    final mode = orders.value?.paymentMode;

    final search = AdminSubmitSearch(
      hint: 'Receipt, Razorpay id or email',
      onSubmitted: (q) {
        ref.read(paymentQueryProvider.notifier).set(q);
        ref.read(paymentSelectedProvider.notifier).set(null);
      },
    );

    return AdminPage(
      title: 'Payments',
      subtitle:
          'Mettafy Pro and consultation payments, and refunds. Amounts, '
          'statuses and gateway references only.',
      actions: [
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () {
            ref.invalidate(adminOrdersProvider);
            ref.invalidate(adminRefundsProvider);
          },
        ),
      ],
      children: [
        if (mode == 'demo')
          const MfBanner(
            icon: Symbols.science,
            tone: MfTone.info,
            title: 'Demo payments',
            body:
                'No Razorpay keys are set, so these are demo payments and no '
                'money moved.',
          ),
        MfUnderlineTabs(
          labels: const ['Payments', 'Refunds'],
          index: tab,
          onChanged: ref.read(paymentsTabProvider.notifier).set,
        ),
        if (tab == 0) ...[
          AdminFilterBar(
            trailing: [search],
            filters: [
              AdminFilter(
                'All',
                selected: status == null,
                onTap: () => ref.read(paymentStatusProvider.notifier).set(null),
              ),
              for (final s in _statuses)
                AdminFilter(
                  orderStatusLabel(s),
                  count: counts[s],
                  selected: status == s,
                  onTap: () => ref.read(paymentStatusProvider.notifier).set(s),
                ),
            ],
          ),
          AdminAsync<OrderList>(
            value: orders,
            onRetry: () => ref.invalidate(adminOrdersProvider),
            data: (list) => _OrdersTable(list: list.items),
          ),
        ] else ...[
          AdminFilterBar(trailing: [search]),
          AdminAsync<OrderList>(
            value: ref.watch(adminRefundsProvider),
            onRetry: () => ref.invalidate(adminRefundsProvider),
            data: (list) => AdminTable<AdminOrder>(
              semanticLabel: 'Refunds',
              rows: list.items,
              minWidth: 680,
              rowLabel: (o) =>
                  '${o.receipt}, ${inr(o.amountInr)}, ${o.description}, '
                  'refunded ${adminDate(o.refundedAt)}',
              emptyTitle: 'No refunds',
              emptyBody: 'Refunded payments appear here.',
              footer: 'Showing the ${list.items.length} most recent refunds',
              columns: [
                AdminColumn(
                  'Payment',
                  flex: 1.3,
                  cell: (_, o) =>
                      AdminCellStack(o.receipt, o.member ?? o.userId),
                ),
                AdminColumn(
                  'Description',
                  flex: 2,
                  cell: (_, o) => AdminCellText(o.description, muted: true),
                ),
                AdminColumn(
                  'Amount',
                  flex: .8,
                  cell: (_, o) =>
                      AdminCellText(inr(o.amountInr), tabular: true),
                ),
                AdminColumn(
                  'Refund id',
                  flex: 1.3,
                  cell: (_, o) => AdminCellText(o.refundId ?? '—', mono: true),
                ),
                AdminColumn(
                  'Refunded',
                  flex: .9,
                  cell: (_, o) =>
                      AdminCellText(adminDate(o.refundedAt), muted: true),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _OrdersTable extends ConsumerWidget {
  const _OrdersTable({required this.list});
  final List<AdminOrder> list;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(paymentSelectedProvider);
    return AdminSplit(
      panel: const PaymentPanel(),
      main: (context, split) => AdminTable<AdminOrder>(
        semanticLabel: 'Payments',
        rows: list,
        idOf: (o) => o.receipt,
        selectedId: selected ?? list.firstOrNull?.receipt,
        minWidth: 720,
        onTap: (o) {
          ref.read(paymentSelectedProvider.notifier).set(o.receipt);
          if (!split) {
            showAdminDetail(
              context,
              title: o.receipt,
              builder: (_) => const PaymentPanel(bare: true),
            );
          }
        },
        rowLabel: (o) =>
            '${o.receipt}, ${o.description}, ${inr(o.amountInr)}, '
            '${orderStatusLabel(o.status)}, ${adminDate(o.createdAt)}',
        emptyTitle: 'No payments',
        emptyBody:
            'Payments appear here once members pay for Pro or a session.',
        footer: 'Showing the ${list.length} most recent payments',
        columns: [
          AdminColumn(
            'Payment',
            flex: 1.4,
            cell: (_, o) => AdminCellStack(o.receipt, o.member ?? o.userId),
          ),
          AdminColumn(
            'Description',
            flex: 2,
            cell: (_, o) => AdminCellText(o.description, muted: true),
          ),
          AdminColumn(
            'Amount',
            flex: .9,
            cell: (_, o) => AdminCellText(inr(o.amountInr), tabular: true),
          ),
          AdminColumn(
            'Status',
            flex: 1,
            cell: (_, o) => AdminBadge(
              orderStatusLabel(o.status),
              tone: orderStatusTone(o.status),
            ),
          ),
          AdminColumn(
            'Date',
            flex: .9,
            cell: (_, o) => AdminCellText(adminDate(o.createdAt), muted: true),
          ),
        ],
      ),
    );
  }
}

class PaymentPanel extends ConsumerWidget {
  const PaymentPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final all = ref.watch(adminOrdersProvider).value?.items ?? const [];
    if (all.isEmpty) {
      return AdminPanel(
        bare: bare,
        label: 'Payment details',
        children: const [
          MfEmptyState(
            icon: Symbols.receipt_long,
            title: 'No payment selected',
            body: 'Choose a payment to see its details.',
            dashed: false,
          ),
        ],
      );
    }
    final id = ref.watch(paymentSelectedProvider);
    final o = all.firstWhere((x) => x.receipt == id, orElse: () => all.first);

    return AdminPanel(
      bare: bare,
      label: 'Payment details',
      children: [
        AdminPanelHeader(
          eyebrow: o.receipt,
          title: inr(o.amountInr),
          badge: MfBadge(
            orderStatusLabel(o.status),
            tone: orderStatusTone(o.status),
          ),
          subtitle: o.description,
        ),
        AdminFacts([
          ('Member', o.member ?? 'Account no longer exists'),
          ('Account id', o.userId),
          ('For', o.purpose == 'subscription' ? 'Mettafy Pro' : 'Consultation'),
          ('Gateway', o.provider == 'demo' ? 'Demo' : 'Razorpay'),
          ('Order id', o.orderId),
          if (o.paymentId != null) ('Payment id', o.paymentId!),
          if (o.refundId != null) ('Refund id', o.refundId!),
        ], labelWidth: 100),
        AdminTimeline(
          steps: [
            (adminDateTime(o.createdAt), 'Checkout started', '', true),
            if (o.paidAt != null) (adminDateTime(o.paidAt), 'Paid', '', true),
            if (o.status == 'failed')
              ('', 'Payment failed', 'Nothing was charged.', true),
            if (o.refundedAt != null)
              (adminDateTime(o.refundedAt), 'Refunded', '', true),
          ],
        ),
        const AdminFootnote(
          'Refunds are issued automatically when a session is cancelled in '
          'time. Card details are held by the payment provider, never by '
          'Mettafy.',
          icon: Symbols.lock,
        ),
      ],
    );
  }
}
