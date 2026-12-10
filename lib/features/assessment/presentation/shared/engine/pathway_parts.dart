import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../../app/router/routes.dart';
import '../../../../../core/api/api_client.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/i18n/i18n.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../../data/engine_api.dart';
import '../../../../billing/presentation/pro_benefits.dart';
import 'engine_labels.dart';

/// Label for the begin button: says up front when the choice needs Pro.
String beginLabel(BuildContext context, Pathway p, String mode) =>
    p.lockedIn(mode)
    ? context.l10n.billUnlockWithPro
    : context.l10n.engBeginPathway;

/// Starts (or resumes) a run of [p] in [mode] and opens it. A locked choice
/// (Pro pathway or In depth for a free member) explains what Pro adds
/// instead: never a dead end, and the standard version stays one tap away.
Future<void> startPathway(
  BuildContext context,
  WidgetRef ref,
  Pathway p,
  String mode,
) async {
  if (p.lockedIn(mode)) {
    await showProSheet(context, ProFeature.assessments);
    return;
  }
  try {
    final run = await ref.read(engineApiProvider).create(p.id, mode);
    ref.invalidate(runsProvider);
    if (context.mounted) context.go(Routes.run(run.id));
  } on ApiException catch (e) {
    if (!context.mounted) return;
    if (e.status == 402) {
      await showProSheet(context, ProFeature.assessments);
    } else {
      showMfToast(context, e.message);
    }
  }
}

class PathwayHeader extends StatelessWidget {
  const PathwayHeader({super.key, required this.p});
  final Pathway p;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (p.access == 'pro')
              MfBadge(
                l.engProBadge,
                tone: MfTone.primary,
                icon: Symbols.workspace_premium,
              ),
            if (p.draft) MfBadge(l.engDraftBadge, tone: MfTone.warn),
          ],
        ),
        if (p.access == 'pro' || p.draft) const SizedBox(height: 8),
        Semantics(header: true, child: Text(p.name, style: context.type.h1)),
        const SizedBox(height: 8),
        Text(p.objective, style: context.type.bodyLarge.copyWith(color: c.tx2)),
      ],
    );
  }
}

/// Quick / standard / comprehensive, with the time each takes.
class PathwayModePicker extends StatelessWidget {
  const PathwayModePicker({
    super.key,
    required this.p,
    required this.mode,
    required this.onChanged,
  });
  final Pathway p;
  final String mode;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final modes = p.modes;
    final m = modes.firstWhere(
      (x) => x.mode == mode,
      orElse: () => modes.first,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (modes.length > 1)
          MfSegmented<String>(
            items: [for (final x in modes) x.mode],
            value: m.mode,
            onChanged: onChanged,
            labelOf: (x) {
              final pm = modes.firstWhere((y) => y.mode == x);
              return pm.locked
                  ? '${modeLabel(l, x)} · ${l.billProBadge}'
                  : modeLabel(l, x);
            },
          ),
        if (m.locked && !p.locked) ...[
          const SizedBox(height: 12),
          _InDepthProNote(
            onMore: () => showProSheet(context, ProFeature.assessments),
          ),
        ],
        const SizedBox(height: 12),
        Row(
          children: [
            Icon(Symbols.schedule, size: 18, color: c.tx2),
            const SizedBox(width: 6),
            Text(l.engAboutMinutes(m.minutes.ceil()), style: context.type.body),
          ],
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final x in m.required) MfBadge(modalityLabel(l, x)),
            for (final x in m.optional)
              MfBadge(l.engOptional(modalityLabel(l, x)), tone: MfTone.info),
          ],
        ),
      ],
    );
  }
}

/// Under the mode picker when a free member picks In depth.
class _InDepthProNote extends StatelessWidget {
  const _InDepthProNote({required this.onMore});
  final VoidCallback onMore;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.soft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.workspace_premium, color: c.pri),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.billInDepthPro, style: context.type.body.w6),
                const SizedBox(height: 2),
                Text(
                  l.billSheetAssessBody,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 6),
                MfLink(l.billSeeProPlans, onTap: onMore),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// The chapters and steps of the chosen mode, each with why it is asked.
