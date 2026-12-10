import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/capture_repository.dart';
import 'shared/capture_widgets.dart';

/// Route `/capture/run` · MOB / Capture / Device check → Voice recording →
/// Video session → Processing. The recording phases are immersive on every
/// size; the camera preview is a drawn placeholder surface.
class CaptureRunScreen extends ConsumerWidget {
  const CaptureRunScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final phase = ref.watch(captureRunProvider.select((s) => s.phase));
    ref.listen(captureRunProvider.select((s) => s.phase), (prev, next) {
      if (next == CapturePhase.done) {
        ref.invalidate(captureReviewProvider);
        context.go(Routes.captureReview);
      }
    });
    return AnimatedSwitcher(
      duration: context.motion(MfMotion.screen),
      child: KeyedSubtree(
        key: ValueKey(
          phase == CapturePhase.done ? CapturePhase.processing : phase,
        ),
        child: switch (phase) {
          CapturePhase.check => const _DeviceCheck(),
          CapturePhase.record => const _Recording(),
          CapturePhase.processing || CapturePhase.done => const _Processing(),
        },
      ),
    );
  }
}

// ── Step 2 of 3 · Device check ─────────────────────────────────────────────

class _DeviceCheck extends ConsumerWidget {
  const _DeviceCheck();

  Future<void> _useVideo(BuildContext context, WidgetRef ref) async {
    final consent = ref.read(captureConsentProvider);
    if (!consent.video) {
      final l = context.l10n;
      final ok = await showMfConfirm(
        context,
        title: l.capVideoConfirmTitle,
        body: l.capVideoConfirmBody,
        confirm: l.capVideoConfirmTurnOn,
        cancel: l.capNotNow,
      );
      if (ok != true) return;
      ref.read(captureConsentProvider.notifier).setVideo(true);
    }
    ref.read(captureRunProvider.notifier).start(video: true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final s = ref.watch(captureRunProvider);
    final n = ref.read(captureRunProvider.notifier);

    final mic = MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.mic),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.capMicrophone, style: context.type.cardTitle),
                    Text(
                      l.capMicrophoneHint,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              QualityBadge(s.mic, good: l.capMicGood, check: l.capMicCheck),
            ],
          ),
          const SizedBox(height: 12),
          MfWaveform(bars: 15, height: 32, idle: s.mic == Quality.checking),
        ],
      ),
    );

    final camera = MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.videocam),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.capCamera, style: context.type.cardTitle),
                    Text(
                      l.capCameraHint,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              QualityBadge(
                s.camera,
                good: l.capCameraGood,
                check: l.capCameraCheck,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const CameraPreviewPlaceholder(),
        ],
      ),
    );

    final quality = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Semantics(
                header: true,
                child: Text(l.capQualityChecks, style: context.type.section),
              ),
            ),
            MfButton.ghost(
              label: l.capCheckAgain,
              icon: Symbols.refresh,
              size: MfButtonSize.dense,
              onPressed: n.recheck,
            ),
          ],
        ),
        const SizedBox(height: 8),
        const QualityChecklist(),
        const SizedBox(height: 12),
        Text(
          l.capQualityNote,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ],
    );

    final footer = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        MfButton(
          label: l.capStartWithVoice,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () => n.start(video: false),
        ),
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.capUseVideo,
          expand: true,
          onPressed: () => _useVideo(context, ref),
        ),
      ],
    );

    final topBar = MfTopBar(
      onBack: () => context.go(Routes.capture),
      titleWidget: CaptureStepTitle(step: 2, label: l.capStepDeviceCheck),
    );

    final heading = Semantics(
      header: true,
      child: Text(l.capDeviceCheckTitle, style: context.type.h2),
    );

    if (!context.isWide) {
      return MfPhonePage(
        topBar: topBar,
        footer: footer,
        children: [
          MfRise(child: heading),
          MfRise(index: 1, child: mic),
          MfRise(index: 2, child: camera),
          MfRise(index: 3, child: quality),
        ],
      );
    }

    final pad = MfBreakpoints.margin(context.mfSize);
    return Material(
      color: c.bg,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          max: 1000,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 480),
                child: topBar,
              ),
              const SizedBox(height: 8),
              MfRise(child: heading),
              const SizedBox(height: 24),
              MfRise(
                index: 1,
                child: LayoutBuilder(
                  builder: (context, box) {
                    if (box.maxWidth < 820) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          mic,
                          const SizedBox(height: 16),
                          camera,
                          const SizedBox(height: 24),
                          quality,
                        ],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            children: [mic, const SizedBox(height: 16), camera],
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(child: quality),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: footer,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Voice recording / Video session ────────────────────────────────────────

class _Recording extends ConsumerWidget {
  const _Recording();

  Future<void> _discard(BuildContext context, WidgetRef ref) async {
    final n = ref.read(captureRunProvider.notifier);
    final wasPaused = ref.read(captureRunProvider).paused;
    if (!wasPaused) n.togglePause();
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.capDiscardTitle,
      body: l.capDiscardBody,
      confirm: l.capDiscardConfirm,
      cancel: l.capKeepRecording,
      destructive: true,
    );
    if (ok == true) {
      n.discard();
      if (context.mounted) {
        context.go(Routes.capture);
        showMfToast(
          context,
          context.l10n.capRecordingDiscarded,
          icon: Symbols.delete,
        );
      }
    } else if (!wasPaused) {
      n.togglePause();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(captureRunProvider);
    final n = ref.read(captureRunProvider.notifier);
    final t = context.type;
    final l = context.l10n;
    final soft = Colors.white.withValues(alpha: .8);
    final total = captureQuestions.length;
    final q = captureQuestions[s.question];
    final last = s.question == total - 1;

    final header = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 20, 8),
      child: Row(
        children: [
          MfIconButton(
            icon: Symbols.close,
            label: l.capDiscardConfirm,
            variant: MfIconButtonVariant.glass,
            onPressed: () => _discard(context, ref),
          ),
          const Spacer(),
          RecordingBadge(seconds: s.seconds, paused: s.paused),
        ],
      ),
    );

    final hints = <Widget>[
      if (s.noise == Quality.check && !s.noiseDismissed)
        ImmersiveHint(
          icon: Symbols.noise_aware,
          text: l.capNoiseHint,
          onDismiss: n.dismissNoise,
        ),
      if (s.video && s.framing == Quality.check)
        ImmersiveHint(
          icon: Symbols.center_focus_strong,
          text: l.capFramingHint,
        ),
    ];

    final controls = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        s.video
            ? MfRoundControl(
                icon: Symbols.videocam_off,
                label: l.capCameraOff,
                onTap: n.cameraOff,
              )
            : MfRoundControl(
                icon: Symbols.restart_alt,
                label: l.capStartAgain,
                onTap: n.restart,
              ),
        const SizedBox(width: 24),
        MfRoundControl(
          icon: Symbols.stop,
          label: last ? l.capFinishRecording : l.capFinishQuestion,
          kind: MfRoundControlKind.primary,
          fill: true,
          onTap: n.next,
        ),
        const SizedBox(width: 24),
        MfRoundControl(
          icon: s.paused ? Symbols.play_arrow : Symbols.pause,
          label: s.paused ? l.capResumeRecording : l.capPauseRecording,
          onTap: n.togglePause,
        ),
      ],
    );

    final question = Semantics(
      liveRegion: true,
      container: true,
      child: Column(
        children: [
          Text(
            l.capQuestionOf(s.question + 1, total).toUpperCase(),
            style: t.eyebrow.copyWith(color: soft),
          ),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            child: Text(
              q,
              textAlign: TextAlign.center,
              style: t.h2.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    final progress = Column(
      children: [
        MfProgressBar(
          value: s.seconds / CaptureRunState.limit,
          color: Colors.white,
          track: Colors.white.withValues(alpha: .24),
          label: l.capRecordingTime,
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Text(
              formatClock(s.seconds),
              style: t.caption.copyWith(color: soft).tabular,
            ),
            const Spacer(),
            Text(
              formatClock(CaptureRunState.limit),
              style: t.caption.copyWith(color: soft).tabular,
            ),
          ],
        ),
      ],
    );

    final Widget body;
    if (s.video) {
      body = Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: CameraPreviewPlaceholder(
                    height: null,
                    onDark: true,
                    outline: true,
                    framingOff: s.framing == Quality.check,
                    caption: l.capCameraPreviewCaption,
                  ),
                ),
                PositionedDirectional(
                  start: 16,
                  end: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: MfColors.midnight.withValues(alpha: .72),
                      borderRadius: BorderRadius.circular(MfRadius.option),
                    ),
                    child: Column(
                      children: [
                        Text(
                          l.capQuestionOf(s.question + 1, total).toUpperCase(),
                          style: t.eyebrow.copyWith(color: soft),
                        ),
                        const SizedBox(height: 4),
                        Semantics(
                          header: true,
                          liveRegion: true,
                          child: Text(
                            q,
                            textAlign: TextAlign.center,
                            style: t.cardTitle.copyWith(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final h in hints) ...[const SizedBox(height: 12), h],
          const SizedBox(height: 16),
          progress,
          const SizedBox(height: 20),
          controls,
        ],
      );
    } else {
      body = LayoutBuilder(
        builder: (context, box) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: box.maxHeight),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 24),
                    child: Column(
                      children: [
                        question,
                        const SizedBox(height: 8),
                        Text(
                          l.capTalkHint,
                          textAlign: TextAlign.center,
                          style: t.body.copyWith(color: soft),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: MfWaveform(
                      bars: 19,
                      height: 120,
                      color: Colors.white,
                      idle: s.paused,
                    ),
                  ),
                  Column(
                    children: [
                      for (final h in hints) ...[h, const SizedBox(height: 12)],
                      progress,
                      const SizedBox(height: 24),
                      controls,
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    }

    return MfNightGround(
      child: SafeArea(
        child: Column(
          children: [
            header,
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      20,
                      0,
                      20,
                      context.isWide ? 32 : 44,
                    ),
                    child: body,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Processing ─────────────────────────────────────────────────────────────

class _Processing extends ConsumerWidget {
  const _Processing();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final s = ref.watch(captureRunProvider);
    final keep = ref.watch(captureConsentProvider.select((x) => x.keep));
    return Material(
      color: c.bg,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MfOrb(
                  size: 120,
                  state: MfOrbState.thinking,
                  label: l.capProcessing,
                ),
                const SizedBox(height: 24),
                Semantics(
                  liveRegion: true,
                  container: true,
                  child: Column(
                    children: [
                      Semantics(
                        header: true,
                        child: Text(
                          l.capListeningBack,
                          textAlign: TextAlign.center,
                          style: context.type.h2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 300),
                        child: Text(
                          keep ? l.capProcessingKeep : l.capProcessingDelete,
                          textAlign: TextAlign.center,
                          style: context.type.body.copyWith(color: c.tx2),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                if (s.error != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: MfErrorBanner(
                      title: l.capSaveFailed,
                      body: s.error!,
                      onRetry: ref.read(captureRunProvider.notifier).finish,
                    ),
                  )
                else
                  SizedBox(
                    width: 200,
                    child: MfProgressBar(
                      value: s.progress,
                      label: l.capProcessing,
                    ),
                  ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Text(
                    l.capSimulatedNote,
                    textAlign: TextAlign.center,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ),
                if (s.error != null) ...[
                  const SizedBox(height: 16),
                  MfButton.ghost(
                    label: l.capBackToAssessments,
                    onPressed: () => context.go(Routes.assess),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
