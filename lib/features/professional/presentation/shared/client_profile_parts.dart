import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import 'pro_format.dart';
import 'pro_ui.dart';

/// Sections of WEB / Professional / Client Profile, shared by the wide and
/// phone layouts.

const profileTabs = [
  'Overview',
  'Assessments',
  'Wellbeing trends',
  'Clinical notes',
  'Care plan',
  'Messages',
];

/// Opens the clinician's newest draft for [clientId] (or a fresh one) in
/// Clinical Notes.
void openNoteFor(BuildContext context, WidgetRef ref, String clientId) {
  final notes = ref.read(notesProvider);
  String? id;
  for (final n in notes) {
    if (n.clientId == clientId && !n.locked) {
      id = n.id;
      break;
    }
  }
  id ??= ref
      .read(notesProvider.notifier)
      .create(clientId, SessionType.followUp);
  ref.read(selectedNoteProvider.notifier).select(id);
  context.go(Routes.proNotes);
}

// ── Header ────────────────────────────────────────────────────────────────

class ClientHeaderCard extends ConsumerWidget {
  const ClientHeaderCard({
    super.key,
    required this.client,
    this.compact = false,
  });
  final ProClient client;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final next = ref.watch(clientNextAppointmentProvider(client.id));
    final info = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            client.name,
            style: compact ? context.type.h3 : context.type.h2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Client since ${ProFormat.monthYear(client.since)} · Prefers ${client.prefers.label.toLowerCase()} · ${client.languages.join(', ')}',
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ConsentBadge(client.consent, long: true),
            if (next != null)
              MfBadge(
                'Next: ${ProFormat.dayTime(next.start)}',
                tone: MfTone.coral,
              ),
            if (client.status != ClientStatus.active)
              MfBadge(client.status.label, tone: MfTone.neutral),
          ],
        ),
      ],
    );

    final actions = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        MfButton.secondary(
          label: 'Add note',
          icon: Symbols.edit_note,
          onPressed: () => openNoteFor(context, ref, client.id),
        ),
        MfButton(
          label: 'Open consultation',
          icon: Symbols.videocam,
          semanticLabel: next == null
              ? 'Open consultation, none booked'
              : 'Open consultation for ${ProFormat.dayTime(next.start)}',
          onPressed: next == null
              ? null
              : () => context.go(Routes.proSession(next.id)),
        ),
      ],
    );

    return MfCard(
      padding: EdgeInsets.all(compact ? 20 : 24),
      child: LayoutBuilder(
        builder: (context, box) {
          final stacked = box.maxWidth < 640;
          if (stacked) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    MfAvatar(client.initials, size: compact ? 56 : 72),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          client.name,
                          style: compact ? context.type.h3 : context.type.h2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  'Client since ${ProFormat.monthYear(client.since)} · Prefers ${client.prefers.label.toLowerCase()} · ${client.languages.join(', ')}',
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ConsentBadge(client.consent, long: true),
                    if (next != null)
                      MfBadge(
                        'Next: ${ProFormat.dayTime(next.start)}',
                        tone: MfTone.coral,
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                actions,
              ],
            );
          }
          return Row(
            children: [
              MfAvatar(client.initials, size: 72),
              const SizedBox(width: 20),
              Expanded(child: info),
              const SizedBox(width: 20),
              actions,
            ],
          );
        },
      ),
    );
  }
}

