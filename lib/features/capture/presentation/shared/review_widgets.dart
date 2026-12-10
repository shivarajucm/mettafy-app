import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/api/api_client.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/capture_repository.dart';

String captureDateOf(CaptureReview? r) =>
    localDate('EEEE, d MMMM y').format(r?.createdAt ?? DateTime.now());

/// Loading, error and "no check-in yet" states of the review.
class CaptureReviewGate extends ConsumerWidget {
  const CaptureReviewGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final r = ref.watch(captureReviewProvider);
    if (r.hasError && !r.isLoading) {
      final e = r.error;
      return MfErrorBanner(
        title: context.l10n.capLoadFailed,
        body: e is ApiException ? e.message : context.l10n.capCheckConnection,
        onRetry: () => ref.invalidate(captureReviewProvider),
      );
    }
    if (r.hasValue && r.value == null) {
      return MfEmptyState(
        icon: Symbols.mic,
        title: context.l10n.capEmptyTitle,
        body: context.l10n.capEmptyBody,
        action: context.l10n.capEmptyAction,
        onAction: () => context.go(Routes.capture),
      );
    }
    return const Column(
      children: [
        MfSkeletonCard(lines: 4),
        SizedBox(height: 16),
        MfSkeletonCard(lines: 2),
      ],
    );
  }
}

Widget _eyebrow(BuildContext context, String s) => Semantics(
  header: true,
  child: Text(
    s.toUpperCase(),
    style: context.type.eyebrow.copyWith(color: context.mf.tx2),
  ),
);

/// What we noticed · what that can mean · how sure this is. Cautious, no
/// score, no percentage, no emotion label (blueprint §7.2 step 8).
class ObservationCard extends ConsumerWidget {
  const ObservationCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final r = ref.watch(captureReviewProvider).value;
    final t = context.type;
    if (r == null) return const SizedBox.shrink();
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _eyebrow(context, l.capNoticedEyebrow),
          const SizedBox(height: 8),
          Text(r.noticed, style: t.body),
          if (r.features.isNotEmpty) ...[
            const SizedBox(height: 12),
            for (final f in r.features)
              Padding(
                padding: const EdgeInsetsDirectional.only(bottom: 8),
                child: Semantics(
                  label: l.capFeatureSemantics(f.label, f.value, f.explain),
                  excludeSemantics: true,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(f.label, style: t.bodySmall.w6),
                            Text(
                              f.explain,
                              style: t.caption.copyWith(color: c.tx2),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(f.value, style: t.bodySmall),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 12),
          const MfDivider(),
          const SizedBox(height: 12),
          _eyebrow(context, l.capMeaningEyebrow),
          const SizedBox(height: 8),
          Text(r.meaning, style: t.body.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          const MfDivider(),
          const SizedBox(height: 12),
          _eyebrow(context, l.capCertaintyEyebrow),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIcon(Symbols.help, size: 20, color: c.tx2),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  r.certainty,
                  style: t.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class LimitsCard extends StatelessWidget {
  const LimitsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    Widget row(IconData i, String s) => Padding(
      padding: const EdgeInsetsDirectional.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(i, size: 20, color: c.tx2),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              s,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ),
        ],
      ),
    );
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(l.capLimitsTitle, style: context.type.section),
          ),
          row(Symbols.science, l.capLimitExperimental),
          row(Symbols.noise_aware, l.capLimitAffectedBy),
          row(Symbols.percent, l.capLimitNoScore),
          const SizedBox(height: 12),
          Text(
            l.capNotADiagnosis,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

/// "Talk it through · With your AI companion" (the companion's orb).
class TalkItThroughCard extends StatelessWidget {
  const TalkItThroughCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      onTap: () => context.go(Routes.companion),
      semanticLabel: l.capTalkSemantics,
      child: Row(
        children: [
          MfOrb(size: 36, label: l.capAiCompanion),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.capTalkTitle, style: context.type.cardTitle),
                Text(
                  l.capTalkSubtitle,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
        ],
      ),
    );
  }
}

/// What happens to the recording and the summary from here.
class RetentionNote extends ConsumerWidget {
  const RetentionNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final r = ref.watch(captureReviewProvider).value;
    if (r == null) return const SizedBox.shrink();
    if (!r.recordingKept) {
      return Text(
        l.capRetentionNote(r.recordingNote),
        style: context.type.caption.copyWith(color: c.tx2),
      );
    }
    return MfBanner(
      icon: Symbols.auto_delete,
      tone: MfTone.neutral,
      title: l.capKeptTitle,
      body: r.expiresAt == null
          ? l.capKeptBodyAfter7Days
          : l.capKeptBodyOn(localDate('d MMMM').format(r.expiresAt!)),
      action: MfButton.ghost(
        label: l.capDeleteNow,
        size: MfButtonSize.dense,
        onPressed: () async {
          final ok = await showMfConfirm(
            context,
            title: l.capDeleteRecordingTitle,
            body: l.capDeleteRecordingBody,
            confirm: l.capDeleteRecordingConfirm,
            destructive: true,
          );
          if (ok != true) return;
          try {
            await ref.read(captureReviewProvider.notifier).deleteRecording();
          } on ApiException catch (e) {
            if (context.mounted) showMfToast(context, e.message);
            return;
          }
          if (context.mounted) showMfToast(context, l.capRecordingDeleted);
        },
      ),
    );
  }
}

