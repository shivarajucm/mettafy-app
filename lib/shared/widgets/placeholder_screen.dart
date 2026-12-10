import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/i18n/i18n.dart';

import 'mf_feedback.dart';

/// Temporary screen used while a feature is being built.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: MfEmptyState(
        icon: Symbols.construction,
        title: title,
        body: context.l10n.commonScreenBeingBuilt,
      ),
    ),
  );
}
