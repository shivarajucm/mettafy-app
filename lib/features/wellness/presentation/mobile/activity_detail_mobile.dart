import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import '../shared/activity_sections.dart';
import '../shared/routine_widgets.dart';
import '../shared/wellness_cards.dart';

/// MOB / Yoga / Session Detail — gradient cover, badges, why it is
/// suggested, what you need, comfort and safety, alternatives, reviewer.
class ActivityDetailMobile extends ConsumerWidget {
  const ActivityDetailMobile({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    ref.watch(activityDetailProvider(id)); // stages, alternatives, saved
    final a = ref.watch(activityOrNullProvider(id));
    if (a == null) {
      return Material(
        color: c.bg,
        child: SafeArea(
          child: Column(
            children: [
              MfTopBar(
                onBack: () => context.canPop()
                    ? context.pop()
                    : context.go(Routes.explore),
              ),
              Expanded(child: ActivityLoadFallback(id)),
            ],
          ),
        ),
      );
    }
    final top = MediaQuery.paddingOf(context).top;
    final routineIndex = routineIndexOf(ref, a.id);
    final quiet = a.category == ActivityCategory.sleep;

    final cover = MfArtPanel(
      art: a.art,
      image: a.cover,
      height: 300 + top,
      animate: !quiet,
      padding: EdgeInsetsDirectional.fromSTEB(12, top + 8, 12, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              MfIconButton(
                icon: Symbols.arrow_back,
                label: l.wellBack,
                variant: MfIconButtonVariant.glass,
                onPressed: () => context.canPop()
                    ? context.pop()
                    : context.go(Routes.explore),
              ),
              const Spacer(),
              SaveActivityButton(a),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activityEyebrow(ref, a).toUpperCase(),
                  style: context.type.eyebrow.copyWith(
                    color: Colors.white.withValues(alpha: .85),
                  ),
                ),
                const SizedBox(height: 4),
                Semantics(
                  header: true,
                  child: Text(
                    a.title,
                    style: context.type.h1.copyWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    final sections = <Widget>[
      ActivityBadges(a),
      ...activityBodySections(context, a),
      if (ref.watch(alternativesProvider(a.id)).isNotEmpty)
        DetailSection(
          title: a.eyesOpen ? l.wellOtherWays : l.wellPreferDifferent,
          child: AlternativesList(a),
        ),
      ReviewedBy(a),
      const WellnessFootnote(),
    ];

    return Material(
      color: c.bg,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  cover,
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < sections.length; i++) ...[
                          if (i > 0) const SizedBox(height: 16),
                          MfRise(index: quiet ? 0 : i, child: sections[i]),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
              child: Row(
                children: [
                  if (routineIndex != null) ...[
                    MfButton.secondary(
                      label: l.wellNotToday,
                      size: MfButtonSize.large,
                      onPressed: () =>
                          showRoutineSwapSheet(context, ref, routineIndex),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: MfButton(
                      label: a.locked
                          ? l.billUnlockWithPro
                          : l.wellStartSession,
                      icon: a.locked
                          ? Symbols.workspace_premium
                          : Symbols.play_arrow,
                      size: MfButtonSize.large,
                      expand: true,
                      onPressed: () => startActivity(context, a),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
