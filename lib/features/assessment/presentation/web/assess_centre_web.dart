import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_preview_picker.dart';
import '../shared/assess_widgets.dart';
import '../shared/engine/pathway_parts.dart';
import '../../../../core/flags/build_flags.dart';

/// WEB / Assessments — the phone centre unfolded: checks on the left,
/// latest results and the screening boundary in a right panel.
class AssessCentreWeb extends ConsumerWidget {
  const AssessCentreWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final sessions = ref.watch(assessSessionsProvider);
    final suggestion = ref.watch(assessSuggestionProvider);
    final status = ref.watch(assessStatusProvider);
    final catalogue = ref.watch(assessCatalogueProvider);

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (status.error != null) ...[
          const AssessSyncBanner(),
          const SizedBox(height: 24),
        ],
        if (!status.sessionsLoaded && status.error == null) ...[
          const AssessLoadingCard(),
          const SizedBox(height: 16),
        ],
        for (final s in sessions.values)
          if (ref.watch(instrumentProvider(s.instrumentId))
              case final ins?) ...[
            ResumeCheckCard(instrument: ins, session: s, wide: true),
            const SizedBox(height: 16),
          ],
        if (suggestion != null) ...[
          SuggestedCheckCard(suggestion: suggestion, wide: true),
          const SizedBox(height: 16),
        ],
        const GuidedAssessmentsSection(columns: 2),
        const SizedBox(height: 24),
        MfSectionHeader(l.assessByAreaHeader),
        const SizedBox(height: 12),
        MfAutoGrid(
          minItemWidth: 240,
          gap: 16,
          maxColumns: 3,
          children: [for (final i in catalogue) _AreaCard(id: i.id)],
        ),
        const SizedBox(height: 16),
        Text(focusedNote, style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );

    const side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _LatestResultsCard(),
        SizedBox(height: 24),
        _BoundaryCard(),
        SizedBox(height: 24),
        _FocusedCard(),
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
                title: l.assessAssessments,
                subtitle: l.assessCentreIntro,
                actions: [
                  MfButton.secondary(
                    label: l.assessHistoryLink,
                    icon: Symbols.history,
                    onPressed: () => context.go(Routes.assessHistory),
                  ),
                  if (designPreviews)
                    MfIconButton(
                      icon: Symbols.tune,
                      label: l.assessPreviewTitle,
                      variant: MfIconButtonVariant.surface,
                      onPressed: () => showAssessPreviewPicker(context, ref),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 880) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [main, const SizedBox(height: 24), side],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: main),
                      const SizedBox(width: 24),
                      SizedBox(
                        width: box.maxWidth >= 1100
                            ? MfBreakpoints.rightPanelMax
                            : MfBreakpoints.rightPanelMin,
                        child: side,
                      ),
                    ],
                  );
                },
              ),
            ),
            SizedBox(height: pad),
          ],
        ),
      ),
    );
  }
}

class _AreaCard extends ConsumerWidget {
  const _AreaCard({required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final i = ref.watch(instrumentProvider(id))!;
    final (label, tone) = areaStatus(ref, i);
    return MfCard(
      onTap: () => context.go(Routes.instrument(i.id)),
      semanticLabel: context.l10n.assessCatalogueRowSemantic(
        i.listLabel,
        questionsMeta(i),
        label,
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MfIconTile(i.icon),
              const Spacer(),
              MfBadge(label, tone: tone),
            ],
          ),
          const SizedBox(height: 16),
          Text(i.listLabel, style: context.type.section),
          const SizedBox(height: 2),
          Text(
            questionsMeta(i),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class _LatestResultsCard extends ConsumerWidget {
  const _LatestResultsCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final records = [...ref.watch(assessHistoryProvider)]
      ..sort((a, b) => b.completedAt.compareTo(a.completedAt));
    final shown = records.take(3).toList();
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfSectionHeader(
            l.assessLatestResults,
            action: records.isEmpty ? null : l.assessSeeAll,
            onAction: () => context.go(Routes.assessHistory),
          ),
          const SizedBox(height: 12),
          if (shown.isEmpty)
            Text(
              l.assessNoResultsBody,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          else
            for (var k = 0; k < shown.length; k++) ...[
              if (k > 0) ...[
                const SizedBox(height: 12),
                const MfDivider(),
                const SizedBox(height: 12),
              ],
              Builder(
                builder: (context) {
                  final r = shown[k];
                  final ins = ref.watch(instrumentProvider(r.instrumentId))!;
                  return MfPressable(
                    onTap: () =>
                        context.go('${Routes.result(ins.id)}?record=${r.id}'),
                    pressScale: .99,
                    semanticLabel: l.assessLatestRowSemantic(
                      ins.title,
                      fmtDate(r.completedAt),
                      historyBadge(ins, r.result),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                ins.title,
                                style: context.type.cardTitle,
                              ),
                            ),
                            Text(
                              relativeDay(r.completedAt),
                              style: context.type.caption.copyWith(
                                color: c.tx2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (r.result.band != null && ins.domains.isEmpty)
                          ResultBand(band: r.result.band!, showLabels: false)
                        else if (r.result.domains.isNotEmpty)
                          Text(
                            r.result.domains
                                .map(
                                  (d) => l.assessDomainBandSemantic(
                                    assessDomainLabel(d.name),
                                    d.band == null ? '–' : bandLower(d.band!),
                                  ),
                                )
                                .join(' · '),
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                        const SizedBox(height: 6),
                        Text(
                          historyBadge(ins, r.result),
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          const SizedBox(height: 12),
          const NotDiagnosisCaption(),
        ],
      ),
    );
  }
}

class _BoundaryCard extends StatelessWidget {
  const _BoundaryCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.info, color: c.pri),
          const SizedBox(height: 12),
          Semantics(
            header: true,
            child: Text(
              context.l10n.assessBoundaryTitle,
              style: context.type.section,
            ),
          ),
          const SizedBox(height: 6),
          Text(context.l10n.assessBoundaryNote, style: context.type.bodySmall),
          const SizedBox(height: 8),
          Text(
            context.l10n.assessBoundaryScoring,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class _FocusedCard extends ConsumerWidget {
  const _FocusedCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locked = ref.watch(lockedInstrumentsProvider);
    return MfCard(
      padding: const EdgeInsetsDirectional.fromSTEB(8, 16, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: MfSectionHeader(context.l10n.assessFocusedScreenings),
          ),
          const SizedBox(height: 4),
          for (final i in locked)
            MfListRow(
              title: i.title,
              subtitle: context.l10n.assessAfterFirstConversation,
              icon: Symbols.lock,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              onTap: () => context.go(Routes.instrument(i.id)),
            ),
        ],
      ),
    );
  }
}
