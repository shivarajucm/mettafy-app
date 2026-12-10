import 'package:flutter/material.dart';

import '../../core/design_system/design_system.dart';
import 'mf_pressable.dart';

/// Immersive night ground (.imm.g-night): midnight with a violet glow from
/// the top right. Always dark, whatever the theme.
class MfNightGround extends StatelessWidget {
  const MfNightGround({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: MfColors.midnight,
      child: DecoratedBox(
        decoration: const BoxDecoration(gradient: MfGradients.night),
        child: DefaultTextStyle.merge(
          style: const TextStyle(color: Colors.white),
          child: IconTheme.merge(
            data: const IconThemeData(color: Colors.white),
            child: child,
          ),
        ),
      ),
    );
  }
}

enum MfRoundControlKind { glass, primary, end }

/// Circular call control for immersive screens (voice, capture):
/// 56 glass, 76 white primary, 56 coral end.
class MfRoundControl extends StatelessWidget {
  const MfRoundControl({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.kind = MfRoundControlKind.glass,
    this.fill = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final MfRoundControlKind kind;
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final size = kind == MfRoundControlKind.primary ? 76.0 : 56.0;
    final (Color bg, Color fg) = switch (kind) {
      MfRoundControlKind.glass => (
        Colors.white.withValues(alpha: .12),
        Colors.white,
      ),
      MfRoundControlKind.primary => (Colors.white, MfColors.plum),
      MfRoundControlKind.end => (c.coral, MfColors.midnight),
    };
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onTap,
        pressScale: .95,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(size / 2),
        builder: (context, s, child) => AnimatedContainer(
          duration: MfMotion.micro,
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: s.hovered && kind == MfRoundControlKind.glass
                ? Colors.white.withValues(alpha: .2)
                : bg,
          ),
          alignment: Alignment.center,
          child: child,
        ),
        child: AnimatedSwitcher(
          duration: context.motion(MfMotion.micro),
          child: MfIcon(
            icon,
            key: ValueKey(icon),
            size: kind == MfRoundControlKind.primary ? 32 : 24,
            color: fg,
            fill: fill,
          ),
        ),
      ),
    );
  }
}
