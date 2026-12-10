import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/billing_api.dart';
import 'pro_prompts.dart';

export 'billing_widgets.dart' show ProBadge;

/// What Mettafy Pro adds, said plainly.
///
/// Honest by design: a locked feature says what it is, what stays free and
/// what Pro costs. No countdowns, scarcity or guilt, and nothing here ever
/// stands between someone and crisis help, check-ins, breathing or
/// grounding (those are never locked).
enum ProFeature { assessments, programmes, library, consultations, insights }

extension ProFeatureText on ProFeature {
  IconData get icon => switch (this) {
    ProFeature.assessments => Symbols.psychology,
    ProFeature.programmes => Symbols.event_repeat,
    ProFeature.library => Symbols.self_improvement,
    ProFeature.consultations => Symbols.stethoscope,
    ProFeature.insights => Symbols.insights,
  };

  String title(BuildContext context, int pct) {
    final l = context.l10n;
    return switch (this) {
      ProFeature.assessments => l.billBenefitAssessTitle,
      ProFeature.programmes => l.billBenefitProgrammesTitle,
      ProFeature.library => l.billBenefitLibraryTitle,
      ProFeature.consultations => l.billBenefitConsultTitle(pct),
      ProFeature.insights => l.billBenefitInsightsTitle,
    };
  }

  String body(BuildContext context) {
    final l = context.l10n;
    return switch (this) {
      ProFeature.assessments => l.billBenefitAssessBody,
      ProFeature.programmes => l.billBenefitProgrammesBody,
      ProFeature.library => l.billBenefitLibraryBody,
      ProFeature.consultations => l.billBenefitConsultBody,
      ProFeature.insights => l.billBenefitInsightsBody,
    };
  }
}

/// Opens "What you get with Pro" for a locked [feature]. Pro members never
/// see it (callers only open it for locked items).
Future<void> showProSheet(BuildContext context, ProFeature feature) async {
  final go = await showMfSheet<bool>(
    context,
    builder: (_) => _ProSheet(feature: feature),
  );
  if (go == true && context.mounted) {
    await context.push(Routes.subscription);
  }
}

class _ProSheet extends ConsumerWidget {
  const _ProSheet({required this.feature});
  final ProFeature feature;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final pct = ref.watch(proDiscountPercentProvider).value ?? 15;
    final plans = ref.watch(plansProvider).value?.plans ?? const [];
    final monthly = plans.where((p) => !p.yearly).firstOrNull;
    final yearly = plans.where((p) => p.yearly).firstOrNull;
    final inr = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    final (title, body) = switch (feature) {
      ProFeature.assessments => (l.billSheetAssessTitle, l.billSheetAssessBody),
      ProFeature.programmes => (
        l.billSheetProgrammeTitle,
        l.billSheetProgrammeBody,
      ),
      ProFeature.library => (l.billSheetLibraryTitle, l.billSheetLibraryBody),
      _ => (feature.title(context, pct), feature.body(context)),
    };
    final others = ProFeature.values.where((f) => f != feature);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfIconTile(feature.icon, tone: MfTone.primary),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: t.h3)),
          ],
        ),
        const SizedBox(height: 8),
        Text(body, style: t.body.copyWith(color: c.tx2)),
        const SizedBox(height: 20),
        Text(l.billSheetAlsoInPro, style: t.eyebrow.copyWith(color: c.tx2)),
        const SizedBox(height: 8),
        for (final f in others)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfIcon(f.icon, size: 20, color: c.pri),
                const SizedBox(width: 10),
                Expanded(child: Text(f.title(context, pct), style: t.body.w6)),
              ],
            ),
          ),
        if (monthly != null && yearly?.monthlyEquivalentInr != null) ...[
          const SizedBox(height: 6),
          Text(
            l.billSheetFromPrice(
              inr.format(yearly!.monthlyEquivalentInr),
              inr.format(monthly.priceInr),
            ),
            style: t.bodySmall.copyWith(color: c.tx2),
          ),
        ],
        const SizedBox(height: 20),
        MfButton(
          label: l.billSeeProPlans,
          icon: Symbols.workspace_premium,
          onPressed: () => Navigator.pop(context, true),
        ),
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.billNotNow,
          onPressed: () => Navigator.pop(context, false),
        ),
        const SizedBox(height: 8),
        Text(
          l.billAlwaysFreeNote,
          textAlign: TextAlign.center,
          style: t.caption.copyWith(color: c.tx3),
        ),
      ],
    );
  }
}

/// Plan page: what each Pro benefit actually gives, one card each.
class ProBenefitsGrid extends ConsumerWidget {
  const ProBenefitsGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final pct = ref.watch(proDiscountPercentProvider).value ?? 15;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.billWhatProAdds, style: t.h3),
        const SizedBox(height: 4),
        Text(l.billWhatProAddsSub, style: t.bodySmall.copyWith(color: c.tx2)),
        const SizedBox(height: 12),
        MfCard(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Column(
            children: [
              for (final (i, f) in ProFeature.values.indexed) ...[
                if (i > 0) Divider(height: 1, color: c.bd),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MfIconTile(f.icon, tone: MfTone.primary),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(f.title(context, pct), style: t.cardTitle),
                            const SizedBox(height: 2),
                            Text(
                              f.body(context),
                              style: t.bodySmall.copyWith(color: c.tx2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
