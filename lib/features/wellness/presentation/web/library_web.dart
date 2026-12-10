import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_state.dart';
import '../shared/library_filters.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// WEB / Yoga and meditation library — filters in a left panel, results in
/// an auto-fitting grid of covers.
class LibraryWeb extends ConsumerStatefulWidget {
  const LibraryWeb({super.key});

  @override
  ConsumerState<LibraryWeb> createState() => _LibraryWebState();
}

class _LibraryWebState extends ConsumerState<LibraryWeb> {
  late final _search = TextEditingController(
    text: ref.read(libraryQueryProvider).text,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final q = ref.watch(libraryQueryProvider);
    final async = ref.watch(libraryResultsAsyncProvider);
    final results = ref.watch(libraryResultsProvider);
    final n = ref.read(libraryQueryProvider.notifier);
    if (q.text.isEmpty && _search.text.isNotEmpty) _search.clear();

    final filters = MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(l.wellFilters, style: context.type.section),
                ),
              ),
              if (q.isFiltered)
                MfLink(
                  l.wellClear,
                  onTap: () {
                    _search.clear();
                    n.clearFilters();
                  },
                ),
            ],
          ),
          const SizedBox(height: 16),
          const LibraryFilterPanel(),
        ],
      ),
    );

    Widget grid(bool filterButton) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: MfSearchField(
                hint: l.wellSearchLibrary,
                controller: _search,
                onChanged: n.setText,
              ),
            ),
            if (filterButton) ...[
              const SizedBox(width: 12),
              MfButton.secondary(
                label: q.filterCount == 0
                    ? l.wellFilters
                    : l.wellFiltersCount(q.filterCount),
                icon: Symbols.tune,
                onPressed: () => showLibraryFilterSheet(context),
              ),
            ],
          ],
        ),
        const SizedBox(height: 16),
        const LibraryCategoryChips(wrap: true),
        const SizedBox(height: 16),
        Semantics(
          liveRegion: true,
          child: Text(
            l.wellSessionCount(results.length),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ),
        const SizedBox(height: 12),
        if (!async.hasValue && !async.hasError)
          const WellnessLoadingList(count: 4)
        else if (!async.hasValue)
          WellnessLoadError(
            error: async.error,
            title: l.wellLoadLibraryFailed,
            onRetry: () => ref.invalidate(libraryResultsAsyncProvider),
          )
        else if (results.isEmpty)
          const LibraryNoResults()
        else
          MfAutoGrid(
            minItemWidth: 232,
            gap: 20,
            maxColumns: 4,
            children: [for (final a in results) ActivityCoverCard(a)],
          ),
      ],
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                breadcrumbs: [l.wellMyWellness, l.wellLibrary],
                title: q.category?.longLabel ?? l.wellLibraryTitle,
                subtitle: l.wellLibrarySubtitle,
                actions: [
                  MfButton.secondary(
                    label: l.wellSaved,
                    icon: Symbols.bookmark,
                    onPressed: () => showSavedSheet(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 860) {
                    return grid(true);
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(width: 288, child: filters),
                      const SizedBox(width: 24),
                      Expanded(child: grid(false)),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            const WellnessFootnote(),
          ],
        ),
      ),
    );
  }
}