/// Banner explaining a non-active sharing state.
class ConsentStateBanner extends ConsumerWidget {
  const ConsentStateBanner({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = client.consent;
    return switch (k.status) {
      ConsentStatus.active => const SizedBox.shrink(),
      ConsentStatus.expiring => MfBanner(
        icon: Symbols.schedule,
        tone: MfTone.warn,
        title:
            'Sharing ends ${k.expiresOn == null ? 'soon' : 'on ${ProFormat.date(k.expiresOn!)}'}',
        body:
            'After that, ${client.firstName}’s results and trends are hidden until they renew. You can remind them in a message; it is their choice.',
      ),
      ConsentStatus.paused => MfBanner(
        icon: Symbols.pause_circle,
        tone: MfTone.neutral,
        title:
            '${client.firstName} paused sharing${k.changedOn == null ? '' : ' on ${ProFormat.short(k.changedOn!)}'}',
        body:
            'Assessment history, trends and AI summaries are hidden. Your own clinical notes, the care plan and messages remain available. Emergency access is logged and reviewed.',
        action: MfButton.ghost(
          label: 'Emergency access',
          size: MfButtonSize.dense,
          onPressed: () => showBreakGlassSheet(context, ref, client),
        ),
      ),
      ConsentStatus.ended => MfBanner(
        icon: Symbols.block,
        tone: MfTone.neutral,
        title:
            '${client.firstName}’s sharing with you has ended${k.changedOn == null ? '' : ' (${ProFormat.short(k.changedOn!)})'}',
        body:
            'Shared results, trends and AI summaries are no longer visible. Your own clinical notes, the care plan and messages remain available.',
      ),
      ConsentStatus.pending => MfBanner(
        icon: Symbols.hourglass_empty,
        tone: MfTone.info,
        title: 'Awaiting ${client.firstName}’s sharing choice',
        body:
            'Nothing from their Mettafy app is visible to you yet. They choose what to share before or during the first consultation.',
      ),
    };
  }
}

// ── AI summary ────────────────────────────────────────────────────────────

class AiSummaryCard extends ConsumerWidget {
  const AiSummaryCard({super.key, required this.client, this.onSources});
  final ProClient client;
  final VoidCallback? onSources;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    if (!client.consent.shares(ShareScope.aiSummary) ||
        client.aiSummary == null) {
      return const SizedBox.shrink();
    }
    final state =
        ref.watch(aiSummaryReviewProvider)[client.id] ?? AiSummaryState.pending;
    final notifier = ref.read(aiSummaryReviewProvider.notifier);

