import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../../data/assessment_admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';
import '../shared/assessment_admin_parts.dart';
import 'assessment_media_tabs.dart';
import 'assessment_more_tabs.dart';
import 'assessment_pathways_tab.dart';

/// WEB / Admin / Assessments — tabs for the check registry (each check's
/// release status), pathways, the media library, collections, reviewers,
/// the licensing register and analytics. Instruments: release status (licence, approved wording, clinical sign-off).
/// The registry lives in code and is versioned there: every result records
/// the instrument and scoring version that produced it, so nothing is
/// edited here. See docs/ASSESSMENT_RELEASE.md.
class AdminInstrumentsWeb extends ConsumerWidget {
  const AdminInstrumentsWeb({super.key});

  static const _tabs = [
    'Instruments',
    'Pathways',
    'Media library',
    'Collections',
    'Reviewers',
    'Licensing register',
    'Analytics',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(assessmentTabProvider);
    return AdminPage(
      title: 'Assessments',
      subtitle:
          'Checks and pathways, their clinical sign-off, the stimulus '
          'library and its licences, and how assessments are going.',
      children: [
        MfUnderlineTabs(
          labels: _tabs,
          index: tab,
          onChanged: ref.read(assessmentTabProvider.notifier).set,
        ),
        switch (tab) {
          0 => const InstrumentsTab(),
          1 => const PathwaysTab(),
          2 => const MediaLibraryTab(),
          3 => const CollectionsTab(),
          4 => const ReviewersTab(),
          5 => const LicensingRegisterTab(),
          _ => const AssessmentAnalyticsTab(),
        },
      ],
    );
  }
}

/// The check registry and each check's release status.
class InstrumentsTab extends ConsumerWidget {
  const InstrumentsTab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(instrumentsProvider);
    final all = value.value?.items ?? const <AdminInstrument>[];
    final rows = ref.watch(visibleInstrumentsProvider);
    final filter = ref.watch(instrumentFilterProvider);
    final selected = ref.watch(instrumentSelectedProvider);

    void open(AdminInstrument i, bool split) {
      ref.read(instrumentSelectedProvider.notifier).set(i.id);
      if (!split) {
        showAdminDetail(
          context,
          title: i.code,
          builder: (_) => const InstrumentPanel(bare: true),
        );
      }
    }

