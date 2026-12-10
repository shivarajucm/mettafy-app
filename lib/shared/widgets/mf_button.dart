import 'package:flutter/material.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_pressable.dart';

enum MfButtonVariant {
  /// Indigo fill — the one main action on a screen.
  primary,

  /// Surface with a strong border.
  secondary,

  /// Soft lavender fill, indigo label.
  soft,

  /// No fill, indigo label.
  ghost,

  /// White on imagery / gradients.
  onImage,

  /// Translucent white on immersive players.
  glass,

  /// Error tone for destructive confirmations.
  danger,
}

enum MfButtonSize { dense, regular, large }

/// Button · 48 (56 large, 36 dense desktop-only) · radius 14 · Inter 600 15.
/// Hover +10 % brightness, pressed 0.98, focus ring, loading spinner replaces
/// the label, disabled uses the secondary surface.
class MfButton extends StatelessWidget {
  const MfButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = MfButtonVariant.primary,
    this.size = MfButtonSize.regular,
    this.icon,
    this.trailingIcon,
    this.expand = false,
    this.minWidth = 0,
    this.loading = false,
    this.semanticLabel,
  });

  const MfButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.size = MfButtonSize.regular,
    this.icon,
    this.trailingIcon,
    this.expand = false,
    this.minWidth = 0,
    this.loading = false,
    this.semanticLabel,
  }) : variant = MfButtonVariant.secondary;

  const MfButton.soft({
    super.key,
    required this.label,
    this.onPressed,
    this.size = MfButtonSize.regular,
    this.icon,
    this.trailingIcon,
    this.expand = false,
    this.minWidth = 0,
    this.loading = false,
    this.semanticLabel,
  }) : variant = MfButtonVariant.soft;

  const MfButton.ghost({
    super.key,
    required this.label,
    this.onPressed,
    this.size = MfButtonSize.regular,
    this.icon,
    this.trailingIcon,
    this.expand = false,
    this.minWidth = 0,
    this.loading = false,
    this.semanticLabel,
  }) : variant = MfButtonVariant.ghost;

  final String label;
  final VoidCallback? onPressed;
  final MfButtonVariant variant;
  final MfButtonSize size;
  final IconData? icon;
  final IconData? trailingIcon;
  final bool expand;

  /// Wide layouts: a calmer, less stubby button that still sizes to longer
  /// labels. The label stays centred.
  final double minWidth;
  final bool loading;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final disabled = onPressed == null && !loading;

    final (Color bg, Color fg, Color border) = disabled
        ? (c.sf2, c.tx3, Colors.transparent)
        : switch (variant) {
            MfButtonVariant.primary => (c.pri, c.onpri, Colors.transparent),
            MfButtonVariant.secondary => (c.sf, c.tx, c.bd2),
            MfButtonVariant.soft => (c.soft, c.pri, Colors.transparent),
            MfButtonVariant.ghost => (
              Colors.transparent,
              c.pri,
              Colors.transparent,
            ),
            MfButtonVariant.onImage => (
              Colors.white,
              MfColors.plum,
              Colors.transparent,
            ),
            MfButtonVariant.glass => (
              Colors.white.withValues(alpha: .14),
              Colors.white,
              Colors.white.withValues(alpha: .24),
            ),
            MfButtonVariant.danger => (c.err, c.inv, Colors.transparent),
          };

    final (double h, double r, double fs, double padX) = switch (size) {
      MfButtonSize.dense => (36.0, 10.0, 13.0, 14.0),
      MfButtonSize.regular => (48.0, 14.0, 15.0, 20.0),
      MfButtonSize.large => (56.0, 16.0, 16.0, 20.0),
    };
    final px = variant == MfButtonVariant.ghost ? 12.0 : padX;
    final iconSize = size == MfButtonSize.dense ? 18.0 : 20.0;
    final style = context.type.button.copyWith(color: fg, fontSize: fs);

    final labelRow = Row(
      mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          MfIcon(icon!, size: iconSize, color: fg),
          const SizedBox(width: 8),
        ],
        Flexible(
          child: Text(
            label,
            style: style,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
        if (trailingIcon != null) ...[
          const SizedBox(width: 8),
          MfIcon(trailingIcon!, size: iconSize, color: fg),
        ],
      ],
    );

    return MfPressable(
      onTap: loading ? null : onPressed,
      semanticLabel: semanticLabel ?? label,
      borderRadius: BorderRadius.circular(r),
      builder: (context, s, child) {
        var fill = bg;
        if (s.hovered && !disabled && variant != MfButtonVariant.ghost) {
          fill = Color.lerp(bg, Colors.white, context.isDark ? .06 : .1)!;
        }
        if (s.hovered && variant == MfButtonVariant.ghost) fill = c.soft;
        if (s.pressed && !disabled) {
          fill = Color.lerp(fill, Colors.black, .06)!;
        }
        return AnimatedContainer(
          duration: MfMotion.component,
          curve: MfMotion.standard,
          constraints: BoxConstraints(minHeight: h, minWidth: minWidth),
          padding: EdgeInsets.symmetric(horizontal: px),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: BorderRadius.circular(r),
            border: Border.all(color: border),
          ),
          // Not for minWidth: an aligned container fills its parent. The
          // label is centred inside the minimum width already.
          alignment: expand ? Alignment.center : null,
          child: child,
        );
      },
      child: loading
          ? SizedBox(
              height: h,
              child: Center(
                widthFactor: expand ? null : 1,
                child: SizedBox.square(
                  dimension: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: fg,
                    semanticsLabel: context.l10n.commonLoading,
                  ),
                ),
              ),
            )
          : SizedBox(
              height: h - 2,
              width: expand ? double.infinity : null,
              child: Center(widthFactor: 1, child: labelRow),
            ),
    );
  }
}

