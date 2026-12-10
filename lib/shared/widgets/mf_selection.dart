import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_pressable.dart';
import 'mf_surfaces.dart';

/// Selected states always pair colour with a second cue: a tick, a filled
/// dot, a raised tab or an underline (page 03).

enum MfOptionMark { none, check, radio, chevron }

/// Selectable card (.opt) · min 56 · radius 16 · whole card is the target.
class MfOption extends StatelessWidget {
  const MfOption({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.icon,
    this.iconTone,
    this.description,
    this.mark = MfOptionMark.check,
    this.trailing,
    this.leading,
  });

  final String label;
  final String? description;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final MfTone? iconTone;
  final MfOptionMark mark;
  final Widget? trailing;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      selected: selected,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(16),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.component,
        curve: MfMotion.standard,
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: selected ? c.soft : c.sf,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? c.pri : (s.hovered ? c.bd2 : c.bd),
            width: 1.5,
          ),
        ),
        child: child,
      ),
      child: Row(
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 12)],
          if (icon != null) ...[
            MfIconTile(
              icon!,
              size: MfTileSize.small,
              tone: iconTone ?? (selected ? MfTone.primary : MfTone.neutral),
            ),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: context.type.body.copyWith(
                    fontWeight: FontWeight.w500,
                    height: 20 / 15,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    description!,
                    style: context.type.bodySmall.copyWith(color: c.tx2),
                  ),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
          if (mark != MfOptionMark.none) const SizedBox(width: 12),
          switch (mark) {
            MfOptionMark.check => MfCheckbox(value: selected),
            MfOptionMark.radio => MfRadio(selected: selected),
            MfOptionMark.chevron => MfIcon(
              Symbols.chevron_right,
              size: 20,
              color: c.tx3,
            ),
            MfOptionMark.none => const SizedBox.shrink(),
          },
        ],
      ),
    );
  }
}

/// Chip · 44 (32 small) · pill · selected = indigo border, soft fill, indigo label.
class MfChip extends StatelessWidget {
  const MfChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.icon,
    this.small = false,
    this.onRemove,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final bool small;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fg = selected ? c.pri : c.tx;
    return MfPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(MfRadius.pill),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.component,
        curve: MfMotion.standard,
        height: small ? 32 : 44,
        padding: EdgeInsets.symmetric(horizontal: small ? 12 : 16),
        decoration: BoxDecoration(
          color: selected ? c.soft : c.sf,
          borderRadius: BorderRadius.circular(MfRadius.pill),
          border: Border.all(
            color: selected ? c.pri : (s.hovered ? c.bd2 : c.bd),
            width: 1.5,
          ),
        ),
        child: child,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            MfIcon(icon!, size: small ? 16 : 18, color: fg, fill: selected),
            const SizedBox(width: 6),
          ] else if (selected && !small) ...[
            MfIcon(Symbols.check, size: 16, color: fg),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: context.type.body.copyWith(
              color: fg,
              fontWeight: FontWeight.w500,
              fontSize: small ? 13 : 14,
              height: 20 / 14,
            ),
          ),
          if (onRemove != null) ...[
            const SizedBox(width: 4),
            MfPressable(
              onTap: onRemove,
              pressScale: .9,
              semanticLabel: context.l10n.commonRemoveItem(label),
              borderRadius: BorderRadius.circular(999),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: MfIcon(Symbols.close, size: 16, color: fg),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// 22 × 22 checkbox, radius 7.
class MfCheckbox extends StatelessWidget {
  const MfCheckbox({super.key, required this.value, this.onChanged});
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      curve: MfMotion.standard,
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: value ? c.pri : c.sf,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: value ? c.pri : c.bd2, width: 1.5),
      ),
      child: AnimatedOpacity(
        opacity: value ? 1 : 0,
        duration: MfMotion.micro,
        child: MfIcon(Symbols.check, size: 16, color: c.onpri),
      ),
    );
    if (onChanged == null) return ExcludeSemantics(child: box);
    return Semantics(
      checked: value,
      child: MfPressable(
        onTap: () => onChanged!(!value),
        borderRadius: BorderRadius.circular(7),
        child: Padding(padding: const EdgeInsets.all(11), child: box),
      ),
    );
  }
}

/// 22 × 22 radio with a filled inner dot.
class MfRadio extends StatelessWidget {
  const MfRadio({super.key, required this.selected});
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: c.sf,
          shape: BoxShape.circle,
          border: Border.all(color: selected ? c.pri : c.bd2, width: 1.5),
        ),
        padding: const EdgeInsets.all(4),
        child: AnimatedScale(
          scale: selected ? 1 : 0,
          duration: MfMotion.micro,
          child: DecoratedBox(
            decoration: BoxDecoration(color: c.pri, shape: BoxShape.circle),
          ),
        ),
      ),
    );
  }
}

