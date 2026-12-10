import '../../../engage/presentation/shared/engage_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../../data/wellness_catalog.dart';
import '../../data/wellness_state.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// MOB / Wellness / Explore — search, four doors, tag chips, sessions.
class ExploreMobile extends ConsumerStatefulWidget {
  const ExploreMobile({super.key});

  @override
  ConsumerState<ExploreMobile> createState() => _ExploreMobileState();
}

class _ExploreMobileState extends ConsumerState<ExploreMobile> {
  final _search = TextEditingController();
  String _tag = 'Beginner';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final catalog = ref.watch(wellnessCatalogAsyncProvider);
    final all = catalog.value ?? const <Activity>[];
    final hidden = ref.watch(suppressedActivitiesProvider);
    final q = _search.text.trim();
    final searching = q.isNotEmpty;
    final search = searching ? ref.watch(activitySearchProvider(q)) : null;

    final results = searching
        ? search!.value ?? const <Activity>[]
        : all
              .where((a) => !hidden.contains(a.id) && activityHasTag(a, _tag))
              .toList();
    final source = searching ? search! : catalog;
    final loading = !source.hasValue && !source.hasError;
    final failed = !source.hasValue && source.hasError;

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(l.wellExploreTitle, style: context.type.h2),
                    ),
                  ),
                  MfIconButton(
                    icon: Symbols.bookmark,
                    label: l.wellSavedSessions,
                    onPressed: () => showSavedSheet(context),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                children: [
                  MfSearchField(
                    hint: l.wellSearchHint,
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  if (searching) ...[
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        loading
                            ? l.wellSearching
                            : results.isEmpty
                            ? l.wellNoSessionsFound
                            : l.wellSessionCount(results.length),
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (loading)
                      const WellnessLoadingList()
                    else if (failed)
                      WellnessLoadError(
                        error: source.error,
                        onRetry: () =>
                            ref.invalidate(activitySearchProvider(q)),
                      )
                    else if (results.isEmpty)
                      MfEmptyState(
                        icon: Symbols.search_off,
                        title: l.wellNothingMatches(_search.text.trim()),
                        body: l.wellNothingMatchesBody,
                        action: l.wellOpenLibrary,
                        onAction: () => context.go(Routes.library),
                      ),
                  ] else ...[
                    const MfRise(child: CategoryGrid()),
                    const SizedBox(height: 16),
                    const MfRise(index: 1, child: _RoutineLink()),
                    const SizedBox(height: 12),
                    const MfRise(index: 1, child: ProgrammesLink()),
                    const SizedBox(height: 16),
                    ChipRow(
                      children: [
                        for (final t in exploreTags)
                          MfChip(
                            label: exploreTagLabel(t),
                            selected: _tag == t,
                            onTap: () => setState(() => _tag = t),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    if (loading)
                      const WellnessLoadingList()
                    else if (failed)
                      WellnessLoadError(
                        error: source.error,
                        title: l.wellLoadPracticesFailed,
                        onRetry: () =>
                            ref.invalidate(wellnessCatalogAsyncProvider),
                      )
                    else if (results.isEmpty)
                      MfEmptyState(
                        icon: Symbols.self_improvement,
                        title: l.wellNothingTagged(exploreTagLabel(_tag)),
                        body: l.wellNothingTaggedBody,
                        action: l.wellOpenLibrary,
                        onAction: () => context.go(Routes.library),
                      ),
                  ],
                  for (var i = 0; i < results.length; i++) ...[
                    MfRise(
                      index: searching ? 0 : i + 2,
                      child: ActivityRowCard(results[i]),
                    ),
                    const SizedBox(height: 12),
                  ],
                  if (!searching && results.isNotEmpty)
                    Center(
                      child: MfLink(
                        l.wellBrowseLibrary,
                        icon: Symbols.arrow_forward,
                        onTap: () => context.go(Routes.library),
                      ),
                    ),
                  const SizedBox(height: 24),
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

/// Slim link to today's routine, so the planner is one tap from Explore.
class _RoutineLink extends ConsumerWidget {
  const _RoutineLink();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final items = ref.watch(todayRoutineProvider);
    final done = items.where((r) => r.done).length;
    final left = ref.watch(routineMinutesLeftProvider);
    final l = context.l10n;
    return MfCard(
      onTap: () => context.go(Routes.routine),
      semanticLabel: l.wellRoutineLinkSemantic(done, items.length),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          MfProgressRing(
            value: items.isEmpty ? 0 : done / items.length,
            size: 44,
            child: MfIcon(Symbols.checklist, size: 20, color: c.pri),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.wellTodaysRoutine, style: context.type.cardTitle),
                Text(
                  left > 0
                      ? l.wellDoneOfMinLeft(done, items.length, left)
                      : l.wellDoneOf(done, items.length),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, color: c.tx2),
        ],
      ),
    );
  }
}
