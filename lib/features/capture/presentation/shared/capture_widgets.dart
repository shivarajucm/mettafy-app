import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart'
    show myProfessionalNameProvider;
import '../../data/capture_repository.dart';

// ── Explanation ────────────────────────────────────────────────────────────

class CaptureBadges extends StatelessWidget {
  const CaptureBadges({super.key});

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      MfBadge(context.l10n.capBadgeOptional),
      MfBadge(context.l10n.capBadgeExperimental, tone: MfTone.cyan),
    ],
  );
}

/// Icon tile + bold lead + body (.card.row.g12.p16).
class CaptureInfoCard extends StatelessWidget {
  const CaptureInfoCard({
    super.key,
    required this.icon,
    required this.lead,
    required this.body,
    this.tone = MfTone.primary,
  });

  final IconData icon;
  final String lead;
  final String body;
  final MfTone tone;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    return MfCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIconTile(icon, size: MfTileSize.small, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$lead ', style: t.bodySmall.w6),
                  TextSpan(text: body),
                ],
              ),
              style: t.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// What it looks at, what it never does, what happens to the recording.
class CaptureExplainCards extends StatelessWidget {
  const CaptureExplainCards({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CaptureInfoCard(
          icon: Symbols.graphic_eq,
          lead: l.capExplainLooksAtLead,
          body: l.capExplainLooksAtBody,
        ),
        const SizedBox(height: 16),
        CaptureInfoCard(
          icon: Symbols.block,
          tone: MfTone.neutral,
          lead: l.capExplainNeverLead,
          body: l.capExplainNeverBody,
        ),
        const SizedBox(height: 16),
        CaptureInfoCard(
          icon: Symbols.auto_delete,
          lead: l.capExplainRecordingLead,
          body: l.capExplainRecordingBody,
        ),
      ],
    );
  }
}

// ── Consent ────────────────────────────────────────────────────────────────

/// Four separate, revocable choices; only the first is needed.
class CaptureConsentCard extends ConsumerWidget {
  const CaptureConsentCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final s = ref.watch(captureConsentProvider);
    final n = ref.read(captureConsentProvider.notifier);
    final pro = ref.watch(myProfessionalNameProvider);
    final rows = [
      (l.capConsentVoice, l.capConsentVoiceHint, s.voice, n.setVoice),
      (l.capConsentVideo, l.capConsentVideoHint, s.video, n.setVideo),
      (
        l.capConsentKeep,
        s.keep ? l.capConsentKeepOn : l.capConsentKeepOff,
        s.keep,
        n.setKeep,
      ),
      (
        pro == null ? l.capConsentShareGeneric : l.capConsentShare(pro),
        s.share ? l.capConsentShareOn : l.capConsentShareOff,
        s.share,
        n.setShare,
      ),
    ];
    return MfCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Column(
        children: [
          for (var i = 0; i < rows.length; i++)
            Container(
              constraints: const BoxConstraints(minHeight: 72),
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                border: i == rows.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: c.bd)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(rows[i].$1, style: context.type.cardTitle),
                        const SizedBox(height: 2),
                        Text(
                          rows[i].$2,
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  MfToggle(
                    value: rows[i].$3,
                    onChanged: rows[i].$4,
                    label: rows[i].$1,
                  ),
                ],
              ),
            ),
          if (s.error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Semantics(
                liveRegion: true,
                child: Text(
                  l.capNotSaved(s.error!),
                  style: context.type.caption.copyWith(color: c.errt),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class CapturePrivacyNote extends StatelessWidget {
  const CapturePrivacyNote({super.key});

  @override
  Widget build(BuildContext context) => MfCard(
    variant: MfCardVariant.soft,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(Symbols.lock, size: 20, color: context.mf.pri),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            context.l10n.capPrivacyNote,
            style: context.type.bodySmall,
          ),
        ),
      ],
    ),
  );
}

/// "Step n of 3 · …" with a progress bar, used in the top bar.
class CaptureStepTitle extends StatelessWidget {
  const CaptureStepTitle({super.key, required this.step, required this.label});
  final int step;
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          context.l10n.capStepTitle(step, 3, label),
          style: context.type.caption.copyWith(color: context.mf.tx2),
        ),
        const SizedBox(height: 6),
        MfProgressBar(value: step / 3, label: context.l10n.capStepOf(step, 3)),
      ],
    ),
  );
}

// ── Device check ───────────────────────────────────────────────────────────

class QualityBadge extends StatelessWidget {
  const QualityBadge(
    this.q, {
    super.key,
    required this.good,
    required this.check,
  });
  final Quality q;
  final String good;
  final String check;

  @override
  Widget build(BuildContext context) => switch (q) {
    Quality.checking => MfBadge(context.l10n.capChecking),
    Quality.good => MfBadge(good, tone: MfTone.ok, icon: Symbols.check),
    Quality.check => MfBadge(check, tone: MfTone.warn, icon: Symbols.info),
  };
}

/// Dashed placeholder where the live camera preview is drawn.
class CameraPreviewPlaceholder extends StatelessWidget {
  const CameraPreviewPlaceholder({
    super.key,
    this.height = 180,
    this.onDark = false,
    this.outline = false,
    this.caption,
    this.framingOff = false,
  });

