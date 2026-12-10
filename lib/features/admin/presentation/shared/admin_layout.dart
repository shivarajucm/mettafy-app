import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';

/// Page frame for every admin screen: header, then content groups that rise
/// in with a 60 ms stagger (static under reduced motion).
class AdminPage extends StatelessWidget {
  const AdminPage({
    super.key,
    required this.title,
    this.subtitle,
    this.breadcrumbs,
    this.actions = const [],
    required this.children,
  });

  final String title;
  final String? subtitle;
  final List<String>? breadcrumbs;
  final List<Widget> actions;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    return FocusTraversalGroup(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          max: MfBreakpoints.contentMaxWide,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfRise(
                child: MfPageHeader(
                  title: title,
                  subtitle: subtitle,
                  breadcrumbs: breadcrumbs,
                  actions: actions,
                ),
              ),
              for (var i = 0; i < children.length; i++) ...[
                const SizedBox(height: 24),
                MfRise(index: i + 1, child: children[i]),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// List + detail: the detail panel sits on the right (320–360 px) when there
/// is room; otherwise it is hidden and rows open it in a sheet
/// ([showAdminDetail]). [main] receives whether the panel is visible.
class AdminSplit extends StatelessWidget {
  const AdminSplit({
    super.key,
    required this.main,
    required this.panel,
    this.breakpoint = 900,
  });

  final Widget Function(BuildContext context, bool split) main;
  final Widget panel;
  final double breakpoint;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final split = box.maxWidth >= breakpoint;
        if (!split) return main(context, false);
        final panelW = box.maxWidth >= 1080
            ? MfBreakpoints.rightPanelMax
            : MfBreakpoints.rightPanelMin;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: main(context, true)),
            const SizedBox(width: 24),
            SizedBox(width: panelW, child: panel),
          ],
        );
      },
    );
  }
}

/// Opens a detail panel as a sheet (phone) or centred modal (tablet).
Future<void> showAdminDetail(
  BuildContext context, {
  required String title,
  required WidgetBuilder builder,
}) {
  return showMfSheet<void>(
    context,
    title: title,
    scrollable: true,
    builder: builder,
  );
}

/// Side detail panel (`aside.card.p24` on the canvas). With [bare] it draws
/// without the card, for use inside a sheet.
class AdminPanel extends StatelessWidget {
  const AdminPanel({
    super.key,
    required this.label,
    required this.children,
    this.bare = false,
  });

  final String label;
  final List<Widget> children;
  final bool bare;

  @override
  Widget build(BuildContext context) {
    final col = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          children[i],
        ],
      ],
    );
    final labelled = Semantics(
      container: true,
      label: label,
      explicitChildNodes: true,
      child: FocusTraversalGroup(child: col),
    );
    if (bare) return labelled;
    return MfCard(padding: const EdgeInsets.all(24), child: labelled);
  }
}

/// Eyebrow + badge + title at the top of a detail panel.
class AdminPanelHeader extends StatelessWidget {
  const AdminPanelHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    this.badge,
    this.subtitle,
  });

  final String eyebrow;
  final String title;
  final Widget? badge;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                eyebrow.toUpperCase(),
                style: context.type.eyebrow.copyWith(color: c.tx2),
              ),
            ),
            if (badge != null) ...[const SizedBox(width: 8), badge!],
          ],
        ),
        const SizedBox(height: 6),
        Semantics(header: true, child: Text(title, style: context.type.h3)),
        if (subtitle != null) ...[
          const SizedBox(height: 2),
          Text(subtitle!, style: context.type.bodySmall.copyWith(color: c.tx2)),
        ],
      ],
    );
  }
}

/// Small heading inside a panel or card (`.ct`).
class AdminLabel extends StatelessWidget {
  const AdminLabel(this.text, {super.key, this.trailing});
  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final title = Semantics(
      header: true,
      child: Text(text, style: context.type.cardTitle),
    );
    if (trailing == null) return title;
    return Row(
      children: [
        Expanded(child: title),
        trailing!,
      ],
    );
  }
}

/// Soft secondary-surface box (`.p16` on `--sf2`, radius 14).
class AdminSoftBox extends StatelessWidget {
  const AdminSoftBox({super.key, required this.child, this.color});
  final Widget child;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: color ?? context.mf.sf2,
      borderRadius: BorderRadius.circular(MfRadius.control),
    ),
    child: child,
  );
}

