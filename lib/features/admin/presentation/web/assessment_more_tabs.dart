import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_admin_api.dart';
import '../../data/assessment_admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';
import '../shared/assessment_admin_parts.dart';

// ── Reviewers ───────────────────────────────────────────────────────────────

/// WEB / Admin / Assessments / Reviewers — named, qualified staff who may
/// give clinical approval to pathways and clinical stimuli.
class ReviewersTab extends ConsumerWidget {
  const ReviewersTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminReviewersProvider);
    final rows = value.value ?? const <ClinicalReviewer>[];
    final api = ref.read(assessmentAdminApiProvider);

    Future<void> add() async {
      final userId = TextEditingController();
      final name = TextEditingController();
      final qual = TextEditingController();
      final ok = await showAdminForm(
        context,
        title: 'Add a clinical reviewer',
        intro:
            'The reviewer needs a staff (admin) account. Their name and '
            'qualification are recorded on every approval they give.',
        confirm: 'Add reviewer',
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfTextField(
              label: 'Staff account ID',
              helper: 'From Users: open the admin account and copy its ID.',
              controller: userId,
            ),
            const SizedBox(height: 12),
            MfTextField(
              label: 'Name as shown on approvals',
              hint: 'Dr A. Sharma',
              controller: name,
            ),
            const SizedBox(height: 12),
            MfTextField(
              label: 'Qualification',
              hint: 'Clinical Psychologist (RCI registered)',
              controller: qual,
            ),
          ],
        ),
        onConfirm: () => api.addReviewer(
          userId: userId.text.trim(),
          displayName: name.text.trim(),
          qualification: qual.text.trim(),
        ),
      );
      for (final c in [userId, name, qual]) {
        c.dispose();
      }
      if (ok) {
        ref.invalidate(adminReviewersProvider);
        if (context.mounted) showMfToast(context, 'Reviewer added');
      }
    }

    Future<void> remove(ClinicalReviewer r) async {
      final ok = await showAdminForm(
        context,
        title: 'Remove ${r.displayName}?',
        intro:
            'They can no longer approve. Approvals they already gave stay on '
            'record.',
        confirm: 'Remove',
        body: const SizedBox.shrink(),
        onConfirm: () => api.removeReviewer(r.id),
      );
      if (ok) {
        ref.invalidate(adminReviewersProvider);
        if (context.mounted) showMfToast(context, 'Reviewer removed');
      }
    }

    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'Add reviewer',
          icon: Symbols.person_add,
          size: MfButtonSize.dense,
          onPressed: add,
        ),
      ],
      children: [
        const MfBanner(
          icon: Symbols.verified,
          tone: MfTone.info,
          title: 'Only named clinical reviewers can approve',
          body:
              'Approving a pathway or a face stimulus set records the '
              'reviewer’s name and qualification with that exact version. '
              'Publishing is a separate administrator step.',
        ),
        AdminAsync<List<ClinicalReviewer>>(
          value: value,
          onRetry: () => ref.invalidate(adminReviewersProvider),
          data: (_) => AdminTable<ClinicalReviewer>(
            semanticLabel: 'Clinical reviewers',
            rows: rows,
            idOf: (r) => r.id,
            minWidth: 600,
            rowLabel: (r) =>
                '${r.displayName}, ${r.qualification}, '
                '${r.active ? 'active' : 'removed'}',
            emptyTitle: 'No reviewers yet',
            emptyBody:
                'Add one before any pathway can be approved and published.',
            columns: [
              AdminColumn(
                'Reviewer',
                flex: 2,
                cell: (_, r) => AdminCellStack(r.displayName, r.qualification),
              ),
              AdminColumn(
                'Account',
                flex: 1.6,
                cell: (_, r) =>
                    AdminCellText(r.userId, mono: true, muted: true),
              ),
              AdminColumn(
                'Status',
                flex: .9,
                cell: (_, r) => AdminBadge(
                  r.active ? 'Active' : 'Removed',
                  tone: r.active ? MfTone.ok : MfTone.neutral,
                ),
              ),
              AdminColumn(
                '',
                flex: .8,
                cell: (_, r) => r.active
                    ? MfLink('Remove', onTap: () => remove(r))
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Licensing register ──────────────────────────────────────────────────────

/// WEB / Admin / Assessments / Licensing register — questionnaires, media,
/// software and models, with our reading of each licence.
class LicensingRegisterTab extends ConsumerWidget {
  const LicensingRegisterTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(licensingRegisterProvider);
    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(licensingRegisterProvider),
        ),
      ],
      children: [
        AdminAsync<LicensingRegister>(
          value: value,
          onRetry: () => ref.invalidate(licensingRegisterProvider),
          data: (r) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfBanner(
                icon: Symbols.gavel,
                tone: MfTone.warn,
                title: 'Not legal advice',
                body: r.note,
              ),
              const SizedBox(height: 24),
              _RegisterSection('Questionnaires', r.instruments, [
                'Commercial use',
                'Terms',
              ]),
              const SizedBox(height: 24),
              _RegisterSection('Media', r.media, [
                'Source',
                'Licence',
                'Use',
                'Confirmed by',
              ]),
              const SizedBox(height: 24),
              _RegisterSection('Software', r.software, ['Licence']),
              const SizedBox(height: 24),
              _RegisterSection('Models', r.models, ['Licence']),
            ],
          ),
        ),
      ],
    );
  }
}