/// Toggle · 52 × 32 · knob slides 20 px in 200 ms.
class MfToggle extends StatelessWidget {
  const MfToggle({
    super.key,
    required this.value,
    this.onChanged,
    required this.label,
  });
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      toggled: value,
      label: label,
      child: MfPressable(
        onTap: onChanged == null ? null : () => onChanged!(!value),
        isButton: false,
        pressScale: 1,
        borderRadius: BorderRadius.circular(999),
        // 44 px tall hit area around the 32 px track.
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: AnimatedContainer(
            duration: MfMotion.component,
            curve: MfMotion.standard,
            width: 52,
            height: 32,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: value ? c.pri : c.bd2,
              borderRadius: BorderRadius.circular(999),
            ),
            child: AnimatedAlign(
              duration: MfMotion.component,
              curve: MfMotion.standard,
              alignment: value
                  ? AlignmentDirectional.centerEnd
                  : AlignmentDirectional.centerStart,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: value && context.isDark ? MfColors.ink : Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x38000000),
                      blurRadius: 3,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A setting row: icon, title, description and a toggle.
class MfToggleRow extends StatelessWidget {
  const MfToggleRow({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.description,
    this.icon,
  });

  final String title;
  final String? description;
  final bool value;
  final ValueChanged<bool> onChanged;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          if (icon != null) ...[
            MfIconTile(icon!, size: MfTileSize.small, tone: MfTone.neutral),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.type.cardTitle),
                if (description != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    description!,
                    style: context.type.bodySmall.copyWith(
                      color: context.mf.tx2,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          MfToggle(value: value, onChanged: onChanged, label: title),
        ],
      ),
    );
  }
}

/// Segmented tabs (.tabs) — the selected tab is raised on a surface.
class MfSegmented<T> extends StatelessWidget {
  const MfSegmented({
    super.key,
    required this.items,
    required this.value,
    required this.onChanged,
    required this.labelOf,
    this.expand = true,
  });

  final List<T> items;
  final T value;
  final ValueChanged<T> onChanged;
  final String Function(T) labelOf;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final tabs = [
      for (final it in items)
        _wrap(
          MfPressable(
            onTap: () => onChanged(it),
            selected: it == value,
            pressScale: 1,
            borderRadius: BorderRadius.circular(10),
            child: AnimatedContainer(
              duration: MfMotion.component,
              curve: MfMotion.standard,
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: it == value ? c.sf : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                boxShadow: it == value ? context.sh1 : null,
              ),
              child: Text(
                labelOf(it),
                maxLines: 1,
                style: context.type.body.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w500,
                  color: it == value ? c.tx : c.tx2,
                ),
              ),
            ),
          ),
        ),
    ];
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: c.sf2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (var i = 0; i < tabs.length; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            tabs[i],
          ],
        ],
      ),
    );
  }

  Widget _wrap(Widget w) => expand ? Expanded(child: w) : w;
}

/// Underline tabs (.utab) used on profile and record pages.
class MfUnderlineTabs extends StatelessWidget {
  const MfUnderlineTabs({
    super.key,
    required this.labels,
    required this.index,
    required this.onChanged,
  });

  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Padding(
                padding: EdgeInsetsDirectional.only(
                  end: i == labels.length - 1 ? 0 : 24,
                ),
                child: MfPressable(
                  onTap: () => onChanged(i),
                  selected: i == index,
                  pressScale: 1,
                  borderRadius: BorderRadius.circular(4),
                  child: AnimatedContainer(
                    duration: MfMotion.component,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 2,
                    ),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: i == index ? c.pri : Colors.transparent,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Text(
                      labels[i],
                      style: context.type.body.copyWith(
                        fontSize: 14,
                        height: 20 / 14,
                        fontWeight: FontWeight.w500,
                        color: i == index ? c.pri : c.tx2,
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

/// Mood button · 52 × 52 · radius 18 — check-in faces drawn with icons.
class MfMoodButton extends StatelessWidget {
  const MfMoodButton({
    super.key,
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.size = 52,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Tooltip(
      message: label,
      child: MfPressable(
        onTap: onTap,
        pressScale: .95,
        selected: selected,
        semanticLabel: label,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: selected ? c.soft : c.sf,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: selected ? c.pri : c.bd, width: 1.5),
          ),
          alignment: Alignment.center,
          child: MfIcon(
            icon,
            size: 28,
            color: selected ? c.pri : c.tx2,
            fill: selected,
          ),
        ),
      ),
    );
  }
}

/// Calendar day pill (.day) · 44 × 60 · radius 14.
class MfDayPill extends StatelessWidget {
  const MfDayPill({
    super.key,
    required this.weekday,
    required this.day,
    this.selected = false,
    this.enabled = true,
    this.onTap,
    this.dot = false,
  });

  final String weekday;
  final String day;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fg = !enabled ? c.tx3 : (selected ? c.onpri : c.tx);
    return MfPressable(
      onTap: enabled ? onTap : null,
      selected: selected,
      semanticLabel: '$weekday $day',
      borderRadius: BorderRadius.circular(14),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.component,
        width: 44,
        constraints: const BoxConstraints(minHeight: 60),
        decoration: BoxDecoration(
          color: selected
              ? c.pri
              : (s.hovered && enabled ? c.sf2 : c.sf2.withValues(alpha: 0)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: child,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weekday,
            style: context.type.nav.copyWith(
              color: selected ? c.onpri : (enabled ? c.tx2 : c.tx3),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            day,
            style: context.type.cardTitle.copyWith(
              color: fg,
              decoration: enabled ? null : TextDecoration.lineThrough,
            ),
          ),
          if (dot)
            Container(
              margin: const EdgeInsets.only(top: 3),
              width: 4,
              height: 4,
              decoration: BoxDecoration(
                color: selected ? c.onpri : c.pri,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
