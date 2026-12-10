import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../../core/api/api_client.dart';
import '../../../billing/presentation/billing_widgets.dart';
import '../../data/insights_repository.dart';

/// Full-page message for the empty, building-baseline and error states
/// (MOB / Insights / Empty · Insufficient Data · Error).
class InsightsMessage extends ConsumerWidget {
  const InsightsMessage({super.key, required this.state});
  final InsightsDataState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    if (state == InsightsDataState.upgrade) {
      return ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: UpgradeCard(
          onBack: () {
            ref.read(insightsRangeProvider.notifier).set(InsightsRange.month);
            ref.read(detailRangeProvider.notifier).set(InsightsRange.month);
          },
        ),
      );
    }
    final l = context.l10n;
    final (done, need) = ref.watch(insightsCheckinCountProvider);
    final left = (need - done).clamp(1, need);
    final (icon, tone, title, body, cta, note) = switch (state) {
      InsightsDataState.insufficient => (
        Symbols.hourglass_top,
        MfTone.primary,
        l.insInsufficientTitle,
        l.insInsufficientBody(l.insCheckinsSoFar(done), l.insMoreToGo(left)),
        l.insCheckInNow,
        l.insInsufficientNote,
      ),
      InsightsDataState.consent => (
        Symbols.insights,
        MfTone.primary,
        l.insConsentTitle,
        l.insConsentBody,
        l.insConsentCta,
        l.insConsentNote,
      ),
      InsightsDataState.error => (
        Symbols.cloud_off,
        MfTone.err,
        l.insErrorTitle,
        l.insErrorBody,
        l.insTryAgain,
        l.insErrorNote,
      ),
      _ => (
        Symbols.show_chart,
        MfTone.primary,
        l.insEmptyTitle,
        l.insEmptyBody,
        l.insEmptyCta,
        l.insEmptyNote,
      ),
    };
    final error = state == InsightsDataState.error;

    return Semantics(
      liveRegion: error,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MfIconTile(icon, tone: tone, size: MfTileSize.large),
          const SizedBox(height: 20),
          Semantics(
            header: true,
            child: Text(title, style: t.h2, textAlign: TextAlign.center),
          ),
          const SizedBox(height: 8),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 300),
            child: Text(
              body,
              style: t.body.copyWith(color: c.tx2),
              textAlign: TextAlign.center,
            ),
          ),
          if (state == InsightsDataState.insufficient) ...[
            const SizedBox(height: 20),
            _CheckinDots(done: done.clamp(0, need), of: need),
          ],
          const SizedBox(height: 20),
          MfButton(
            label: cta,
            size: MfButtonSize.large,
            icon: error ? Symbols.refresh : null,
            onPressed: switch (state) {
              InsightsDataState.error =>
                () => ref.read(insightsDataProvider.notifier).retry(),
              InsightsDataState.consent => () => _allow(context, ref),
              _ => () => context.go(Routes.checkIn),
            },
          ),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 280),
            child: Text(
              note,
              style: t.caption.copyWith(color: c.tx2),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _allow(BuildContext context, WidgetRef ref) async {
  try {
    await ref.read(insightsDataProvider.notifier).allowTrends();
  } on ApiException catch (e) {
    if (context.mounted) showMfToast(context, e.message, icon: Symbols.error);
  }
}

/// "2 of 3 check-ins done" — round check marks (.cb).
class _CheckinDots extends StatelessWidget {
  const _CheckinDots({required this.done, required this.of});
  final int done;
  final int of;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: context.l10n.insCheckinsDone(done, of),
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < of; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < done ? c.pri : c.sf,
                  border: Border.all(
                    color: i < done ? c.pri : c.bd2,
                    width: 1.5,
                  ),
                ),
                child: i < done
                    ? Icon(Symbols.check, size: 16, color: c.onpri, weight: 600)
                    : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Skeleton for MOB / Insights / Loading: tabs, then three chart cards.
class InsightsLoading extends StatelessWidget {
  const InsightsLoading({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context) {
    Widget card(double title, double chart, {double? line}) => MfCard(
      padding: EdgeInsets.all(wide ? 24 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FractionallySizedBox(
            widthFactor: title,
            child: const MfSkeleton(height: 16),
          ),
          const SizedBox(height: 12),
          MfSkeleton(height: chart),
          if (line != null) ...[
            const SizedBox(height: 12),
            FractionallySizedBox(
              widthFactor: line,
              child: const MfSkeleton(height: 12),
            ),
          ],
        ],
      ),
    );

    final cards = [
      card(.4, wide ? 140 : 110, line: .8),
      card(.3, 80),
      card(.36, 64),
    ];

    return Semantics(
      label: context.l10n.insLoading,
      liveRegion: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!wide) ...[
            const MfSkeleton(height: 48, radius: 14),
            const SizedBox(height: 16),
            for (final c in cards) ...[c, const SizedBox(height: 16)],
          ] else ...[
            MfAutoGrid(
              children: [
                for (var i = 0; i < 4; i++)
                  const MfSkeleton(height: 92, radius: 20),
              ],
            ),
            const SizedBox(height: 24),
            MfAutoGrid(minItemWidth: 340, children: cards),
          ],
        ],
      ),
    );
  }
}

/// Design-review helper: preview each data state from InsightsFlow.
/// Long-press the page title (phone) or use the tune button (web).
Future<void> showInsightsStatePicker(BuildContext context, WidgetRef ref) {
  final current = ref.read(insightsDataProvider);
  return showMfSheet<void>(
    context,
    title: context.l10n.insStatePickerTitle,
    scrollable: true,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final v in InsightsDataState.values) ...[
          MfOption(
            label: v.label,
            selected: v == current,
            mark: MfOptionMark.radio,
            onTap: () {
              ref.read(insightsDataProvider.notifier).set(v);
              Navigator.pop(ctx);
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    ),
  );
}
