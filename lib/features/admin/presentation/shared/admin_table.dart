import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';

/// One column of an [AdminTable].
class AdminColumn<T> {
  const AdminColumn(this.label, {required this.cell, this.flex = 1});

  final String label;

  /// Relative width, as in the canvas `grid-template-columns` (2.2fr …).
  final double flex;
  final Widget Function(BuildContext context, T row) cell;
}

/// Dense admin table (`.tr` rows on the canvas).
///
/// * wide: grid rows with a tinted header, 56 px rows, hover and selected
///   tints; scrolls sideways under [minWidth] instead of squashing;
/// * narrow (under [stackBelow]): every row becomes a stacked card with the
///   first column as its title and the rest as label/value pairs.
///
/// Rows are buttons (Enter / Space, focus ring) announced by [rowLabel].
class AdminTable<T> extends StatelessWidget {
  const AdminTable({
    super.key,
    required this.columns,
    required this.rows,
    required this.rowLabel,
    this.idOf,
    this.selectedId,
    this.onTap,
    this.minWidth = 640,
    this.stackBelow = 560,
    this.footer,
    this.emptyTitle = 'Nothing matches these filters',
    this.emptyBody = 'Try another filter or clear the search.',
    this.semanticLabel,
    this.flat = false,
  });

  final List<AdminColumn<T>> columns;
  final List<T> rows;
  final String Function(T row) rowLabel;
  final Object Function(T row)? idOf;
  final Object? selectedId;
  final ValueChanged<T>? onTap;
  final double minWidth;
  final double stackBelow;

  /// Text under the table ("Showing 6 of 6 …"), with pager buttons.
  final String? footer;
  final String emptyTitle;
  final String emptyBody;
  final String? semanticLabel;

  /// Draw without the surrounding card (used inside another card).
  final bool flat;

  bool _selected(T row) =>
      idOf != null && selectedId != null && idOf!(row) == selectedId;

  @override
  Widget build(BuildContext context) {
    final body = LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        Widget content;
        if (rows.isEmpty) {
          content = Padding(
            padding: const EdgeInsets.all(24),
            child: MfEmptyState(
              icon: Symbols.filter_alt_off,
              title: emptyTitle,
              body: emptyBody,
              dashed: false,
              tone: MfTone.neutral,
            ),
          );
        } else if (w < stackBelow) {
          content = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final r in rows) _StackedRow<T>(table: this, row: r),
            ],
          );
        } else {
          final table = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HeaderRow<T>(columns: columns),
              for (final r in rows) _GridRow<T>(table: this, row: r),
            ],
          );
          content = w >= minWidth
              ? table
              : SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(width: minWidth, child: table),
                );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            content,
            if (footer != null) _Footer(text: footer!),
          ],
        );
      },
    );

    final labelled = Semantics(
      container: true,
      label: semanticLabel,
      explicitChildNodes: true,
      child: FocusTraversalGroup(child: body),
    );
    if (flat) return labelled;
    return MfCard(padding: EdgeInsets.zero, clip: true, child: labelled);
  }
}

int _flex(double f) => (f * 10).round().clamp(1, 1000);

class _HeaderRow<T> extends StatelessWidget {
  const _HeaderRow({required this.columns});
  final List<AdminColumn<T>> columns;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final style = context.type.caption.w6.copyWith(color: c.tx2);
    return Container(
      color: c.sf2,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          for (var i = 0; i < columns.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(
              flex: _flex(columns[i].flex),
              child: Semantics(
                header: true,
                child: Text(
                  columns[i].label,
                  style: style,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _GridRow<T> extends StatelessWidget {
  const _GridRow({required this.table, required this.row});
  final AdminTable<T> table;
  final T row;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final selected = table._selected(row);
    final cells = Row(
      children: [
        for (var i = 0; i < table.columns.length; i++) ...[
          if (i > 0) const SizedBox(width: 12),
          Expanded(
            flex: _flex(table.columns[i].flex),
            child: DefaultTextStyle.merge(
              style: i == 0
                  ? const TextStyle(fontWeight: FontWeight.w600)
                  : null,
              child: table.columns[i].cell(context, row),
            ),
          ),
        ],
      ],
    );

    Widget frame(bool hover) => AnimatedContainer(
      duration: context.motion(MfMotion.micro),
      curve: MfMotion.standard,
      constraints: const BoxConstraints(minHeight: 56),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: selected ? c.soft : (hover ? c.sf2 : null),
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      alignment: Alignment.centerLeft,
      child: DefaultTextStyle(
        style: context.type.bodySmall.copyWith(color: c.tx),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        child: cells,
      ),
    );

    if (table.onTap == null) return frame(false);
    return MfPressable(
      onTap: () => table.onTap!(row),
      selected: selected,
      pressScale: 1,
      borderRadius: BorderRadius.zero,
      semanticLabel: table.rowLabel(row),
      builder: (context, s, _) => frame(s.hovered || s.focused),
      child: const SizedBox.shrink(),
    );
  }
}

class _StackedRow<T> extends StatelessWidget {
  const _StackedRow({required this.table, required this.row});
  final AdminTable<T> table;
  final T row;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final selected = table._selected(row);
    final cols = table.columns;

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DefaultTextStyle(
                style: t.cardTitle.copyWith(color: c.tx),
                child: cols.first.cell(context, row),
              ),
            ),
            if (table.onTap != null) ...[
              const SizedBox(width: 8),
              MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
            ],
          ],
        ),
        for (final col in cols.skip(1))
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 112,
                  child: Text(
                    col.label,
                    style: t.caption.copyWith(color: c.tx2, height: 19 / 12),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: DefaultTextStyle(
                    style: t.bodySmall.copyWith(color: c.tx),
                    child: col.cell(context, row),
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    Widget frame(bool hover) => AnimatedContainer(
      duration: context.motion(MfMotion.micro),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: selected ? c.soft : (hover ? c.sf2 : null),
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      child: body,
    );

    if (table.onTap == null) return frame(false);
    return MfPressable(
      onTap: () => table.onTap!(row),
      selected: selected,
      pressScale: .99,
      borderRadius: BorderRadius.zero,
      semanticLabel: table.rowLabel(row),
      builder: (context, s, _) => frame(s.hovered || s.focused),
      child: const SizedBox.shrink(),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ),
          const MfIconButton(
            icon: Symbols.chevron_left,
            label: 'Previous page',
            size: 36,
          ),
          const MfIconButton(
            icon: Symbols.chevron_right,
            label: 'Next page',
            size: 36,
          ),
        ],
      ),
    );
  }
}

/// Small helpers for common cells.
class AdminCellText extends StatelessWidget {
  const AdminCellText(
    this.text, {
    super.key,
    this.muted = false,
    this.mono = false,
    this.tabular = false,
  });
  final String text;
  final bool muted;
  final bool mono;
  final bool tabular;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    var style = DefaultTextStyle.of(context).style;
    if (mono) style = context.type.mono.copyWith(color: style.color);
    if (muted) style = style.copyWith(color: c.tx2);
    if (tabular) style = style.tabular;
    return Text(text, style: style);
  }
}

/// Two-line cell: strong line plus a muted second line.
class AdminCellStack extends StatelessWidget {
  const AdminCellStack(this.title, this.subtitle, {super.key});
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: base.copyWith(fontWeight: FontWeight.w600),
        ),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: context.type.caption.copyWith(color: context.mf.tx2),
        ),
      ],
    );
  }
}
