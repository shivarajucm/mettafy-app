import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design_system/design_system.dart';

/// Shared interaction base for every tappable Mettafy surface.
///
/// * press → scale [pressScale] over 140 ms (micro)
/// * hover → [onHoverChanged] (pointer devices only, never essential)
/// * keyboard focus → 2 px focus ring offset 2 px
/// * Enter / Space activate
class MfPressable extends StatefulWidget {
  const MfPressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressScale = .98,
    this.borderRadius = const BorderRadius.all(Radius.circular(14)),
    this.semanticLabel,
    this.isButton = true,
    this.selected,
    this.focusNode,
    this.autofocus = false,
    this.cursor,
    this.builder,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double pressScale;
  final BorderRadius borderRadius;
  final String? semanticLabel;
  final bool isButton;
  final bool? selected;
  final FocusNode? focusNode;
  final bool autofocus;
  final MouseCursor? cursor;

  /// Optional builder that receives hover / pressed / focused states, for
  /// widgets that restyle themselves (card lift, chip border…).
  final Widget Function(BuildContext context, MfPressState state, Widget child)?
  builder;

  @override
  State<MfPressable> createState() => _MfPressableState();
}

@immutable
class MfPressState {
  const MfPressState({
    this.hovered = false,
    this.pressed = false,
    this.focused = false,
    this.enabled = true,
  });
  final bool hovered, pressed, focused, enabled;
}

class _MfPressableState extends State<MfPressable> {
  bool _hover = false, _press = false, _focus = false;

  bool get _enabled => widget.onTap != null || widget.onLongPress != null;

  void _activate() {
    if (!_enabled) return;
    HapticFeedback.selectionClick();
    widget.onTap?.call();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final state = MfPressState(
      hovered: _hover,
      pressed: _press,
      focused: _focus,
      enabled: _enabled,
    );
    Widget content = widget.builder != null
        ? widget.builder!(context, state, widget.child)
        : widget.child;

    final scale = (_press && _enabled && !context.reduceMotion)
        ? widget.pressScale
        : 1.0;

    content = AnimatedScale(
      scale: scale,
      duration: MfMotion.micro,
      curve: MfMotion.standard,
      child: content,
    );

    content = DecoratedBox(
      position: DecorationPosition.foreground,
      decoration: BoxDecoration(
        borderRadius: widget.borderRadius,
        border: _focus
            ? Border.all(color: c.fc, width: 2, strokeAlign: 4)
            : null,
      ),
      child: content,
    );

    return Semantics(
      button: widget.isButton,
      enabled: _enabled,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: FocusableActionDetector(
        enabled: _enabled,
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        mouseCursor:
            widget.cursor ??
            (_enabled ? SystemMouseCursors.click : SystemMouseCursors.basic),
        onShowHoverHighlight: (v) => setState(() => _hover = v),
        onShowFocusHighlight: (v) => setState(() => _focus = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) => _activate(),
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: _enabled ? (_) => setState(() => _press = true) : null,
          onTapUp: _enabled ? (_) => setState(() => _press = false) : null,
          onTapCancel: _enabled ? () => setState(() => _press = false) : null,
          onTap: widget.onTap == null ? null : _activate,
          onLongPress: widget.onLongPress,
          child: content,
        ),
      ),
    );
  }
}

/// Material Symbols Rounded at the brand weight (300). [fill] switches the
/// glyph to its filled variant, used for active navigation and verified marks.
class MfIcon extends StatelessWidget {
  const MfIcon(
    this.icon, {
    super.key,
    this.size = 24,
    this.color,
    this.fill = false,
    this.label,
  });

  final IconData icon;
  final double size;
  final Color? color;
  final bool fill;

  /// When set, the icon is announced; otherwise it is decorative.
  final String? label;

  @override
  Widget build(BuildContext context) {
    final i = Icon(
      icon,
      size: size,
      color: color ?? IconTheme.of(context).color,
      fill: fill ? 1 : 0,
      weight: 300,
      opticalSize: 24,
      semanticLabel: label,
    );
    return label == null ? ExcludeSemantics(child: i) : i;
  }
}
