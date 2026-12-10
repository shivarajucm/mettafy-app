import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import 'activity_sections.dart';
import 'wellness_states.dart';

/// White-on-gradient text helpers for immersive rooms (.imm).
abstract final class Imm {
  static const fg = Colors.white;
  static Color get fg2 => Colors.white.withValues(alpha: .8);
  static Color get line => Colors.white.withValues(alpha: .3);
  static Color get track => Colors.white.withValues(alpha: .24);
}

/// The 72 px round play / pause button (.btn.onimg, radius 50 %).
class PlayPauseButton extends StatelessWidget {
  const PlayPauseButton({
    super.key,
    required this.playing,
    required this.onTap,
  });
  final bool playing;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => MfPressable(
    onTap: onTap,
    semanticLabel: playing ? context.l10n.wellPause : context.l10n.wellPlay,
    borderRadius: BorderRadius.circular(36),
    pressScale: .95,
    child: Container(
      width: 72,
      height: 72,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: AnimatedSwitcher(
        duration: context.motion(MfMotion.micro),
        child: MfIcon(
          playing ? Symbols.pause : Symbols.play_arrow,
          key: ValueKey(playing),
          size: 32,
          fill: true,
          color: MfColors.plum,
        ),
      ),
    ),
  );
}

/// Glass pill button used for secondary player actions.
class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.selected,
    this.semanticLabel,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final bool? selected;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
    toggled: selected,
    child: MfButton(
      label: label,
      icon: icon,
      variant: MfButtonVariant.glass,
      semanticLabel: semanticLabel,
      onPressed: onPressed,
    ),
  );
}

/// Elapsed / total under a thin white bar (.imm .bar + .num captions).
class ImmersiveProgress extends StatelessWidget {
  const ImmersiveProgress({
    super.key,
    required this.position,
    required this.total,
    this.label,
  });
  final Duration position;
  final Duration total;
  final String? label;

  static String fmt(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final v = total.inMilliseconds == 0
        ? 0.0
        : position.inMilliseconds / total.inMilliseconds;
    final cap = context.type.caption.copyWith(color: Imm.fg2).tabular;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfProgressBar(
          value: v,
          color: Colors.white,
          track: Imm.track,
          label: label ?? context.l10n.wellTimeOf(fmt(position), fmt(total)),
        ),
        const SizedBox(height: 6),
        ExcludeSemantics(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(fmt(position), style: cap),
              Text(fmt(total), style: cap),
            ],
          ),
        ),
      ],
    );
  }
}

/// Immersive top bar: leading action, centred title, trailing action.
class ImmersiveTopBar extends StatelessWidget {
  const ImmersiveTopBar({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.leadingLabel,
    required this.onLeading,
    this.trailing,
  });

  final String title;
  final IconData leadingIcon;
  final String leadingLabel;
  final VoidCallback onLeading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    child: Row(
      children: [
        MfIconButton(
          icon: leadingIcon,
          label: leadingLabel,
          color: Colors.white,
          onPressed: onLeading,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.type.cardTitle.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(width: 4),
        trailing ?? const SizedBox(width: 44),
      ],
    ),
  );
}

/// Bottom sheet listing what to do if something feels wrong.
Future<void> showStopInfoSheet(
  BuildContext context, {
  required String body,
  VoidCallback? onStop,
}) {
  return showMfSheet<void>(
    context,
    title: context.l10n.wellStopWhenever,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(body, style: ctx.type.body),
        const SizedBox(height: 12),
        Text(
          ctx.l10n.wellUnsafeHelp,
          style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
        ),
        const SizedBox(height: 16),
        if (onStop != null) ...[
          MfButton(
            label: ctx.l10n.wellStopSession,
            expand: true,
            onPressed: () {
              Navigator.pop(ctx);
              onStop();
            },
          ),
          const SizedBox(height: 8),
        ],
        MfButton.secondary(
          label: ctx.l10n.wellGetHelpNow,
          icon: Symbols.support,
          expand: true,
          onPressed: () {
            Navigator.pop(ctx);
            context.push(Routes.crisis);
          },
        ),
      ],
    ),
  );
}

/// Loading or error room for a player whose practice hasn't loaded yet.
/// Same night ground as the players, so nothing flashes.
class ImmersiveGate extends ConsumerWidget {
  const ImmersiveGate({super.key, required this.id, required this.child});
  final String id;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(activityDetailProvider(id));
    if (d.hasValue) return child;
    return Scaffold(
      backgroundColor: MfColors.midnight,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ImmersiveTopBar(
              title: '',
              leadingIcon: Symbols.close,
              leadingLabel: context.l10n.wellClose,
              onLeading: () =>
                  context.canPop() ? context.pop() : context.go(Routes.explore),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: d.hasError
                      ? ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 420),
                          child:
                              d.error is ApiException &&
                                  (d.error! as ApiException).notFound
                              ? const ActivityNotFound()
                              : WellnessLoadError(
                                  error: d.error,
                                  title: context.l10n.wellOpenPracticeFailed,
                                  onRetry: () => ref.invalidate(
                                    activityDetailProvider(id),
                                  ),
                                ),
                        )
                      : Semantics(
                          label: context.l10n.wellLoadingPractice,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                          ),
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