  final double? height;
  final bool onDark;

  /// Draw the face outline (video session).
  final bool outline;

  /// Defaults to "Camera preview".
  final String? caption;
  final bool framingOff;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final line = onDark ? Colors.white.withValues(alpha: .4) : c.bd2;
    final fg = onDark ? Colors.white.withValues(alpha: .8) : c.tx2;
    final caption = this.caption ?? context.l10n.capCameraPreview;
    return Semantics(
      label: caption,
      image: true,
      child: CustomPaint(
        painter: _Dashed(line, onDark ? 28 : 16),
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (outline)
                LayoutBuilder(
                  builder: (context, box) {
                    final h =
                        (box.maxHeight.isFinite ? box.maxHeight : 300) * .55;
                    return AnimatedContainer(
                      duration: context.motion(MfMotion.component),
                      width: (h * .77).clamp(80.0, 170.0),
                      height: h.clamp(100.0, 220.0),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.elliptical(170, 220),
                        ),
                        border: Border.all(
                          color: framingOff
                              ? c.warn
                              : Colors.white.withValues(alpha: .55),
                          width: 1.5,
                        ),
                      ),
                    );
                  },
                )
              else
                MfIcon(Symbols.person, color: fg),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  caption,
                  textAlign: TextAlign.center,
                  style: context.type.caption.copyWith(color: fg),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Dashed extends CustomPainter {
  _Dashed(this.color, this.radius);
  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)),
      );
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    for (final m in path.computeMetrics()) {
      var d = 0.0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, d + 6), p);
        d += 11;
      }
    }
  }

  @override
  bool shouldRepaint(_Dashed o) => o.color != color;
}

/// Light, noise and framing — each with a plain fix, none blocking.
class QualityChecklist extends ConsumerWidget {
  const QualityChecklist({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final s = ref.watch(captureRunProvider);
    Widget row(
      IconData icon,
      String title,
      Quality q,
      String good,
      String fix,
    ) {
      final (bg, fg) = c.tone(switch (q) {
        Quality.good => MfTone.ok,
        Quality.check => MfTone.warn,
        Quality.checking => MfTone.neutral,
      });
      final status = switch (q) {
        Quality.checking => l.capChecking,
        Quality.good => good,
        Quality.check => fix,
      };
      return Semantics(
        container: true,
        label: l.capQualitySemantics(title, status),
        excludeSemantics: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(MfRadius.dense),
                ),
                alignment: Alignment.center,
                child: MfIcon(
                  q == Quality.good
                      ? Symbols.check
                      : q == Quality.check
                      ? Symbols.info
                      : icon,
                  size: 18,
                  color: fg,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.type.cardTitle),
                    Text(
                      status,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return MfCard(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          row(
            Symbols.light_mode,
            l.capLight,
            s.light,
            l.capLightGood,
            l.capLightFix,
          ),
          const MfDivider(),
          row(
            Symbols.noise_aware,
            l.capNoise,
            s.noise,
            l.capNoiseGood,
            l.capNoiseFix,
          ),
          const MfDivider(),
          row(
            Symbols.center_focus_strong,
            l.capFraming,
            s.framing,
            l.capFramingGood,
            l.capFramingFix,
          ),
        ],
      ),
    );
  }
}

// ── Immersive recording pieces ─────────────────────────────────────────────

/// "Recording · 0:38" — always visible while recording.
class RecordingBadge extends StatelessWidget {
  const RecordingBadge({
    super.key,
    required this.seconds,
    required this.paused,
  });
  final int seconds;
  final bool paused;

  @override
  Widget build(BuildContext context) {
    final label = paused
        ? context.l10n.capPausedClock(formatClock(seconds))
        : context.l10n.capRecordingClock(formatClock(seconds));
    return Semantics(
      label: label,
      liveRegion: false,
      child: Container(
        height: 28,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .14),
          borderRadius: BorderRadius.circular(MfRadius.pill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: paused
                    ? Colors.white.withValues(alpha: .6)
                    : context.mf.coral,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            ExcludeSemantics(
              child: Text(
                label,
                style: context.type.caption
                    .copyWith(color: Colors.white, fontWeight: FontWeight.w600)
                    .tabular,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String formatClock(int s) =>
    '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';

/// Non-blocking quality hint on the immersive screens.
class ImmersiveHint extends StatelessWidget {
  const ImmersiveHint({
    super.key,
    required this.icon,
    required this.text,
    this.onDismiss,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onDismiss;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      container: true,
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 4, 6),
        decoration: BoxDecoration(
          color: MfColors.midnight.withValues(alpha: .72),
          borderRadius: BorderRadius.circular(MfRadius.option),
          border: Border.all(color: Colors.white.withValues(alpha: .18)),
        ),
        child: Row(
          children: [
            MfIcon(icon, size: 20, color: context.mf.warn),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: context.type.bodySmall.copyWith(color: Colors.white),
              ),
            ),
            if (onDismiss != null)
              MfIconButton(
                icon: Symbols.close,
                label: context.l10n.capDismiss,
                variant: MfIconButtonVariant.plain,
                color: Colors.white,
                iconSize: 20,
                onPressed: onDismiss,
              )
            else
              const SizedBox(width: 10, height: 44),
          ],
        ),
      ),
    );
  }
}
