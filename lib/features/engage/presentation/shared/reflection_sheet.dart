import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engage_api.dart';

/// After a check-in: what today says next to the person's usual, and one
/// practice that fits. Returns the practice route when they choose it.
Future<String?> showReflectionSheet(BuildContext context, Reflection r) =>
    showMfSheet<String>(
      context,
      title: r.title,
      builder: (ctx) => ReflectionBody(reflection: r),
    );

class ReflectionBody extends StatelessWidget {
  const ReflectionBody({super.key, required this.reflection});

  final Reflection reflection;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final r = reflection;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final line in r.lines)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(line, style: context.type.body),
          ),
        if (r.suggestionSlug case final slug?) ...[
          const SizedBox(height: 8),
          MfCard(
            variant: MfCardVariant.soft,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(r.suggestionReason, style: context.type.bodySmall),
                const SizedBox(height: 12),
                MfButton(
                  label: l.engageTry(r.suggestionTitle),
                  icon: Symbols.play_arrow,
                  expand: true,
                  onPressed: () =>
                      Navigator.of(context).pop(Routes.activity(slug)),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.engageNotNow,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}

/// Shows the reflection, then goes Home (or to the chosen practice).
/// Without a connection it simply goes Home: the check-in is already saved.
Future<void> reflectThenLeave(
  BuildContext context,
  Future<Reflection> load, {
  required VoidCallback fallback,
}) async {
  Reflection? r;
  try {
    r = await load;
  } catch (_) {
    r = null;
  }
  if (!context.mounted) return;
  if (r == null) {
    fallback();
    return;
  }
  final route = await showReflectionSheet(context, r);
  if (!context.mounted) return;
  context.go(Routes.home);
  if (route != null) context.push(route);
}