/// Label / value pairs for metadata.
class AdminFacts extends StatelessWidget {
  const AdminFacts(this.facts, {super.key, this.labelWidth = 120});
  final List<(String, String)> facts;
  final double labelWidth;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < facts.length; i++)
          Padding(
            padding: EdgeInsets.only(top: i == 0 ? 0 : 8),
            child: MergeSemantics(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: labelWidth,
                    child: Text(
                      facts[i].$1,
                      style: t.caption.copyWith(color: c.tx2, height: 19 / 12),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(facts[i].$2, style: t.bodySmall)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Review checklist (`button.row` + `.cb` on the canvas). Each line is a
/// 40 px toggle announced as a checkbox.
class AdminChecklist extends StatelessWidget {
  const AdminChecklist({
    super.key,
    required this.items,
    required this.values,
    this.onToggle,
  });

  final List<String> items;
  final List<bool> values;
  final ValueChanged<int>? onToggle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Semantics(
              checked: i < values.length && values[i],
              child: MfPressable(
                onTap: onToggle == null ? null : () => onToggle!(i),
                pressScale: 1,
                borderRadius: BorderRadius.circular(MfRadius.dense),
                semanticLabel: items[i],
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 40),
                  child: Row(
                    children: [
                      MfCheckbox(value: i < values.length && values[i]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(items[i], style: context.type.bodySmall),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// A vertical list of timestamped steps (handoffs, payment events).
class AdminTimeline extends StatelessWidget {
  const AdminTimeline({super.key, required this.steps});

  /// (time, action, result, done)
  final List<(String, String, String, bool)> steps;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < steps.length; i++)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  width: 20,
                  child: Column(
                    children: [
                      const SizedBox(height: 4),
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: steps[i].$4 ? c.pri : c.sf,
                          border: Border.all(
                            color: steps[i].$4 ? c.pri : c.bd2,
                            width: 2,
                          ),
                        ),
                      ),
                      if (i < steps.length - 1)
                        Expanded(child: Container(width: 2, color: c.bd)),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MergeSemantics(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(steps[i].$2, style: t.bodySmall.w6),
                          Text(
                            '${steps[i].$1} · ${steps[i].$3}',
                            style: t.caption.copyWith(color: c.tx2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// A filter chip with an optional count.
class AdminFilter {
  const AdminFilter(
    this.label, {
    this.count,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final int? count;
  final bool selected;
  final VoidCallback onTap;
}

/// Filter chips on the left, search / selects on the right; wraps on
/// narrow widths.
class AdminFilterBar extends StatelessWidget {
  const AdminFilterBar({
    super.key,
    this.filters = const [],
    this.trailing = const [],
  });

  final List<AdminFilter> filters;
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) {
    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final f in filters)
          MfChip(
            label: f.count == null ? f.label : '${f.label}  ${f.count}',
            small: true,
            selected: f.selected,
            onTap: f.onTap,
          ),
      ],
    );
    final tools = Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: trailing,
    );
    return LayoutBuilder(
      builder: (context, box) {
        if (filters.isEmpty) {
          return Align(alignment: Alignment.centerRight, child: tools);
        }
        if (trailing.isEmpty) return chips;
        if (box.maxWidth >= 900) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(child: chips),
              const SizedBox(width: 16),
              tools,
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [chips, const SizedBox(height: 12), tools],
        );
      },
    );
  }
}

/// Dense select (`select.inp.sm`): a picker field that opens a menu.
class AdminSelect<T> extends StatelessWidget {
  const AdminSelect({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.labelOf,
    required this.onChanged,
    this.width = 180,
  });

  final String label;
  final T value;
  final List<T> options;
  final String Function(T) labelOf;
  final ValueChanged<T> onChanged;
  final double width;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MenuAnchor(
      style: MenuStyle(
        backgroundColor: WidgetStatePropertyAll(c.el),
        surfaceTintColor: const WidgetStatePropertyAll(Colors.transparent),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(MfRadius.control),
            side: BorderSide(color: c.bd),
          ),
        ),
      ),
      menuChildren: [
        for (final o in options)
          MenuItemButton(
            onPressed: () => onChanged(o),
            leadingIcon: SizedBox(
              width: 20,
              child: o == value
                  ? MfIcon(Symbols.check, size: 18, color: c.pri)
                  : null,
            ),
            child: Text(labelOf(o), style: context.type.bodySmall),
          ),
      ],
      builder: (context, controller, _) => ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width),
        child: Semantics(
          label: label,
          child: MfPickerField(
            label: null,
            value: labelOf(value),
            dense: true,
            onTap: () =>
                controller.isOpen ? controller.close() : controller.open(),
          ),
        ),
      ),
    );
  }
}

/// Dense search box for filter bars.
class AdminSearch extends StatelessWidget {
  const AdminSearch({
    super.key,
    required this.hint,
    required this.onChanged,
    this.width = 260,
  });
  final String hint;
  final ValueChanged<String> onChanged;
  final double width;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: width),
    child: MfSearchField(hint: hint, dense: true, onChanged: onChanged),
  );
}