/// Share + Delete row.
class ReviewActions extends ConsumerWidget {
  const ReviewActions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final r = ref.watch(captureReviewProvider).value;
    if (r == null) return const SizedBox.shrink();
    return Row(
      children: [
        Expanded(
          child: MfButton.secondary(
            label: r.shared ? l.capStopSharing : l.capShareWithPro,
            icon: r.shared ? Symbols.check : null,
            onPressed: () async {
              try {
                await ref.read(captureReviewProvider.notifier).toggleShare();
              } on ApiException catch (e) {
                if (context.mounted) showMfToast(context, e.message);
                return;
              }
              if (!context.mounted) return;
              showMfToast(
                context,
                r.shared ? l.capSharingStopped : l.capSummaryShared,
              );
            },
          ),
        ),
        const SizedBox(width: 8),
        MfPressable(
          onTap: () => showDeleteCheckIn(context, ref),
          semanticLabel: l.capDeleteCheckIn,
          child: SizedBox(
            height: 48,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MfIcon(Symbols.delete, size: 20, color: c.errt),
                  const SizedBox(width: 8),
                  Text(
                    l.capDelete,
                    style: context.type.button.copyWith(color: c.errt),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// MOB / Capture / Delete Recording — bottom sheet (centred panel on wide).
Future<void> showDeleteCheckIn(BuildContext context, WidgetRef ref) {
  return showMfSheet<void>(
    context,
    builder: (ctx) => Semantics(
      scopesRoute: true,
      namesRoute: true,
      label: ctx.l10n.capDeleteCheckIn,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: Text(ctx.l10n.capDeleteCheckInTitle, style: ctx.type.h3),
          ),
          const SizedBox(height: 4),
          Text(
            ctx.l10n.capDeleteCheckInBody,
            style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: ctx.l10n.capDeletePermanently,
            variant: MfButtonVariant.danger,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await ref.read(captureReviewProvider.notifier).deleteSummary();
              } on ApiException catch (e) {
                if (context.mounted) showMfToast(context, e.message);
              }
            },
          ),
          const SizedBox(height: 8),
          MfButton.secondary(
            label: ctx.l10n.capKeepIt,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => Navigator.pop(ctx),
          ),
        ],
      ),
    ),
  );
}

/// After deletion: confirmation, nothing left behind.
class CheckInDeleted extends StatelessWidget {
  const CheckInDeleted({super.key});

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: MfEmptyState(
      icon: Symbols.delete,
      tone: MfTone.neutral,
      title: context.l10n.capDeletedTitle,
      body: context.l10n.capDeletedBody,
      action: context.l10n.capBackToAssessments,
      onAction: () => context.go(Routes.assess),
    ),
  );
}
