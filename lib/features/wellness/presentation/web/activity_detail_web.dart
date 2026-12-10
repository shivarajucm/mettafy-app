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
import '../../data/wellness_catalog.dart';
import '../shared/activity_sections.dart';
import '../shared/routine_widgets.dart';
import '../shared/wellness_cards.dart';

/// WEB / Session Detail — cover and the full description on the left; a
/// sticky-feeling side panel with start, options, reviewer and alternatives.
class ActivityDetailWeb extends ConsumerWidget {
  const ActivityDetailWeb({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(activityDetailProvider(id)); // stages, alternatives, saved
    final a = ref.watch(activityOrNullProvider(id));
    if (a == null) return ActivityLoadFallback(id);
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final routineIndex = routineIndexOf(ref, a.id);
    final quiet = a.category == ActivityCategory.sleep;
    final hasAlts = ref.watch(alternativesProvider(a.id)).isNotEmpty;

    final cover = MfArtPanel(
      art: a.art,
      image: a.cover,
      radius: 24,
      height: 280,
      animate: !quiet,
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            activityEyebrow(ref, a).toUpperCase(),
            style: context.type.eyebrow.copyWith(
              color: Colors.white.withValues(alpha: .85),
            ),
          ),
          const SizedBox(height: 6),
          Semantics(
            header: true,
            child: Text(
              a.title,
              style: (context.isDesktop ? context.type.d2 : context.type.h1)
                  .copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        cover,
        const SizedBox(height: 24),
        for (final s in activityBodySections(context, a)) ...[
          s,
          const SizedBox(height: 20),
        ],
      ],
    );

    final panel = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ActivityBadges(a),
              const SizedBox(height: 16),
              Text(
                a.meta,
                style: context.type.bodySmall.copyWith(color: context.mf.tx2),
              ),
              const SizedBox(height: 16),
              MfButton(
                label: a.locked ? l.billUnlockWithPro : l.wellStartSession,
                icon: a.locked ? Symbols.workspace_premium : Symbols.play_arrow,
                size: MfButtonSize.large,
                expand: true,
                onPressed: () => startActivity(context, a),
              ),
              if (routineIndex != null) ...[
                const SizedBox(height: 8),
                MfButton.ghost(
                  label: l.wellNotTodaySwapSkip,
                  expand: true,
                  onPressed: () =>
                      showRoutineSwapSheet(context, ref, routineIndex),
                ),
              ],
              const SizedBox(height: 16),
              const MfDivider(),
              const SizedBox(height: 16),
              ReviewedBy(a),
            ],
          ),
        ),
        if (hasAlts) ...[
          const SizedBox(height: 16),
          MfCard(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: DetailSection(
              title: a.eyesOpen ? l.wellOtherWays : l.wellPreferDifferent,
              child: AlternativesList(a),
            ),
          ),
        ],
      ],
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                MfIconButton(
                  icon: Symbols.arrow_back,
                  label: l.wellBack,
                  onPressed: () => context.canPop()
                      ? context.pop()
                      : context.go(Routes.explore),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: MfBreadcrumbs(
                    [l.wellMyWellness, a.category.label, a.title],
                    onTap: (i) => i == 0
                        ? context.go(Routes.explore)
                        : context.go(
                            '${Routes.library}?cat=${a.category.name}',
                          ),
                  ),
                ),
                SaveActivityButton(a, onImage: false),
              ],
            ),
            const SizedBox(height: 16),
            MfRise(
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 860) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [main, panel],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: main),
                      const SizedBox(width: 32),
                      SizedBox(
                        width: MfBreakpoints.rightPanelMax,
                        child: panel,
                      ),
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
