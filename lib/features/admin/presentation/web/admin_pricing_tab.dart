import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/data/billing_api.dart';
import '../../../billing/presentation/billing_widgets.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';

/// Admin → Settings → Plans & pricing: Mettafy Pro prices, the platform fee
/// and the Pro discount on consultations (funded from the platform fee, so
/// professionals always earn their full share), plus aggregated figures.
class AdminPricingTab extends ConsumerWidget {
  const AdminPricingTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MfBanner(
          icon: Symbols.payments,
          tone: MfTone.neutral,
          title: 'Prices for Mettafy Pro and the split on consultations',
          body:
              'Crisis help, check-ins, existing appointments and data export '
              'or deletion are never paid for. Every change is recorded in '
              'the audit log.',
        ),
        const SizedBox(height: 24),
        AdminTwoUp(
          leftFlex: 3,
          rightFlex: 2,
          left: AdminAsync<BillingAdminSettings>(
            value: ref.watch(billingAdminSettingsProvider),
            skeletonRows: 4,
            onRetry: () => ref.invalidate(billingAdminSettingsProvider),
            data: (s) => _PricingForm(settings: s),
          ),
          right: AdminAsync<BillingSummary>(
            value: ref.watch(billingSummaryProvider),
            skeletonRows: 4,
            onRetry: () => ref.invalidate(billingSummaryProvider),
            data: (s) => _Summary(s: s),
          ),
        ),
      ],
    );
  }
}

class _PricingForm extends ConsumerStatefulWidget {
  const _PricingForm({required this.settings});
  final BillingAdminSettings settings;

  @override
  ConsumerState<_PricingForm> createState() => _PricingFormState();
}

class _PricingFormState extends ConsumerState<_PricingForm> {
  late final _monthly = TextEditingController(
    text: '${widget.settings.monthlyInr}',
  );
  late final _yearly = TextEditingController(
    text: '${widget.settings.yearlyInr}',
  );
  late final _platform = TextEditingController(
    text: _pct(widget.settings.platformFeeRate),
  );
  late final _discount = TextEditingController(
    text: _pct(widget.settings.proDiscountRate),
  );
  String? _error;
  bool _saving = false;

  static String _pct(double r) {
    final v = r * 100;
    return v == v.roundToDouble() ? '${v.round()}' : v.toStringAsFixed(1);
  }

  @override
  void dispose() {
    for (final c in [_monthly, _yearly, _platform, _discount]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Local check first; the server checks the same rules.
  String? _validate(int? m, int? y, double? p, double? d) {
    if (m == null || m < 1 || y == null || y < 1) {
      return 'Enter both prices in whole rupees.';
    }
    if (p == null || d == null || p < 0 || d < 0 || p > 50 || d > 50) {
      return 'Rates must be between 0% and 50%.';
    }
    if (d > p) {
      return 'The Pro discount can’t be more than the platform fee — '
          'professionals must always earn their full share.';
    }
    if (y > m * 12) {
      return 'The yearly price should not be more than 12 monthly payments.';
    }
    return null;
  }

  Future<void> _save() async {
    final m = int.tryParse(_monthly.text.trim());
    final y = int.tryParse(_yearly.text.trim());
    final p = double.tryParse(_platform.text.trim());
    final d = double.tryParse(_discount.text.trim());
    final err = _validate(m, y, p, d);
    setState(() => _error = err);
    if (err != null) return;
    setState(() => _saving = true);
    try {
      await ref
          .read(billingApiProvider)
          .saveAdminSettings(
            monthlyInr: m!,
            yearlyInr: y!,
            platformFeeRate: p! / 100,
            proDiscountRate: d! / 100,
          );
      ref.invalidate(billingAdminSettingsProvider);
      ref.invalidate(plansProvider);
      if (mounted) {
        showMfToast(context, 'Prices saved. Recorded in the audit log.');
      }
    } on ApiException catch (e) {
      // 422: the server's plain sentence (e.g. discount above the fee).
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final s = widget.settings;
    final ex = s.example;
    int n(String k) => (ex[k] as num?)?.toInt() ?? 0;
    Widget field(String label, TextEditingController ctl, String helper) =>
        _Field(label: label, controller: ctl, helper: helper);

    return AdminCard(
      title: 'Plans & pricing',
      subtitle: s.paymentMode == 'razorpay'
          ? 'Payments: Razorpay (test mode keys).'
          : s.paymentMode == 'demo'
          ? 'Payments: $demoPaymentLabel.'
          : 'Payments are switched off: check the Razorpay keys.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminTwoUp(
            breakpoint: 520,
            left: field('Pro monthly (₹)', _monthly, 'Charged once a month'),
            right: field('Pro yearly (₹)', _yearly, 'Charged once a year'),
          ),
          const SizedBox(height: 16),
          AdminTwoUp(
            breakpoint: 520,
            left: field(
              'Platform fee (%)',
              _platform,
              'Mettafy’s share of each consultation fee',
            ),
            right: field(
              'Pro discount (%)',
              _discount,
              'Off consultations for Pro. At most the platform fee.',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 16),
            Semantics(
              liveRegion: true,
              child: MfBanner(
                icon: Symbols.error,
                tone: MfTone.err,
                title: 'Not saved',
                body: _error,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: MfButton(
              label: 'Save prices',
              icon: Symbols.save,
              loading: _saving,
              onPressed: _saving ? null : _save,
            ),
          ),
          if (ex.isNotEmpty) ...[
            const SizedBox(height: 20),
            const MfDivider(),
            const SizedBox(height: 16),
            Text(
              'Example: a ${inr(n('list_fee'))} consultation, Pro member',
              style: t.cardTitle,
            ),
            const SizedBox(height: 8),
            AdminFacts([
              (
                'Member pays',
                '${inr(n('member_pays'))} (saves ${inr(n('discount'))})',
              ),
              (
                'Professional',
                '${inr(n('professional_payout'))} — unchanged by the discount',
              ),
              ('Platform fee', inr(n('platform_fee'))),
              ('Mettafy keeps', inr(n('mettafy_net'))),
            ], labelWidth: 130),
            const SizedBox(height: 6),
            Text(
              'Whole rupees, rounded in the member’s favour. Saved values apply to new bookings only.',
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
        ],
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.controller,
    required this.helper,
  });

  final String label;
  final TextEditingController controller;
  final String helper;

  @override
  Widget build(BuildContext context) => MfTextField(
    label: label,
    helper: helper,
    controller: controller,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    // Prices and percentages: digits and one decimal point.
    inputFormatters: [
      FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
    ],
  );
}

class _Summary extends StatelessWidget {
  const _Summary({required this.s});
  final BillingSummary s;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return AdminCard(
      title: 'Mettafy Pro at a glance',
      subtitle: s.notice,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AdminKpi(
            label: 'Active Pro members',
            value: s.activePro.display,
            icon: Symbols.workspace_premium,
            note: 'Monthly ${s.monthly.display} · yearly ${s.yearly.display}',
          ),
          const SizedBox(height: 12),
          AdminFacts([
            ('Ending, not renewing', s.ending.display),
            ('Ending in the next 7 days', s.ending7Days.display),
            ('Ended in the last 30 days', s.expired30Days.display),
            ('Pro payments', inr(s.subscriptionsInr)),
            ('Consultations collected', inr(s.consultationsInr)),
            ('Refunded', inr(s.refundedInr)),
          ], labelWidth: 170),
          const SizedBox(height: 8),
          Text(
            s.paymentMode == 'demo'
                ? 'Demo mode: these totals are demo payments, no money moved.'
                : 'Totals of payments confirmed by Razorpay.',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}