enum MfIconButtonVariant { plain, surface, glass, soft }

/// 44 × 44 icon button, radius 14. Icon-only, so [label] is required.
class MfIconButton extends StatelessWidget {
  const MfIconButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.variant = MfIconButtonVariant.plain,
    this.size = 44,
    this.iconSize = 24,
    this.color,
    this.fill = false,
    this.badge = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final MfIconButtonVariant variant;
  final double size;
  final double iconSize;
  final Color? color;
  final bool fill;

  /// Small dot for unread notifications.
  final bool badge;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fg =
        color ??
        switch (variant) {
          MfIconButtonVariant.glass => Colors.white,
          MfIconButtonVariant.soft => c.pri,
          _ => c.tx,
        };
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onPressed,
        pressScale: .95,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(14),
        builder: (context, s, child) {
          final base = switch (variant) {
            MfIconButtonVariant.plain => Colors.transparent,
            MfIconButtonVariant.surface => c.sf,
            MfIconButtonVariant.glass => Colors.white.withValues(alpha: .14),
            MfIconButtonVariant.soft => c.soft,
          };
          final hover = switch (variant) {
            MfIconButtonVariant.glass => Colors.white.withValues(alpha: .22),
            MfIconButtonVariant.soft => c.slav,
            _ => c.sf2,
          };
          return AnimatedContainer(
            duration: MfMotion.micro,
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: s.hovered ? hover : base,
              borderRadius: BorderRadius.circular(size >= 44 ? 14 : 10),
              border: variant == MfIconButtonVariant.surface
                  ? Border.all(color: c.bd)
                  : null,
            ),
            child: child,
          );
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            MfIcon(icon, size: iconSize, color: fg, fill: fill),
            if (badge)
              PositionedDirectional(
                top: size * .24,
                end: size * .26,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: c.coral,
                    shape: BoxShape.circle,
                    border: Border.all(color: c.sf, width: 1.5),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Inline text link (.lnk) — indigo 600.
class MfLink extends StatelessWidget {
  const MfLink(this.text, {super.key, this.onTap, this.style, this.icon});

  final String text;
  final VoidCallback? onTap;
  final TextStyle? style;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final s = (style ?? context.type.bodySmall).copyWith(
      color: c.pri,
      fontWeight: FontWeight.w600,
    );
    return MfPressable(
      onTap: onTap,
      pressScale: 1,
      borderRadius: BorderRadius.circular(6),
      builder: (context, st, child) => AnimatedOpacity(
        opacity: st.hovered ? .8 : 1,
        duration: MfMotion.micro,
        child: child,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(text, style: s),
            if (icon != null) ...[
              const SizedBox(width: 4),
              MfIcon(icon!, size: 16, color: c.pri),
            ],
          ],
        ),
      ),
    );
  }
}