/// Search box that runs on Enter (for searches the server audits, so a
/// request is not sent on every keystroke).
class AdminSubmitSearch extends StatelessWidget {
  const AdminSubmitSearch({
    super.key,
    required this.hint,
    required this.onSubmitted,
    this.label,
    this.width = 320,
    this.keyboardType,
  });
  final String hint;
  final String? label;
  final ValueChanged<String> onSubmitted;
  final double width;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: width),
    child: MfTextField(
      label: label,
      hint: hint,
      dense: true,
      prefixIcon: Symbols.search,
      keyboardType: keyboardType,
      textInputAction: TextInputAction.search,
      onSubmitted: (v) => onSubmitted(v.trim()),
    ),
  );
}

/// KPI tile for overview rows.
class AdminKpi extends StatelessWidget {
  const AdminKpi({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.tone = MfTone.primary,
    this.note,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final MfTone tone;
  final String? note;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return MfCard(
      onTap: onTap,
      semanticLabel: '$label: $value${note == null ? '' : '. $note'}',
      padding: const EdgeInsets.all(20),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                MfIconTile(icon, tone: tone, size: MfTileSize.small),
                const Spacer(),
                if (onTap != null)
                  MfIcon(Symbols.arrow_forward, size: 18, color: c.tx3),
              ],
            ),
            const SizedBox(height: 12),
            Text(value, style: t.h2.tabular),
            const SizedBox(height: 2),
            Text(label, style: t.bodySmall.copyWith(color: c.tx2)),
            if (note != null) ...[
              const SizedBox(height: 6),
              Text(note!, style: t.caption.copyWith(color: c.tx3)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Card with a section header (`section.card` with a title row).
class AdminCard extends StatelessWidget {
  const AdminCard({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.action,
    this.onAction,
    this.trailing,
    this.padding = const EdgeInsets.all(20),
  });

  final String title;
  final String? subtitle;
  final String? action;
  final VoidCallback? onAction;
  final Widget? trailing;
  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return MfCard(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfSectionHeader(
            title,
            action: action,
            onAction: onAction,
            trailing: trailing,
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(
              subtitle!,
              style: context.type.bodySmall.copyWith(color: context.mf.tx2),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// Two widgets side by side when wide, stacked when narrow.
class AdminTwoUp extends StatelessWidget {
  const AdminTwoUp({
    super.key,
    required this.left,
    required this.right,
    this.breakpoint = 860,
    this.leftFlex = 1,
    this.rightFlex = 1,
  });

  final Widget left;
  final Widget right;
  final double breakpoint;
  final int leftFlex;
  final int rightFlex;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < breakpoint) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [left, const SizedBox(height: 24), right],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: leftFlex, child: left),
            const SizedBox(width: 24),
            Expanded(flex: rightFlex, child: right),
          ],
        );
      },
    );
  }
}

/// Radio line (`.rd`) used for publishing and similar single choices.
class AdminRadioLine extends StatelessWidget {
  const AdminRadioLine({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    inMutuallyExclusiveGroup: true,
    checked: selected,
    child: MfPressable(
      onTap: onTap,
      pressScale: 1,
      selected: selected,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(MfRadius.dense),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 36),
        child: Row(
          children: [
            MfRadio(selected: selected),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: context.type.bodySmall)),
          ],
        ),
      ),
    ),
  );
}

/// Footnote in tertiary text.
class AdminFootnote extends StatelessWidget {
  const AdminFootnote(this.text, {super.key, this.icon});
  final String text;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final txt = Text(text, style: context.type.caption.copyWith(color: c.tx2));
    if (icon == null) return txt;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(icon!, size: 16, color: c.tx2),
        const SizedBox(width: 6),
        Expanded(child: txt),
      ],
    );
  }
}

/// Initials for an avatar, ignoring the "Dr." title.
String adminInitials(String name) {
  final p = name.replaceAll('Dr. ', '').trim().split(' ');
  return (p.first[0] + (p.length > 1 ? p.last[0] : '')).toUpperCase();
}
