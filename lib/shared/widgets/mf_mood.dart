import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/i18n/i18n.dart';

import '../models/models.dart';
import 'mf_selection.dart';

extension MoodIcon on Mood {
  IconData get icon => switch (this) {
    Mood.rough => Symbols.sentiment_very_dissatisfied,
    Mood.low => Symbols.sentiment_dissatisfied,
    Mood.okay => Symbols.sentiment_neutral,
    Mood.good => Symbols.sentiment_satisfied,
    Mood.great => Symbols.sentiment_very_satisfied,
  };
}

/// Row of five mood buttons. Spread across the width on phones.
class MfMoodPicker extends StatelessWidget {
  const MfMoodPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 52,
  });

  final Mood? value;
  final ValueChanged<Mood> onChanged;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l10n.commonMoodPrompt,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final m in Mood.values)
            MfMoodButton(
              icon: m.icon,
              label: m.label,
              size: size,
              selected: m == value,
              onTap: () => onChanged(m),
            ),
        ],
      ),
    );
  }
}
