import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_admin_api.dart';
import '../../data/assessment_admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';
import '../shared/assessment_admin_parts.dart';

/// WEB / Admin / Assessments / Pathways — versioned blueprints. A version is
/// drafted, approved by a named clinical reviewer, then published; published
/// versions never change (a change is a new version).
class PathwaysTab extends ConsumerWidget {
  const PathwaysTab({super.key});

  static const _statuses = ['draft', 'published', 'retired'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminPathwaysProvider);
    final all = value.value?.items ?? const <AdminPathway>[];
    final rows = ref.watch(visiblePathwaysProvider);
    final filter = ref.watch(pathwayStatusFilterProvider);
    final selected = ref.watch(pathwaySelectedProvider);

    void open(AdminPathway p, bool split) {
      ref.read(pathwaySelectedProvider.notifier).set(p.rowId);
      if (!split) {
        showAdminDetail(
          context,
          title: '${p.name} · v${p.version}',
          builder: (_) => const PathwayPanel(bare: true),
        );
      }
    }

    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'New version',
          icon: Symbols.add,
          size: MfButtonSize.dense,
          onPressed: () => _newVersion(context, ref),
        ),
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(adminPathwaysProvider),
        ),
      ],
      children: [
        if (value.value case final list?)
          MfBanner(
            icon: list.gateEnabled ? Symbols.verified_user : Symbols.info,
            tone: list.gateEnabled ? MfTone.ok : MfTone.info,
            title: list.gateEnabled
                ? 'Release gate on: members see published versions only'
                : 'Release gate off: drafts are offered too (not production)',
            body:
                'Publishing needs a clinical reviewer’s approval of that exact '
                'version. Durations are product targets, to be checked in '
                'pilot testing.',
          ),
        AdminFilterBar(
          filters: [
            AdminFilter(
              'All',
              count: all.length,
              selected: filter == null,
              onTap: () =>
                  ref.read(pathwayStatusFilterProvider.notifier).set(null),
            ),
            for (final s in _statuses)
              AdminFilter(
                humaniseKey(s),
                count: all.where((p) => p.status == s).length,
                selected: filter == s,
                onTap: () =>
                    ref.read(pathwayStatusFilterProvider.notifier).set(s),
              ),
          ],
        ),
        AdminAsync<PathwayList>(
          value: value,
          onRetry: () => ref.invalidate(adminPathwaysProvider),
          data: (_) => AdminSplit(
            panel: const PathwayPanel(),
            breakpoint: 1020,
            main: (context, split) => AdminTable<AdminPathway>(
              semanticLabel: 'Assessment pathways',
              rows: rows,
              idOf: (p) => p.rowId,
              selectedId: selected ?? rows.firstOrNull?.rowId,
              minWidth: 760,
              onTap: (p) => open(p, split),
              rowLabel: (p) =>
                  '${p.name}, version ${p.version}, ${p.status}, '
                  '${p.approved ? 'clinically approved' : 'awaiting approval'}',
              emptyTitle: all.isEmpty
                  ? 'No pathways yet'
                  : 'Nothing matches this filter',
              emptyBody: all.isEmpty
                  ? 'Built-in pathways appear when the API starts.'
                  : 'Try another filter.',
              footer: 'Showing ${rows.length} of ${all.length} versions',
              columns: [
                AdminColumn(
                  'Pathway',
                  flex: 2.2,
                  cell: (_, p) => AdminCellStack(p.name, p.id),
                ),
                AdminColumn(
                  'Version',
                  flex: .7,
                  cell: (_, p) => AdminCellText(p.version, tabular: true),
                ),
                AdminColumn(
                  'Status',
                  flex: 1,
                  cell: (_, p) => AdminBadge(
                    humaniseKey(p.status),
                    tone: assessmentStatusTone(p.status),
                  ),
                ),
                AdminColumn(
                  'Clinical',
                  flex: 1.1,
                  cell: (_, p) => AdminBadge(
                    p.approved ? 'Approved' : 'Pending',
                    tone: p.approved ? MfTone.ok : MfTone.info,
                  ),
                ),
                AdminColumn(
                  'Minutes',
                  flex: 1.3,
                  cell: (_, p) => AdminCellText(_minutes(p), muted: true),
                ),
                AdminColumn(
                  'Access',
                  flex: .8,
                  cell: (_, p) => AdminCellText(
                    p.access == 'pro' ? 'Pro' : 'Free',
                    muted: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

String _minutes(AdminPathway p) => p.minutes.entries
    .map((e) => '${humaniseKey(e.key)} ${_num(e.value)}')
    .join(' · ');

String _num(double v) =>
    v == v.roundToDouble() ? v.toInt().toString() : v.toStringAsFixed(1);

Future<void> _newVersion(
  BuildContext context,
  WidgetRef ref, [
  AdminPathway? from,
]) async {
  final ctrl = TextEditingController(
    text: from == null
        ? ''
        : const JsonEncoder.withIndent('  ').convert(from.blueprint),
  );
  final ok = await showAdminForm(
    context,
    title: from == null ? 'New pathway version' : 'New version of ${from.name}',
    intro:
        'Paste the blueprint JSON. It is checked on the server and saved as '
        'a draft. Give it a version number that does not exist yet; a '
        'clinical reviewer then approves it before it can be published.',
    maxWidth: 720,
    confirm: 'Save draft',
    body: MfTextField(
      label: 'Blueprint JSON',
      controller: ctrl,
      maxLines: 18,
      minLines: 10,
      keyboardType: TextInputType.multiline,
    ),
    onConfirm: () async {
      Object? decoded;
      try {
        decoded = jsonDecode(ctrl.text);
      } on FormatException {
        throw const FormatException('This is not valid JSON.');
      }
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('The blueprint must be a JSON object.');
      }
      final row = await ref
          .read(assessmentAdminApiProvider)
          .newPathwayVersion(decoded);
      ref.read(pathwaySelectedProvider.notifier).set(row.rowId);
    },
  );
  ctrl.dispose();
  if (ok) {
    ref.invalidate(adminPathwaysProvider);
    if (context.mounted) showMfToast(context, 'Draft saved');
  }
}

class PathwayPanel extends ConsumerWidget {
  const PathwayPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.type;
    final all = ref.watch(adminPathwaysProvider).value?.items ?? const [];
    if (all.isEmpty) {
      return AdminPanel(
        bare: bare,
        label: 'Pathway details',
        children: const [
          MfEmptyState(
            icon: Symbols.route,
            title: 'No pathway selected',
            body: 'Choose a version to see its blueprint and sign-off.',
          ),
        ],
      );
    }
    final id = ref.watch(pathwaySelectedProvider);
    final p = all.firstWhere((x) => x.rowId == id, orElse: () => all.first);
    final api = ref.read(assessmentAdminApiProvider);

    Future<void> approve() async {
      final notes = TextEditingController();
      final ok = await showAdminForm(
        context,
        title: 'Approve ${p.name} v${p.version}',
        intro:
            'Your name and qualification are recorded with this exact '
            'version. Approve only after reviewing the protocol, the '
            'questionnaires used and every rule.',
        confirm: 'Approve',
        body: MfTextField(
          label: 'Review notes (optional)',
          controller: notes,
          maxLines: 4,
          minLines: 2,
        ),
        onConfirm: () => api.approvePathway(p.rowId, notes.text.trim()),
      );
      notes.dispose();
      if (ok) {
        ref.invalidate(adminPathwaysProvider);
        if (context.mounted) showMfToast(context, 'Clinical approval recorded');
      }
    }

    Future<void> confirm(
      String title,
      String body,
      String label,
      Future<void> Function() f,
      String done,
    ) async {
      final ok = await showAdminForm(
        context,
        title: title,
        intro: body,
        confirm: label,
        body: const SizedBox.shrink(),
        onConfirm: f,
      );
      if (ok) {
        ref.invalidate(adminPathwaysProvider);
        if (context.mounted) showMfToast(context, done);
      }
    }

    final draft = p.status == 'draft';
    return AdminPanel(
      bare: bare,
      label: 'Pathway details',
      children: [
        AdminPanelHeader(
          eyebrow: '${p.id} · version ${p.version}',
          title: p.name,
          badge: MfBadge(
            humaniseKey(p.status),
            tone: assessmentStatusTone(p.status),
          ),
          subtitle:
              '${p.taskCount} tasks · ${p.ruleCount} rules · '
              '${p.access == 'pro' ? 'Pro' : 'Free'} · ${p.origin}',
        ),
        AdminFacts([
          ('Minutes', _minutes(p)),
          ('Clinical approval', p.approvedBy ?? 'Not yet'),
          ('Approved on', shortDate(p.approvedAt)),
          ('Published on', shortDate(p.publishedAt)),
          (
            'Checksum',
            p.checksum.length > 12 ? p.checksum.substring(0, 12) : p.checksum,
          ),
        ], labelWidth: 130),
        if (p.clinicalNotes.isNotEmpty)
          AdminSoftBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const AdminLabel('Review notes'),
                const SizedBox(height: 6),
                Text(p.clinicalNotes, style: t.bodySmall),
              ],
            ),
          ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdminLabel('Questionnaires'),
            const SizedBox(height: 8),
            AdminBlockers(
              p.instrumentBlockers,
              ready: 'Every questionnaire in it is released.',
            ),
          ],
        ),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (draft)
              MfButton(
                label: p.approved ? 'Approve again' : 'Approve',
                icon: Symbols.verified,
                size: MfButtonSize.dense,
                onPressed: approve,
              ),
            if (draft)
              MfButton.secondary(
                label: 'Publish',
                icon: Symbols.publish,
                size: MfButtonSize.dense,
                onPressed: () => confirm(
                  'Publish ${p.name} v${p.version}?',
                  'Members start new assessments on this version. The '
                      'version published now is retired; runs already '
                      'started keep their version.',
                  'Publish',
                  () => api.publishPathway(p.rowId),
                  'Published',
                ),
              ),
            if (p.status != 'retired')
              MfButton.secondary(
                label: 'Retire',
                icon: Symbols.archive,
                size: MfButtonSize.dense,
                onPressed: () => confirm(
                  'Retire ${p.name} v${p.version}?',
                  'No new runs start on it. Past results keep their '
                      'version and stay readable.',
                  'Retire',
                  () => api.retirePathway(p.rowId),
                  'Retired',
                ),
              ),
            MfButton.ghost(
              label: 'New version from this',
              icon: Symbols.content_copy,
              size: MfButtonSize.dense,
              onPressed: () => _newVersion(context, ref, p),
            ),
          ],
        ),
        AdminJsonView(p.blueprint),
        const AdminFootnote(
          'Only a named clinical reviewer can approve; only an administrator '
          'can publish. Every step is in the audit log.',
          icon: Symbols.history,
        ),
      ],
    );
  }
}