    return AdminTabBody(
      actions: [
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(instrumentsProvider),
        ),
      ],
      children: [
        if (value.value case final reg?)
          MfBanner(
            icon: reg.gateEnabled ? Symbols.verified_user : Symbols.info,
            tone: reg.gateEnabled ? MfTone.ok : MfTone.info,
            title: reg.gateEnabled
                ? 'Release gate on: only cleared checks are offered'
                : 'Release gate off: every check is offered (not production)',
            body:
                'A check is offered in production only when its licence is '
                'cleared, its approved wording is loaded and its thresholds '
                'have clinical sign-off. Members see neutral band names, '
                'never a diagnosis.',
          ),
        AdminFilterBar(
          filters: [
            AdminFilter(
              'All',
              count: all.length,
              selected: filter == null,
              onTap: () =>
                  ref.read(instrumentFilterProvider.notifier).set(null),
            ),
            for (final f in InstrumentFilter.values)
              AdminFilter(
                f.label,
                count: all.where(f.matches).length,
                selected: filter == f,
                onTap: () => ref.read(instrumentFilterProvider.notifier).set(f),
              ),
          ],
        ),
        AdminAsync<InstrumentRegistry>(
          value: value,
          onRetry: () => ref.invalidate(instrumentsProvider),
          data: (_) => AdminSplit(
            panel: const InstrumentPanel(),
            breakpoint: 980,
            main: (context, split) => AdminTable<AdminInstrument>(
              semanticLabel: 'Instrument registry',
              rows: rows,
              idOf: (i) => i.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 760,
              onTap: (i) => open(i, split),
              rowLabel: (i) =>
                  '${i.code} ${i.title}, version ${i.version}, scoring '
                  '${i.scoringVersion}, ${i.offered ? 'offered' : 'not offered'}',
              emptyTitle: all.isEmpty
                  ? 'No checks in the registry'
                  : 'Nothing matches this filter',
              emptyBody: all.isEmpty
                  ? 'Checks are defined in the assessment registry.'
                  : 'Try another filter.',
              footer: 'Showing ${rows.length} of ${all.length} checks',
              columns: [
                AdminColumn(
                  'Check',
                  flex: 2,
                  cell: (_, i) => AdminCellStack(i.code, i.title),
                ),
                AdminColumn(
                  'Version',
                  flex: .8,
                  cell: (_, i) => AdminCellText(i.version, tabular: true),
                ),
                AdminColumn(
                  'Scoring',
                  flex: .8,
                  cell: (_, i) => AdminCellText(i.scoringVersion, mono: true),
                ),
                AdminColumn(
                  'Licence',
                  flex: 1.1,
                  cell: (_, i) => AdminBadge(
                    i.licenceCleared ? 'Cleared' : 'Not cleared',
                    tone: i.licenceCleared ? MfTone.ok : MfTone.warn,
                  ),
                ),
                AdminColumn(
                  'Sign-off',
                  flex: 1.1,
                  cell: (_, i) => AdminBadge(
                    i.approved ? 'Approved' : 'Pending',
                    tone: i.approved ? MfTone.ok : MfTone.info,
                  ),
                ),
                AdminColumn(
                  'Members',
                  flex: 1,
                  cell: (_, i) => AdminBadge(
                    i.offered ? 'Offered' : 'Hidden',
                    tone: i.offered ? MfTone.ok : MfTone.neutral,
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

class InstrumentPanel extends ConsumerWidget {
  const InstrumentPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final all = ref.watch(instrumentsProvider).value?.items ?? const [];
    if (all.isEmpty) {
      return AdminPanel(
        bare: bare,
        label: 'Instrument details',
        children: const [
          MfEmptyState(
            icon: Symbols.checklist,
            title: 'No check selected',
            body: 'Choose a check to see its release status.',
          ),
        ],
      );
    }
    final id = ref.watch(instrumentSelectedProvider);
    final i = all.firstWhere((x) => x.id == id, orElse: () => all.first);

    return AdminPanel(
      bare: bare,
      label: 'Instrument details',
      children: [
        AdminPanelHeader(
          eyebrow: '${i.code} · version ${i.version}',
          title: i.title,
          badge: MfBadge(
            i.offered ? 'Offered' : 'Hidden from members',
            tone: i.offered ? MfTone.ok : MfTone.neutral,
          ),
          subtitle:
              '${i.questionCount} questions · about ${i.minutes} min · '
              '${adminHumanise(i.area)}',
        ),
        AdminFacts([
          ('Scoring rules', i.scoringVersion),
          ('Interpretation', i.interpretationVersion),
          ('Original language', i.language),
          (
            'Approved wording',
            i.wordingLanguages.isEmpty
                ? (i.licensed ? 'Not loaded' : 'Our own wording')
                : i.wordingLanguages.join(', '),
          ),
          ('Availability', i.locked ? 'After a first consultation' : 'Open'),
        ], labelWidth: 130),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AdminLabel(
                'Licence',
                trailing: MfBadge(
                  i.licenceCleared ? 'Cleared' : 'Not cleared',
                  tone: i.licenceCleared ? MfTone.ok : MfTone.warn,
                ),
              ),
              const SizedBox(height: 8),
              Text(i.licenceHolder, style: t.bodySmall.w6),
              const SizedBox(height: 4),
              Text(i.licenceTerms, style: t.caption.copyWith(color: c.tx2)),
              if (i.licenceReference.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  'Reference: ${i.licenceReference}',
                  style: t.caption.copyWith(color: c.tx2),
                ),
              ],
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdminLabel('Release status'),
            const SizedBox(height: 8),
            if (i.ready)
              Row(
                children: [
                  MfIcon(Symbols.check_circle, size: 18, color: c.okt),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Cleared for release.', style: t.bodySmall),
                  ),
                ],
              )
            else
              for (final b in i.blockers)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      MfIcon(Symbols.pending, size: 18, color: c.warnt),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          instrumentBlockerLabel(b),
                          style: t.bodySmall,
                        ),
                      ),
                    ],
                  ),
                ),
          ],
        ),
        const AdminFootnote(
          'Licences, approved wording and clinical sign-off are recorded in '
          'the registry and released with the app, so every result keeps the '
          'version that produced it.',
          icon: Symbols.lock,
        ),
      ],
    );
  }
}