class _RegisterSection extends StatelessWidget {
  const _RegisterSection(this.title, this.rows, this.headers);
  final String title;
  final List<RegisterRow> rows;
  final List<String> headers;

  @override
  Widget build(BuildContext context) {
    return AdminCard(
      title: title,
      subtitle: '${rows.length} entries',
      child: AdminTable<RegisterRow>(
        flat: true,
        semanticLabel: '$title licences',
        rows: rows,
        minWidth: 640,
        rowLabel: (r) => '${r.title}, ${r.status.label}',
        emptyTitle: 'Nothing recorded',
        emptyBody: 'Entries appear here as they are added.',
        columns: [
          AdminColumn(
            'Name',
            flex: 1.8,
            cell: (_, r) => AdminCellStack(r.title, r.subtitle),
          ),
          for (var i = 0; i < headers.length; i++)
            AdminColumn(
              headers[i],
              flex: headers[i] == 'Terms' ? 3 : 1.4,
              cell: (_, r) => i < r.cells.length
                  ? AdminCellText(
                      r.cells[i].isEmpty ? '—' : humaniseKey(r.cells[i]),
                      muted: true,
                    )
                  : const SizedBox.shrink(),
            ),
          AdminColumn(
            'Status',
            flex: 1.4,
            cell: (_, r) => AdminBadge(
              humaniseKey(r.status.label),
              tone: r.status.ok ? MfTone.ok : MfTone.warn,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Analytics ───────────────────────────────────────────────────────────────

/// WEB / Admin / Assessments / Analytics — counts only: completion, where
/// people stop, why steps were skipped or unavailable, quality and
/// processing.
class AssessmentAnalyticsTab extends ConsumerWidget {
  const AssessmentAnalyticsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final days = ref.watch(assessmentAnalyticsDaysProvider);
    final value = ref.watch(assessmentAnalyticsProvider);
    return AdminTabBody(
      actions: [
        AdminSelect<int>(
          label: 'Period',
          value: days,
          width: 160,
          options: const [30, 90],
          labelOf: (d) => 'Last $d days',
          onChanged: ref.read(assessmentAnalyticsDaysProvider.notifier).set,
        ),
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(assessmentAnalyticsProvider),
        ),
      ],
      children: [
        AdminAsync<AssessmentAnalytics>(
          value: value,
          onRetry: () => ref.invalidate(assessmentAnalyticsProvider),
          data: (a) => _AnalyticsBody(a),
        ),
      ],
    );
  }
}

class _AnalyticsBody extends StatelessWidget {
  const _AnalyticsBody(this.a);
  final AssessmentAnalytics a;

  @override
  Widget build(BuildContext context) {
    final total = a.runsByState.values.fold<int>(0, (s, v) => s + v);
    final lowQ = a.lowQualityByKind.values.fold<int>(0, (s, v) => s + v);
    final rate = a.completionRate;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfAutoGrid(
          minItemWidth: 200,
          gap: 16,
          children: [
            AdminKpi(
              label: 'Assessments started or set up',
              value: '$total',
              icon: Symbols.assignment,
            ),
            AdminKpi(
              label: 'Completion rate',
              value: rate == null ? '—' : '${(rate * 100).round()}%',
              icon: Symbols.task_alt,
              tone: MfTone.ok,
              note: 'Of those that were started',
            ),
            AdminKpi(
              label: 'Paused or in progress',
              value: '${a.openRuns}',
              icon: Symbols.pause_circle,
              tone: MfTone.info,
            ),
            AdminKpi(
              label: 'Steps with low data quality',
              value: '$lowQ',
              icon: Symbols.signal_cellular_alt,
              tone: MfTone.cyan,
            ),
          ],
        ),
        const SizedBox(height: 24),
        AdminTwoUp(
          left: _Counts('Assessments by state', a.runsByState),
          right: _Counts('Why steps were skipped or unavailable', a.reasons),
        ),
        const SizedBox(height: 24),
        AdminCard(
          title: 'Steps by kind',
          subtitle: 'How each kind of step ended',
          child: AdminTable<MapEntry<String, Map<String, int>>>(
            flat: true,
            semanticLabel: 'Steps by kind',
            rows: a.tasksByKind.entries.toList(),
            minWidth: 640,
            rowLabel: (e) => humaniseKey(e.key),
            emptyTitle: 'No steps yet',
            emptyBody: 'Counts appear once assessments are taken.',
            columns: [
              AdminColumn(
                'Kind',
                flex: 1.8,
                cell: (_, e) => AdminCellText(humaniseKey(e.key)),
              ),
              for (final s in const [
                'completed',
                'skipped',
                'unavailable',
                'failed',
              ])
                AdminColumn(
                  humaniseKey(s),
                  cell: (_, e) =>
                      AdminCellText('${e.value[s] ?? 0}', tabular: true),
                ),
              AdminColumn(
                'Low quality',
                cell: (_, e) => AdminCellText(
                  '${a.lowQualityByKind[e.key] ?? 0}',
                  tabular: true,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AdminTwoUp(
          left: _Counts('Devices', a.deviceClasses),
          right: AdminCard(
            title: 'Background processing',
            subtitle: 'Recording analysis and report wording',
            child: a.jobs.isEmpty
                ? Text(
                    'No jobs in this period.',
                    style: context.type.bodySmall.copyWith(
                      color: context.mf.tx2,
                    ),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final j in a.jobs)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  humaniseKey(j.kind),
                                  style: context.type.bodySmall,
                                ),
                              ),
                              AdminBadge(
                                humaniseKey(j.status),
                                tone: assessmentStatusTone(j.status),
                              ),
                              const SizedBox(width: 12),
                              SizedBox(
                                width: 120,
                                child: Text(
                                  '${j.count}'
                                  '${j.avgSeconds == null ? '' : ' · ${j.avgSeconds!.toStringAsFixed(0)} s avg'}',
                                  textAlign: TextAlign.end,
                                  style: context.type.bodySmall.tabular,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 16),
        const AdminFootnote(
          'Counts only: no answers, recordings or names are shown here.',
          icon: Symbols.visibility_off,
        ),
      ],
    );
  }
}

/// A card of labelled counts with calm proportion bars.
class _Counts extends StatelessWidget {
  const _Counts(this.title, this.counts);
  final String title;
  final Map<String, int> counts;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final c = context.mf;
    final entries = counts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final max = entries.isEmpty ? 1 : entries.first.value.clamp(1, 1 << 30);
    return AdminCard(
      title: title,
      child: entries.isEmpty
          ? Text('Nothing yet.', style: t.bodySmall.copyWith(color: c.tx2))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final e in entries)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                humaniseKey(e.key.isEmpty ? 'unknown' : e.key),
                                style: t.bodySmall,
                              ),
                            ),
                            Text('${e.value}', style: t.bodySmall.tabular),
                          ],
                        ),
                        const SizedBox(height: 4),
                        MfProgressBar(value: e.value / max, animate: false),
                      ],
                    ),
                  ),
              ],
            ),
    );
  }
}
