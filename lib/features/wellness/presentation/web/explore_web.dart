import '../../../engage/presentation/shared/engage_cards.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../../data/wellness_catalog.dart';
import '../../data/wellness_state.dart';
import '../shared/routine_widgets.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';
import '../../data/wellness_api.dart';

/// WEB / My Wellness — today's plan beside tonight's suggestion, the four
/// doors, then tagged sessions in an auto-fitting grid.
class ExploreWeb extends ConsumerStatefulWidget {
  const ExploreWeb({super.key});

  @override
  ConsumerState<ExploreWeb> createState() => _ExploreWebState();
}

class _ExploreWebState extends ConsumerState<ExploreWeb> {
  String _tag = 'Beginner';

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;
    final hidden = ref.watch(suppressedActivitiesProvider);
    final catalog = ref.watch(wellnessCatalogAsyncProvider);
    final sessions = (catalog.value ?? const <Activity>[])
        .where((a) => !hidden.contains(a.id) && activityHasTag(a, _tag))
        .toList();

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.wellMyWellness,
                subtitle: l.wellExploreWebSubtitle,
                actions: [
                  MfButton.secondary(
                    label: l.wellSaved,
                    icon: Symbols.bookmark,
                    onPressed: () => showSavedSheet(context),
                  ),
                  MfButton(
                    label: l.wellOpenLibrary,
                    icon: Symbols.search,
                    onPressed: () => context.go(Routes.library),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  const plan = _PlanCard();
                  const tonight = _TonightCard();
                  if (box.maxWidth < 820) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [tonight, SizedBox(height: 24), plan],
                    );
                  }
                  return const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 3, child: plan),
                      SizedBox(width: 24),
                      Expanded(flex: 2, child: tonight),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 32),
            MfRise(
              index: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfSectionHeader(l.wellExploreByNeed),
                  const SizedBox(height: 12),
                  const CategoryGrid(wide: true),
                  const SizedBox(height: 16),
                  const ProgrammesLink(),
                ],
              ),
            ),
            const SizedBox(height: 32),
            MfRise(
              index: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfSectionHeader(
                    l.wellSessions,
                    action: l.wellSeeAll,
                    onAction: () => context.go(Routes.library),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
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
                  if (!catalog.hasValue && !catalog.hasError)
                    const WellnessLoadingList()
                  else if (!catalog.hasValue)
                    WellnessLoadError(
                      error: catalog.error,
                      title: l.wellLoadPracticesFailed,
                      onRetry: () =>
                          ref.invalidate(wellnessCatalogAsyncProvider),
                    )
                  else if (sessions.isEmpty)
                    MfEmptyState(
                      icon: Symbols.self_improvement,
                      title: l.wellNothingTagged(exploreTagLabel(_tag)),
                      body: l.wellNothingTaggedBody,
                      action: l.wellOpenLibrary,
                      onAction: () => context.go(Routes.library),
                    )
                  else
                    MfAutoGrid(
                      minItemWidth: 240,
                      gap: 24,
                      children: [
                        for (final a in sessions) ActivityCoverCard(a),
                      ],
                    ),
                ],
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

class _PlanCard extends ConsumerWidget {
  const _PlanCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final items = ref.watch(todayRoutineProvider);
    final done = items.where((r) => r.done).length;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 24, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(l.wellTodaysPlan, style: context.type.section),
                ),
              ),
              MfBadge(l.wellDoneOf(done, items.length), tone: MfTone.primary),
              const SizedBox(width: 8),
              MfLink(
                l.wellOpenRoutine,
                onTap: () => context.go(Routes.routine),
              ),
              const SizedBox(width: 8),
            ],
          ),
          const SizedBox(height: 8),
          if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: RoutineLoadState(
                count: 2,
                empty: Text(
                  l.wellNothingPlannedShort,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            ),
          for (var i = 0; i < items.length; i++)
            Container(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: c.bd)),
              ),
              child: RoutineItemRow(item: items[i], index: i),
            ),
        ],
      ),
    );
  }
}

/// Tonight's suggestion with its reason (MfArt.meditation cover).
class _TonightCard extends ConsumerWidget {
  const _TonightCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // This evening's practice from today's plan, else the body scan.
    final items = ref.watch(todayRoutineProvider);
    final planned =
        items
            .where((r) => r.slot == RoutineSlot.evening && !r.done)
            .firstOrNull ??
        items
            .where((r) => r.slot == RoutineSlot.beforeSleep && !r.done)
            .firstOrNull;
    final a =
        planned?.activity ?? ref.watch(catalogActivityProvider(bodyScanId));
    if (a == null) return const MfSkeleton(height: 260, radius: 24);
    final soft = Colors.white.withValues(alpha: .88);
    final l = context.l10n;
    return MfArtPanel(
      art: a.art,
      image: a.cover ?? bannerImage(ref, 'hero-explore'),
      imageShade: .1,
      imageScrim: MfImageScrim.left,
      radius: 24,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l.wellForThisEvening.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: soft),
          ),
          const SizedBox(height: 6),
          Text(a.title, style: context.type.h2.copyWith(color: Colors.white)),
          const SizedBox(height: 6),
          Text(a.meta, style: context.type.bodySmall.copyWith(color: soft)),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIcon(Symbols.auto_awesome, size: 18, color: soft),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  a.reason ?? l.wellGentleClose,
                  style: context.type.bodySmall.copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfButton(
                label: l.wellStart,
                icon: Symbols.play_arrow,
                variant: MfButtonVariant.onImage,
                semanticLabel: l.wellStartNamed(a.title),
                onPressed: () => startActivity(context, a),
              ),
              MfButton(
                label: l.wellDetails,
                variant: MfButtonVariant.glass,
                semanticLabel: l.wellDetailsFor(a.title),
                onPressed: () => context.push(Routes.activity(a.id)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