class PathwaySteps extends StatelessWidget {
  const PathwaySteps({super.key, required this.p, required this.mode});
  final Pathway p;
  final String mode;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final out = <Widget>[];
    for (final s in p.stages) {
      final tasks = s.tasks.where((t) => t.modes.contains(mode)).toList();
      if (tasks.isEmpty) continue;
      out.add(
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 4),
          child: Text(
            s.title,
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
      );
      for (final t in tasks) {
        out.add(
          MfListRow(
            leading: MfIconTile(kindIcon(t.kind), size: MfTileSize.small),
            title: t.title,
            subtitle: [
              t.why,
              if (t.conditional) l.engOnlyIfNeeded,
              if (t.declinable) l.engYouCanLeaveOut,
            ].where((x) => x.isNotEmpty).join(' · '),
            chevron: false,
            trailing: Text(
              l.engMinShort(t.minutes.ceil()),
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ),
        );
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: out,
    );
  }
}

class PathwayFacts extends StatelessWidget {
  const PathwayFacts({super.key, required this.p});
  final Pathway p;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    Widget list(String title, List<String> items, IconData icon) => MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: context.type.cardTitle),
          const SizedBox(height: 8),
          for (final x in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 18, color: c.tx2),
                  const SizedBox(width: 8),
                  Expanded(child: Text(x, style: context.type.body)),
                ],
              ),
            ),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (p.measures.isNotEmpty)
          list(l.engWhatItLooksAt, p.measures, Symbols.check),
        const SizedBox(height: 12),
        if (p.preparation.isNotEmpty)
          list(l.engBeforeYouStart, p.preparation, Symbols.lightbulb),
        const SizedBox(height: 12),
        if (p.limitations.isNotEmpty)
          list(l.engWhatItCannotDo, p.limitations, Symbols.info),
        const SizedBox(height: 12),
        Text(p.intendedUse, style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );
  }
}

/// Guided assessments on the assessment centre: open runs first (resume or
/// see the report), then every pathway on offer.
class GuidedAssessmentsSection extends ConsumerWidget {
  const GuidedAssessmentsSection({super.key, this.columns = 1});
  final int columns;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.mf;
    final pathways = ref.watch(pathwaysProvider);
    final runs = ref.watch(runsProvider).value ?? const <AssessRun>[];
    final open = runs.where((r) => r.open).toList();
    final list = pathways.value;
    if (list == null) {
      return pathways.hasError
          ? const SizedBox.shrink()
          : const AssessLoadingRow();
    }
    if (list.isEmpty && open.isEmpty) return const SizedBox.shrink();
    final cards = [
      for (final p in list)
        MfCard(
          onTap: () => context.go(Routes.pathway(p.id)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(
                p.access == 'pro' ? Symbols.workspace_premium : Symbols.route,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.name, style: context.type.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      p.objective,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        MfBadge(
                          l.engAboutMinutes(
                            p.modes
                                    .where((m) => m.mode == p.defaultMode)
                                    .firstOrNull
                                    ?.minutes
                                    .ceil() ??
                                0,
                          ),
                        ),
                        if (p.access == 'pro')
                          MfBadge(l.engProBadge, tone: MfTone.primary),
                        if (p.draft)
                          MfBadge(l.engDraftBadge, tone: MfTone.warn),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l.engGuidedTitle,
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l.engGuidedIntro,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 12),
        for (final r in open) ...[
          MfCard(
            onTap: () => context.go(Routes.run(r.id)),
            child: Row(
              children: [
                const MfIconTile(Symbols.play_circle, tone: MfTone.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(r.pathwayName, style: context.type.cardTitle),
                      Text(
                        r.assigned
                            ? l.engAssignedContinue(r.done, r.total)
                            : l.engContinueProgress(r.done, r.total),
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                Icon(Symbols.chevron_right, color: c.tx3),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (columns <= 1)
          for (final card in cards) ...[card, const SizedBox(height: 8)]
        else
          LayoutBuilder(
            builder: (context, box) {
              final w = (box.maxWidth - 12 * (columns - 1)) / columns;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  for (final card in cards) SizedBox(width: w, child: card),
                ],
              );
            },
          ),
      ],
    );
  }
}

class AssessLoadingRow extends StatelessWidget {
  const AssessLoadingRow({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 16),
    child: Center(
      child: SizedBox.square(
        dimension: 24,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
    ),
  );
}
