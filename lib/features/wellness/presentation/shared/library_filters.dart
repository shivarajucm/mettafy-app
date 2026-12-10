import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_state.dart';
import 'wellness_cards.dart';

/// Category chips: "All" plus each library category.
class LibraryCategoryChips extends ConsumerWidget {
  const LibraryCategoryChips({super.key, this.wrap = false});
  final bool wrap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final q = ref.watch(libraryQueryProvider);
    final n = ref.read(libraryQueryProvider.notifier);
    final chips = [
      MfChip(
        label: context.l10n.wellAll,
        selected: q.category == null,
        onTap: () => n.setCategory(null),
      ),
      for (final c in libraryCategories)
        MfChip(
          label: c.label,
          selected: q.category == c,
          onTap: () => n.setCategory(q.category == c ? null : c),
        ),
    ];
    if (wrap) return Wrap(spacing: 8, runSpacing: 8, children: chips);
    return ChipRow(children: chips);
  }
}

/// Duration, format, chair-friendly and eyes-open filters. Used inline on
/// web and inside the "Filters" sheet on phones.
class LibraryFilterPanel extends ConsumerWidget {
  const LibraryFilterPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final q = ref.watch(libraryQueryProvider);
    final n = ref.read(libraryQueryProvider.notifier);
    final l = context.l10n;

    Widget group(String title, List<Widget> chips) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(title, style: context.type.label.copyWith(color: c.tx2)),
        ),
        const SizedBox(height: 8),
        Wrap(spacing: 8, runSpacing: 8, children: chips),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        group(l.wellLength, [
          for (final d in DurationFilter.values)
            MfChip(
              label: d.label,
              small: true,
              selected: q.duration == d,
              onTap: () => n.setDuration(d),
            ),
        ]),
        const SizedBox(height: 20),
        group(l.wellFormat, [
          for (final f in FormatFilter.values)
            MfChip(
              label: f.label,
              small: true,
              selected: q.format == f,
              onTap: () => n.setFormat(f),
            ),
        ]),
        const SizedBox(height: 20),
        group(l.wellComfort, const []),
        MfToggleRow(
          title: l.wellChairFriendly,
          description: l.wellChairFriendlyDesc,
          icon: Symbols.chair,
          value: q.chairOnly,
          onChanged: n.setChair,
        ),
        MfToggleRow(
          title: l.wellEyesOpen,
          description: l.wellEyesOpenDesc,
          icon: Symbols.visibility,
          value: q.eyesOpenOnly,
          onChanged: n.setEyesOpen,
        ),
      ],
    );
  }
}

Future<void> showLibraryFilterSheet(BuildContext context) => showMfSheet<void>(
  context,
  title: context.l10n.wellFilters,
  scrollable: true,
  builder: (ctx) => Consumer(
    builder: (ctx, ref, _) {
      final count = ref.watch(libraryResultsProvider).length;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          const LibraryFilterPanel(),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: ctx.l10n.wellClear,
                  onPressed: () =>
                      ref.read(libraryQueryProvider.notifier).clearFilters(),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 2,
                child: MfButton(
                  label: ctx.l10n.wellShowSessions(count),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ),
            ],
          ),
        ],
      );
    },
  ),
);

/// "Nothing matches" with a way out.
class LibraryNoResults extends ConsumerWidget {
  const LibraryNoResults({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MfEmptyState(
    icon: Symbols.search_off,
    title: context.l10n.wellNoFilterMatches,
    body: context.l10n.wellNoFilterMatchesBody,
    action: context.l10n.wellClearFilters,
    onAction: () => ref.read(libraryQueryProvider.notifier).clearFilters(),
  );
}