    if (state == AiSummaryState.hidden) {
      return MfCard(
        variant: MfCardVariant.flat,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            const SourceMark(DataSource.aiSummary, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'AI summary hidden for this session',
                style: context.type.bodySmall.copyWith(color: c.tx2),
              ),
            ),
            MfButton.ghost(
              label: 'Show',
              size: MfButtonSize.dense,
              onPressed: () => notifier.set(client.id, AiSummaryState.pending),
            ),
          ],
        ),
      );
    }

    final reviewed = state == AiSummaryState.reviewed;
    return AiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MfIconTile(
                    Symbols.auto_awesome,
                    tone: MfTone.cyan,
                    size: MfTileSize.small,
                  ),
                  const SizedBox(width: 8),
                  Semantics(
                    header: true,
                    child: Text(
                      'Since the last session',
                      style: context.type.section,
                    ),
                  ),
                ],
              ),
              MfBadge(
                reviewed
                    ? 'AI-generated summary · reviewed by you'
                    : 'AI-generated summary · not reviewed',
                tone: MfTone.cyan,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(client.aiSummary!, style: context.type.body),
          const SizedBox(height: 12),
          Text(
            'Written by AI from user-reported check-ins and questionnaire results. It is a reading aid, not a clinical finding, and it never appears in the client’s record until you accept it.',
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (!reviewed)
                MfButton(
                  label: 'Mark as reviewed',
                  size: MfButtonSize.dense,
                  onPressed: () {
                    notifier.set(client.id, AiSummaryState.reviewed);
                    showMfToast(
                      context,
                      'Marked as reviewed. Still labelled as AI-generated.',
                    );
                  },
                )
              else
                MfButton.soft(
                  label: 'Reviewed',
                  icon: Symbols.check,
                  size: MfButtonSize.dense,
                  onPressed: () =>
                      notifier.set(client.id, AiSummaryState.pending),
                ),
              MfButton.secondary(
                label: 'Open the sources',
                size: MfButtonSize.dense,
                onPressed: onSources,
              ),
              MfButton.ghost(
                label: 'Hide',
                size: MfButtonSize.dense,
                onPressed: () => notifier.set(client.id, AiSummaryState.hidden),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Assessment history ────────────────────────────────────────────────────

class AssessmentHistoryCard extends ConsumerWidget {
  const AssessmentHistoryCard({
    super.key,
    required this.client,
    this.full = false,
  });
  final ProClient client;

  /// Adds the review-status column (Assessments tab).
  final bool full;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final results = ref.watch(clientScreeningProvider(client.id));
    final shared = client.consent.shares(ShareScope.screening);

    final columns = [
      const ProColumn('Date', flex: 1),
      const ProColumn('Instrument', flex: 1.4),
      const ProColumn('Range', flex: 1.3),
      const ProColumn('Change from previous', flex: 1.8),
      if (full) const ProColumn('Review', flex: 1.4),
    ];

    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    'Assessment history',
                    style: context.type.section,
                  ),
                ),
                const SourceBadge(DataSource.questionnaire),
              ],
            ),
          ),
          if (!shared)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: NotSharedState(client: client, what: 'Screening results'),
            )
          else ...[
            ProTable(
              label: 'Assessment history for ${client.name}',
              minWidth: full ? 700 : 560,
              columns: columns,
              empty: Text(
                'No results shared yet.',
                style: context.type.bodySmall.copyWith(color: c.tx2),
              ),
              rows: [
                for (final r in results)
                  ProRow(
                    semanticLabel:
                        '${ProFormat.date(r.date)}, ${r.instrument}, ${r.range.label}, ${r.changeText}${full ? ', ${r.review.label}' : ''}',
                    onTap: full
                        ? () => _showResult(context, ref, client, r)
                        : null,
                    cells: [
                      Text(
                        ProFormat.date(r.date),
                        style: context.type.bodySmall.tabular,
                      ),
                      Text(r.instrument, style: context.type.bodySmall.w6),
                      RangeBadge(r.range),
                      Row(
                        children: [
                          MfIcon(r.changeIcon, size: 18, color: c.tx2),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              r.changeText,
                              style: context.type.bodySmall.copyWith(
                                color: c.tx2,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (full) ReviewBadge(r.review),
                    ],
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Instrument names and scoring appear here once each licence is in place: [INSTRUMENT NAMES].',
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                  if (full) ...[
                    const SizedBox(height: 8),
                    const NotADiagnosisNote(),
                  ],
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  static void _showResult(
    BuildContext context,
    WidgetRef ref,
    ProClient client,
    ScreeningRecord r,
  ) {
    showMfSheet<void>(
      context,
      title: '${r.instrument} · ${ProFormat.date(r.date)}',
      builder: (ctx) {
        final c = ctx.mf;
        return Consumer(
          builder: (ctx, ref, _) {
            final current = ref
                .watch(screeningProvider)
                .firstWhere((x) => x.id == r.id, orElse: () => r);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: SourceBadge(DataSource.questionnaire),
                ),
                const SizedBox(height: 16),
                MfBand(
                  active: current.range.band,
                  labels: const ['Typical', 'Somewhat elevated', 'Elevated'],
                ),
                const SizedBox(height: 12),
                const NotADiagnosisNote(),
                const SizedBox(height: 12),
                Text(
                  '${current.changeText}. Shared by ${client.firstName}${current.sharedOn == null ? '' : ' on ${ProFormat.date(current.sharedOn!)}'} for consultations with you.',
                  style: ctx.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ReviewBadge(current.review),
                    const Spacer(),
                    if (current.review == ReviewStatus.needsReview)
                      MfButton(
                        label: 'Mark as reviewed',
                        size: MfButtonSize.dense,
                        onPressed: () => ref
                            .read(screeningProvider.notifier)
                            .setReview(current.id, ReviewStatus.reviewed),
                      ),
                  ],
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// ── Timeline ──────────────────────────────────────────────────────────────

class TimelineCard extends ConsumerWidget {
  const TimelineCard({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final canSee = client.consent.canSee;
    // Shared items disappear when sharing stops; clinician items remain.
    final events = ref.watch(clientTimelineProvider(client.id)).where((e) {
      if (e.source == DataSource.clinicianObservation ||
          e.source == DataSource.clinicianDiagnosis) {
        return true;
      }
      if (!canSee) {
        return e.title.startsWith('Sharing') || e.title.startsWith('Booked');
      }
      if (e.source == DataSource.machineFeature) {
        return client.consent.shares(ShareScope.voiceFeatures);
      }
      return true;
    }).toList();

    return ProSection(
      title: 'Timeline',
      gap: 16,
      child: events.isEmpty
          ? Text(
              'Nothing shared yet.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          : Column(
              children: [
                for (var i = 0; i < events.length; i++) ...[
                  if (i > 0) const SizedBox(height: 16),
                  MergeSemantics(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SourceMark(events[i].source),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 2,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    events[i].title,
                                    style: context.type.cardTitle,
                                  ),
                                  Text(
                                    '${ProFormat.short(events[i].when)} · ${events[i].source.label}',
                                    style: context.type.caption.copyWith(
                                      color: c.tx2,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                events[i].body,
                                style: context.type.bodySmall.copyWith(
                                  color: c.tx2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

// ── Diagnosis and treatment plan ──────────────────────────────────────────

class DiagnosisCard extends ConsumerWidget {
  const DiagnosisCard({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    EncounterNote? signed;
    for (final n in ref.watch(notesProvider)) {
      if (n.clientId == client.id && n.locked) {
        if (signed == null || n.date.isAfter(signed.date)) signed = n;
      }
    }
    String field(NoteSection s) {
      final v = signed?.sections[s];
      return (v == null || v.isEmpty)
          ? '[Entered by the treating clinician]'
          : v;
    }

    Widget item(String label, String value) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: context.type.caption.copyWith(color: c.tx2)),
        const SizedBox(height: 4),
        Text(value, style: context.type.body),
      ],
    );

    return ClinicianOnlyCard(
      title: 'Diagnosis and treatment plan',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          item('Working impression', field(NoteSection.diagnosis)),
          const SizedBox(height: 12),
          item('Plan', field(NoteSection.plan)),
          if (signed != null) ...[
            const SizedBox(height: 8),
            Text(
              'From the note signed ${ProFormat.date(signed.signedAt ?? signed.date)}',
              style: context.type.caption.copyWith(color: c.tx3),
            ),
          ],
          const SizedBox(height: 12),
          Text(
            'Only you can write here. The AI companion can read a plan you share with the client, and can never change it.',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton.secondary(
            label: 'Edit',
            size: MfButtonSize.dense,
            semanticLabel: 'Edit diagnosis and plan in a clinical note',
            onPressed: () => openNoteFor(context, ref, client.id),
          ),
        ],
      ),
    );
  }
}

// ── Care plan summary ─────────────────────────────────────────────────────

class CarePlanSummaryCard extends ConsumerWidget {
  const CarePlanSummaryCard({super.key, required this.client, this.onOpen});
  final ProClient client;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final plan = ref.watch(carePlansProvider)[client.id];
    final n = ref.read(carePlansProvider.notifier);
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Semantics(
                header: true,
                child: Text(
                  'Care plan and follow-up',
                  style: context.type.section,
                ),
              ),
              if (plan != null)
                MfBadge(
                  plan.shared ? 'Shared with client' : 'Draft · not shared',
                  tone: plan.shared ? MfTone.coral : MfTone.neutral,
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (plan == null)
            Text(
              'No care plan yet.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          else
            for (final t in plan.tasks)
              ProListLine(
                child: Row(
                  children: [
                    MfCheckbox(
                      value: t.done,
                      onChanged: (_) => n.toggleTask(client.id, t.id),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            t.title,
                            style: context.type.bodySmall.w5.copyWith(
                              decoration: t.done
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: t.done ? c.tx2 : c.tx,
                            ),
                          ),
                          Text(
                            '${t.owner.label} · ${t.due}',
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                        ],
                      ),
                    ),
                    if (!t.visibleToClient)
                      MfIcon(
                        Symbols.visibility_off,
                        size: 18,
                        color: c.tx3,
                        label: 'Not visible to client',
                      ),
                  ],
                ),
              ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: MfButton.ghost(
              label: plan == null ? 'Create care plan' : 'Add task',
              icon: Symbols.add,
              size: MfButtonSize.dense,
              onPressed: onOpen,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Trends ────────────────────────────────────────────────────────────────

int checkInCount(List<double?> s) => s.where((v) => v != null).length;

List<String> fourWeekLabels(DateTime end) => [
  ProFormat.short(end.subtract(const Duration(days: 27))),
  ProFormat.short(end.subtract(const Duration(days: 13))),
  ProFormat.short(end),
];

class MoodTrendCard extends ConsumerWidget {
  const MoodTrendCard({super.key, required this.client, this.height = 110});
  final ProClient client;
  final double height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final now = ref.watch(proNowProvider);
    if (!client.consent.shares(ShareScope.trends)) {
      return ProSection(
        title: 'Mood, 4 weeks',
        trailing: const SourceBadge(DataSource.userReported),
        child: NotSharedState(client: client, what: 'Trends'),
      );
    }
    if (!hasTrendData(client)) {
      return ProSection(
        title: 'Mood, 4 weeks',
        trailing: const SourceBadge(DataSource.userReported),
        child: _NoTrendData(client: client),
      );
    }
    final n = checkInCount(client.mood4w);
    final low = <int>[];
    for (var i = 0; i < client.mood4w.length; i++) {
      final v = client.mood4w[i];
      if (v != null && v < 3) low.add(i);
    }
    return ProSection(
      title: 'Mood, 4 weeks',
      trailing: const SourceBadge(DataSource.userReported),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfLineChart(
            series: client.mood4w,
            min: 1,
            max: 5,
            height: height,
            showArea: false,
            labels: fourWeekLabels(now),
            semanticLabel:
                'Self-reported mood over four weeks for ${client.firstName}, $n check-ins. ${_direction(client.mood4w)}',
          ),
          const SizedBox(height: 8),
          Text(
            '$n check-ins. Self-rated, not a clinical measure.',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

String _direction(List<double?> s) {
  final v = s.whereType<double>().toList();
  if (v.length < 4) return 'Too few check-ins to describe a direction.';
  final first =
      v.take(v.length ~/ 2).fold<double>(0, (a, b) => a + b) / (v.length ~/ 2);
  final second =
      v.skip(v.length ~/ 2).fold<double>(0, (a, b) => a + b) /
      (v.length - v.length ~/ 2);
  final d = second - first;
  if (d > .25) return 'Rising gradually.';
  if (d < -.25) return 'Falling gradually.';
  return 'Broadly steady.';
}

String moodDirection(List<double?> s) => _direction(s);

/// The client shares trends but hasn't logged anything in the last 4 weeks.
bool hasTrendData(ProClient c) =>
    c.mood4w.any((v) => v != null) ||
    c.practiceWeeks.any((m) => m > 0) ||
    c.sleep4w.any((h) => h > 0);

class _NoTrendData extends StatelessWidget {
  const _NoTrendData({required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(
      '${client.firstName} shares trends with you but hasn’t checked in or '
      'practised in the last 4 weeks.',
      style: context.type.bodySmall.copyWith(color: context.mf.tx2),
    ),
  );
}

/// Wellbeing trends tab: mood, sleep, check-ins and practice.
class WellbeingTrends extends ConsumerWidget {
  const WellbeingTrends({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    if (!client.consent.shares(ShareScope.trends)) {
      return MfCard(
        padding: const EdgeInsets.all(24),
        child: NotSharedState(client: client, what: 'Trends'),
      );
    }
    if (!hasTrendData(client)) {
      return MfCard(
        padding: const EdgeInsets.all(24),
        child: _NoTrendData(client: client),
      );
    }
    final heat = [
      for (final v in client.mood4w)
        v == null
            ? 0
            : (v >= 3.8
                  ? 4
                  : v >= 3
                  ? 3
                  : 2),
    ];
    final weeks = const ['Week 1', 'Week 2', 'Week 3', 'This week'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfBanner(
          icon: Symbols.share,
          tone: MfTone.ok,
          title: 'Shared by ${client.firstName} for consultations with you',
          body:
              '${consentDetail(client.consent)}. Everything below is user-reported unless marked otherwise.',
        ),
        const SizedBox(height: 24),
        MoodTrendCard(client: client, height: 160),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, box) {
            final sleep = ProSection(
              title: 'Sleep, weekly average',
              trailing: const SourceBadge(DataSource.userReported),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfBarChart(
                    values: client.sleep4w,
                    labels: weeks,
                    highlight: 3,
                    max: 9,
                    semanticLabel:
                        'Self-reported sleep, weekly average: ${client.sleep4w.map((h) => '${h.toStringAsFixed(1)} hours').join(', ')}',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This week ${client.sleep4w.isEmpty ? '-' : client.sleep4w.last.toStringAsFixed(1)} h. From sleep check-ins.',
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
            );
            final checkins = ProSection(
              title: 'Check-ins',
              trailing: const SourceBadge(DataSource.userReported),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 280,
                    child: MfHeatmap(
                      levels: heat,
                      semanticLabel:
                          '${checkInCount(client.mood4w)} check-ins in 28 days',
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${checkInCount(client.mood4w)} of 28 days. Darker means a brighter self-rated mood.',
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
            );
            final practice = ProSection(
              title: 'Practice minutes',
              trailing: const SourceBadge(DataSource.userReported),
              child: MfBarChart(
                values: client.practiceWeeks,
                labels: weeks,
                highlight: 3,
                semanticLabel:
                    'Practice minutes per week: ${client.practiceWeeks.map((m) => m.round()).join(', ')}',
              ),
            );
            if (box.maxWidth < 720) {
              return Column(
                children: [
                  sleep,
                  const SizedBox(height: 24),
                  checkins,
                  const SizedBox(height: 24),
                  practice,
                ],
              );
            }
            return Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: sleep),
                      const SizedBox(width: 24),
                      Expanded(child: checkins),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                practice,
              ],
            );
          },
        ),
        if (client.consent.shares(ShareScope.voiceFeatures)) ...[
          const SizedBox(height: 24),
          ProSection(
            title: 'Voice check-in features',
            trailing: const SourceBadge(DataSource.machineFeature),
            child: Text(
              'Speech rate on 30 Nov was slower than ${client.firstName}’s own earlier recordings. Experimental, not validated, and never shown as a probability. Use only as a prompt for conversation.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ),
        ],
      ],
    );
  }
}

// ── Clinical notes list ───────────────────────────────────────────────────

class ClientNotesList extends ConsumerWidget {
  const ClientNotesList({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final notes =
        ref.watch(notesProvider).where((n) => n.clientId == client.id).toList()
          ..sort((a, b) => b.date.compareTo(a.date));
    return ProSection(
      title: 'Clinical notes',
      trailing: MfButton.secondary(
        label: 'New note',
        icon: Symbols.edit_note,
        size: MfButtonSize.dense,
        onPressed: () => openNoteFor(context, ref, client.id),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Your notes belong to the clinical record. They stay available even if ${client.firstName} pauses sharing, and every view is logged.',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 8),
          if (notes.isEmpty)
            MfEmptyState(
              icon: Symbols.clinical_notes,
              title: 'No notes yet',
              body: 'Notes you write after a consultation appear here.',
              action: 'Start a note',
              onAction: () => openNoteFor(context, ref, client.id),
            )
          else
            for (var i = 0; i < notes.length; i++)
              ProListLine(
                first: i == 0,
                minHeight: 56,
                child: MfListRow(
                  padding: EdgeInsets.zero,
                  icon: notes[i].locked ? Symbols.lock : Symbols.edit_note,
                  iconTone: notes[i].locked ? MfTone.neutral : MfTone.coral,
                  title:
                      '${notes[i].type.label} · ${ProFormat.date(notes[i].date)}',
                  subtitle: notes[i].locked
                      ? 'Signed and locked${notes[i].signedAt == null ? '' : ' ${ProFormat.dayTime(notes[i].signedAt!)}'}'
                      : (notes[i].aiDraft != null
                            ? 'Draft · AI draft waiting for your review'
                            : 'Draft'),
                  onTap: () {
                    ref.read(selectedNoteProvider.notifier).select(notes[i].id);
                    context.go(Routes.proNotes);
                  },
                ),
              ),
        ],
      ),
    );
  }
}

/// "Reason for booking", in the client's own words.
class ReasonCard extends StatelessWidget {
  const ReasonCard({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context) {
    return ProSection(
      title: 'Reason for booking',
      trailing: const SourceBadge(DataSource.userReported),
      child: Text(
        '“${client.reason}”',
        style: context.type.body.copyWith(color: context.mf.tx),
      ),
    );
  }
}

/// Consent card used in the side column.
class SharingCard extends StatelessWidget {
  const SharingCard({super.key, required this.client});
  final ProClient client;
  @override
  Widget build(BuildContext context) => ProSection(
    title: 'What ${client.firstName} shares with you',
    child: ConsentPanel(client: client),
  );
}

/// Break-glass: time-limited emergency access with a mandatory written
/// reason, logged and reviewed by clinical governance.
Future<void> showBreakGlassSheet(
  BuildContext context,
  WidgetRef ref,
  ProClient client,
) {
  final reason = TextEditingController();
  return showMfSheet<void>(
    context,
    title: 'Emergency access',
    builder: (ctx) {
      String? error;
      var busy = false;
      return StatefulBuilder(
        builder: (ctx, setState) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Only when ${client.firstName} may be at risk and you cannot wait for them to share again. Access lasts 60 minutes, every read is logged, and clinical governance reviews it.',
              style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
            ),
            const SizedBox(height: 16),
            MfTextField(
              label: 'Why do you need access now?',
              controller: reason,
              maxLines: 4,
              minLines: 3,
              error: error,
            ),
            const SizedBox(height: 16),
            MfButton(
              variant: MfButtonVariant.danger,
              label: 'Open the record',
              expand: true,
              loading: busy,
              onPressed: () async {
                setState(() => busy = true);
                final err = await requestBreakGlass(
                  ref,
                  client.id,
                  reason.text.trim(),
                );
                if (!ctx.mounted) return;
                if (err != null) {
                  setState(() {
                    busy = false;
                    error = err;
                  });
                  return;
                }
                Navigator.of(ctx).pop();
              },
            ),
          ],
        ),
      );
    },
  );
}
