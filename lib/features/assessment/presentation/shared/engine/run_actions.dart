import 'package:flutter/material.dart';

import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/responsive/breakpoints.dart';
import '../../../../../shared/widgets/widgets.dart';

/// One button in a [RunActions] bar.
class RunAction {
  const RunAction(
    this.label,
    this.onPressed, {
    this.icon,
    this.variant = MfButtonVariant.primary,
    this.loading = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final MfButtonVariant variant;
  final bool loading;
}

/// The action row of a guided-assessment step.
///
/// Phone: full-width buttons stacked, main action on top (thumb reach).
/// Tablet and desktop: buttons sized to their labels, aligned to the end of
/// the panel, main action last, the way forms and dialogs read elsewhere in
/// the web app. The first action is the main one.
class RunActions extends StatelessWidget {
  const RunActions(this.actions, {super.key, this.note});
  final List<RunAction> actions;

  /// Small print under the buttons (e.g. what skipping means).
  final String? note;

  MfButton _button(RunAction a, {required bool expand, double minWidth = 0}) =>
      MfButton(
        label: a.label,
        onPressed: a.onPressed,
        icon: a.icon,
        variant: a.variant,
        loading: a.loading,
        expand: expand,
        minWidth: minWidth,
      );

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final wide = context.isWide;
    final noteText = note == null
        ? null
        : Text(
            note!,
            style: context.type.caption.copyWith(color: c.tx2),
            textAlign: wide ? TextAlign.end : TextAlign.center,
          );
    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            _button(actions[i], expand: true),
          ],
          if (noteText != null) ...[const SizedBox(height: 8), noteText],
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 12,
          runSpacing: 8,
          children: [
            for (final a in actions.skip(1).toList().reversed)
              _button(a, expand: false, minWidth: 140),
            _button(actions.first, expand: false, minWidth: 200),
          ],
        ),
        if (noteText != null) ...[const SizedBox(height: 8), noteText],
      ],
    );
  }
}

/// The surface a step sits on: a card on tablet and desktop (like the other
/// web screens), bare on phones where the screen itself is the surface.
class RunPanel extends StatelessWidget {
  const RunPanel({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!context.isWide) return child;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: MfCard(padding: const EdgeInsets.all(32), child: child),
    );
  }
}
