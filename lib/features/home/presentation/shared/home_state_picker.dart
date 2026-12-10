import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../../../../core/i18n/i18n.dart';

/// Design-review helper: preview each of the seven Home lead states
/// (MOB / Home / States). Opened by long-pressing the greeting on phones or
/// the tune button on web.
Future<void> showHomeStatePicker(BuildContext context, WidgetRef ref) {
  final current = ref.read(homeLeadProvider);
  return showMfSheet<void>(
    context,
    title: context.l10n.homePreviewState,
    scrollable: true,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final v in HomeLead.values) ...[
          MfOption(
            label: v.label,
            selected: v == current,
            mark: MfOptionMark.radio,
            onTap: () {
              ref.read(homeLeadProvider.notifier).set(v);
              Navigator.pop(ctx);
            },
          ),
          const SizedBox(height: 8),
        ],
      ],
    ),
  );
}
