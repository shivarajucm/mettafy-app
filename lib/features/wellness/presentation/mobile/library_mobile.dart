import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_state.dart';
import '../shared/library_filters.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// MOB / Yoga and meditation library — search, category chips, a filter
/// sheet (length, format, chair-friendly, eyes-open) and results.
class LibraryMobile extends ConsumerStatefulWidget {
  const LibraryMobile({super.key});

  @override
  ConsumerState<LibraryMobile> createState() => _LibraryMobileState();
}

class _LibraryMobileState extends ConsumerState<LibraryMobile> {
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
    final q = ref.watch(libraryQueryProvider);
    final async = ref.watch(libraryResultsAsyncProvider);
    final results = ref.watch(libraryResultsProvider);
    final n = ref.read(libraryQueryProvider.notifier);
    if (q.text.isEmpty && _search.text.isNotEmpty) _search.clear();

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            MfTopBar(
              title: q.category?.longLabel ?? l.wellLibraryTitle,
              onBack: () =>
                  context.canPop() ? context.pop() : context.go(Routes.explore),
              actions: [
                MfIconButton(
                  icon: Symbols.bookmark,
                  label: l.wellSavedSessions,
                  onPressed: () => showSavedSheet(context),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                children: [
                  MfSearchField(
                    hint: l.wellSearchLibrary,
                    label: null,
                    controller: _search,
                    onChanged: n.setText,
                  ),
                  const SizedBox(height: 16),
                  const LibraryCategoryChips(),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Semantics(
                          liveRegion: true,
                          child: Text(
                            l.wellSessionCount(results.length),
                            style: context.type.bodySmall.copyWith(
                              color: c.tx2,
                            ),
                          ),
                        ),
                      ),
                      MfButton.secondary(
                        label: q.filterCount == 0
                            ? l.wellFilters
                            : l.wellFiltersCount(q.filterCount),
                        icon: Symbols.tune,
                        size: MfButtonSize.dense,
                        onPressed: () => showLibraryFilterSheet(context),
                      ),
                    ],
                  ),
                  if (q.filterCount > 0) ...[
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (q.duration != DurationFilter.any)
                          MfChip(
                            label: q.duration.label,
                            small: true,
                            selected: true,
                            onRemove: () => n.setDuration(DurationFilter.any),
                          ),
                        if (q.format != FormatFilter.any)
                          MfChip(
                            label: q.format.label,
                            small: true,
                            selected: true,
                            onRemove: () => n.setFormat(FormatFilter.any),
                          ),
                        if (q.chairOnly)
                          MfChip(
                            label: l.wellChairFriendly,
                            small: true,
                            selected: true,
                            onRemove: () => n.setChair(false),
                          ),
                        if (q.eyesOpenOnly)
                          MfChip(
                            label: l.wellEyesOpen,
                            small: true,
                            selected: true,
                            onRemove: () => n.setEyesOpen(false),
                          ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 16),
                  if (!async.hasValue && !async.hasError)
                    const WellnessLoadingList()
                  else if (!async.hasValue)
                    WellnessLoadError(
                      error: async.error,
                      title: l.wellLoadLibraryFailed,
                      onRetry: () =>
                          ref.invalidate(libraryResultsAsyncProvider),
                    )
                  else if (results.isEmpty)
                    const LibraryNoResults(),
                  for (var i = 0; i < results.length; i++) ...[
                    MfRise(index: i, child: ActivityRowCard(results[i])),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 12),
                  const WellnessFootnote(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
