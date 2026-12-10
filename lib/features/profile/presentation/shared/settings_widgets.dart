import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/preferences_repository.dart';

/// A titled group of settings rows on one card, hairlines between rows.
class SettingsGroup extends StatelessWidget {
  const SettingsGroup({
    super.key,
    this.title,
    this.description,
    required this.children,
    this.trailing,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
  });

  final String? title;
  final String? description;
  final List<Widget> children;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (title != null) ...[
          MfSectionHeader(title!, trailing: trailing),
          if (description != null) ...[
            const SizedBox(height: 4),
            Text(
              description!,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ],
          const SizedBox(height: 12),
        ],
        MfCard(
          padding: padding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < children.length; i++) ...[
                if (i > 0) const MfDivider(),
                children[i],
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Vertical stack with the 16 px rhythm (24 between groups on wide screens).
class PanelColumn extends StatelessWidget {
  const PanelColumn({super.key, required this.children, this.gap = 24});
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < children.length; i++) ...[
        if (i > 0) SizedBox(height: gap),
        MfRise(index: i, child: children[i]),
      ],
    ],
  );
}

/// "8:00 am"
String formatTime(TimeOfDay t) => DateFormat(
  'h:mm a',
).format(DateTime(2000, 1, 1, t.hour, t.minute)).toLowerCase();

/// "12 Oct 2026, 9:14 am"
String formatStamp(DateTime d) =>
    '${localDate('d MMM y').format(d)}, ${formatTime(TimeOfDay.fromDateTime(d))}';

/// "12 Oct 2026"
String formatDate(DateTime d) => localDate('d MMM y').format(d);

/// A quiet line saying whether a preference change reached the account.
/// The change already applies on this device either way.
class PrefsSaveNote extends StatelessWidget {
  const PrefsSaveNote(this.state, {super.key});
  final PrefsSave state;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final (icon, text, color) = switch (state) {
      PrefsSave.idle => (null, l.profSaveIdle, c.tx2),
      PrefsSave.saving => (Symbols.sync, l.profSaveSaving, c.tx2),
      PrefsSave.saved => (Symbols.cloud_done, l.profSaveSaved, c.okt),
      PrefsSave.failed => (Symbols.cloud_off, l.profSaveFailed, c.tx2),
    };
    return Semantics(
      liveRegion: state != PrefsSave.idle,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            MfIcon(icon, size: 16, color: color),
            const SizedBox(width: 6),
          ],
          Expanded(
            child: Text(
              text,
              style: context.type.caption.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}
