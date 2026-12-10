import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';

/// Search bound to the discovery filters ("Name, language or concern").
class CareSearchField extends ConsumerStatefulWidget {
  const CareSearchField({super.key});

  @override
  ConsumerState<CareSearchField> createState() => _CareSearchFieldState();
}

class _CareSearchFieldState extends ConsumerState<CareSearchField> {
  late final _ctl = TextEditingController(
    text: ref.read(careFiltersProvider).query,
  );

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Keep the field in step when filters are cleared elsewhere.
    ref.listen(careFiltersProvider.select((f) => f.query), (_, q) {
      if (q != _ctl.text) _ctl.text = q;
    });
    return MfSearchField(
      controller: _ctl,
      hint: context.l10n.careSearchHint,
      label: context.l10n.careSearchLabel,
      onChanged: ref.read(careFiltersProvider.notifier).setQuery,
    );
  }
}

/// Horizontal type chips (All, Psychiatrist, …). Bleeds to the screen edge.
class CareKindChips extends ConsumerWidget {
  const CareKindChips({super.key, this.padding = 20});
  final double padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kind = ref.watch(careFiltersProvider.select((f) => f.kind));
    final n = ref.read(careFiltersProvider.notifier);
    return Semantics(
      label: context.l10n.careTypeOfProfessional,
      container: true,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: padding),
        child: Row(
          children: [
            MfChip(
              label: context.l10n.careKindAll,
              selected: kind == null,
              onTap: () => n.setKind(null),
            ),
            for (final k in ProfessionalKind.values) ...[
              const SizedBox(width: 8),
              MfChip(
                label: k.label,
                selected: kind == k,
                onTap: () => n.setKind(kind == k ? null : k),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Active sheet filters as removable chips.
class ActiveFilterChips extends ConsumerWidget {
  const ActiveFilterChips({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(careFiltersProvider);
    final n = ref.read(careFiltersProvider.notifier);
    final labels = [
      for (final l in f.describe)
        if (f.kind == null || l != f.kind!.label) l,
    ];
    if (labels.isEmpty) return const SizedBox.shrink();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final l in labels)
          MfChip(
            label: l,
            selected: true,
            onRemove: () => n.removeOne(l),
            onTap: () => n.removeOne(l),
          ),
        MfPressable(
          onTap: n.clearSheet,
          semanticLabel: context.l10n.careClearFilters,
          borderRadius: BorderRadius.circular(MfRadius.pill),
          child: Container(
            height: 44,
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 12),
            alignment: Alignment.center,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                MfIcon(Symbols.filter_alt_off, size: 16, color: context.mf.pri),
                const SizedBox(width: 4),
                Text(
                  context.l10n.careClear,
                  style: context.type.bodySmall.copyWith(color: context.mf.pri),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
