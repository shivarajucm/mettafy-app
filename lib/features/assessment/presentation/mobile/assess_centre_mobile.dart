import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../shared/assess_preview_picker.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/pathway_parts.dart';
import '../../../../core/flags/build_flags.dart';

/// MOB / Assessment / Centre — in-progress check first, a suggestion that
/// explains itself, then every area with its status.
class AssessCentreMobile extends ConsumerWidget {
  const AssessCentreMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final sessions = ref.watch(assessSessionsProvider);
    final suggestion = ref.watch(assessSuggestionProvider);
    final status = ref.watch(assessStatusProvider);

    final items = <Widget>[
      Text(
        l.assessCentreIntro,
        style: context.type.body.copyWith(color: c.tx2),
      ),
      if (status.error != null) const AssessSyncBanner(),
      if (!status.sessionsLoaded && status.error == null)
        const AssessLoadingCard(),
      for (final s in sessions.values)
        if (ref.watch(instrumentProvider(s.instrumentId)) case final ins?)
          ResumeCheckCard(instrument: ins, session: s),
      if (suggestion != null) SuggestedCheckCard(suggestion: suggestion),
      const GuidedAssessmentsSection(),
      Padding(
        padding: const EdgeInsetsDirectional.only(top: 4),
        child: Semantics(
          header: true,
          child: Text(
            l.assessByArea,
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
      ),
      const AreaCatalogueList(),
      Text(focusedNote, style: context.type.caption.copyWith(color: c.tx2)),
    ];

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onLongPress: designPreviews
                            ? () => showAssessPreviewPicker(context, ref)
                            : null,
                        child: Semantics(
                          header: true,
                          child: Text(l.assessTitle, style: context.type.h2),
                        ),
                      ),
                    ),
                    MfIconButton(
                      icon: Symbols.history,
                      label: l.assessHistoryTitle,
                      onPressed: () => context.go(Routes.assessHistory),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              // Bottom space keeps the last row clear of the floating orb.
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
              sliver: SliverList.list(
                children: [
                  for (var i = 0; i < items.length; i++) ...[
                    if (i > 0) const SizedBox(height: 16),
                    MfRise(index: i.clamp(0, 6), child: items[i]),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
