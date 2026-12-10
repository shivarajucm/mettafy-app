import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Wellness Library — the activity catalogue with the safety
/// metadata the recommender relies on: contraindications, alternatives,
/// stop instructions and "made me feel worse" feedback.
class AdminWellnessWeb extends ConsumerWidget {
  const AdminWellnessWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(contentItemsProvider);
    final all = value.value?.items ?? const <ContentItem>[];
    final categories = {for (final w in all) w.category}.toList()..sort();
    final rows = ref.watch(visibleWellnessProvider);
    final cat = ref.watch(wellnessCategoryProvider);
    final selected = ref.watch(wellnessSelectedProvider);
    final flagged = all.where((w) => !_complete(w)).length;

    void open(ContentItem w, bool split) {
      ref.read(wellnessSelectedProvider.notifier).set(w.id);
      if (!split) {
        showAdminDetail(
          context,
          title: 'Activity',
          builder: (_) => const WellnessPanel(bare: true),
        );
      }
    }

    return AdminPage(
      title: 'Wellness library',
      subtitle:
          'Activities members are offered. Gentle, low-risk options are '
          'the default, and each one has a safer alternative.',
      actions: [
        MfButton.secondary(
          label: 'Review queue',
          icon: Symbols.fact_check,
          size: MfButtonSize.dense,
          onPressed: () => context.go(Routes.adminContent),
        ),
      ],
      children: [
        if (flagged > 0)
          MfBanner(
            icon: Symbols.rule,
            tone: MfTone.warn,
            title:
                '$flagged ${flagged == 1 ? 'activity is' : 'activities are'} '
                'missing safety metadata',
            body:
                'Add stop instructions, captions and a safer alternative '
                'through the content review before the next version.',
          ),
        AdminFilterBar(
          filters: [
            AdminFilter(
              'All',
              count: all.length,
              selected: cat == null,
              onTap: () =>
                  ref.read(wellnessCategoryProvider.notifier).set(null),
            ),
            for (final c in categories)
              AdminFilter(
                adminHumanise(c),
                count: all.where((w) => w.category == c).length,
                selected: cat == c,
                onTap: () => ref.read(wellnessCategoryProvider.notifier).set(c),
              ),
          ],
          trailing: [
            AdminSearch(
              hint: 'Search activities',
              width: 220,
              onChanged: ref.read(wellnessQueryProvider.notifier).set,
            ),
          ],
        ),
        AdminAsync<Object>(
          value: value,
          onRetry: () => ref.invalidate(contentItemsProvider),
          data: (_) => AdminSplit(
            panel: const WellnessPanel(),
            main: (context, split) => AdminTable<ContentItem>(
              semanticLabel: 'Activity catalogue',
              rows: rows,
              idOf: (w) => w.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 760,
              onTap: (w) => open(w, split),
              rowLabel: (w) =>
                  '${w.title}, ${w.categoryLabel}, ${w.minutes} minutes, '
                  '${w.intensity}, ${w.status.label}',
              footer: 'Showing ${rows.length} of ${all.length} activities',
              columns: [
                AdminColumn(
                  'Activity',
                  flex: 2,
                  cell: (_, w) => AdminCellStack(
                    w.title,
                    '${w.categoryLabel} · ${w.format} · ${w.minutes} min',
                  ),
                ),
                AdminColumn(
                  'Intensity',
                  flex: .9,
                  cell: (_, w) => AdminCellText(w.intensity, muted: true),
                ),
                AdminColumn(
                  'Contraindications',
                  flex: 1.6,
                  cell: (_, w) => AdminCellText(
                    w.contraindications.isEmpty
                        ? 'None listed'
                        : w.contraindications.join(', '),
                    muted: w.contraindications.isEmpty,
                  ),
                ),
                AdminColumn(
                  'Alternatives',
                  flex: 1.2,
                  cell: (_, w) => w.alternatives.isEmpty
                      ? const AdminBadge('Missing', tone: MfTone.warn)
                      : AdminCellText('${w.alternatives.length} offered'),
                ),
                AdminColumn(
                  'Status',
                  flex: 1.4,
                  cell: (_, w) =>
                      AdminBadge(w.status.label, tone: w.status.tone),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

bool _complete(ContentItem w) =>
    w.stopInstructions && w.captions && w.alternatives.isNotEmpty;

class WellnessPanel extends ConsumerWidget {
  const WellnessPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final all = ref.watch(visibleWellnessProvider);
    final id = ref.watch(wellnessSelectedProvider);
    final w = all.where((x) => x.id == id).firstOrNull ?? all.firstOrNull;
    if (w == null) {
      return AdminPanel(
        bare: bare,
        label: 'Activity details',
        children: const [
          MfEmptyState(
            icon: Symbols.self_improvement,
            title: 'No activity selected',
            body: 'Choose an activity to see its safety metadata.',
            dashed: false,
            tone: MfTone.neutral,
          ),
        ],
      );
    }
    final worseRate = w.feedbackTotal == 0
        ? 0.0
        : w.feedbackWorse / w.feedbackTotal;

    Widget check(String label, bool ok) => MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          children: [
            MfIcon(
              ok ? Symbols.check_circle : Symbols.error,
              size: 20,
              color: ok ? c.okt : c.warnt,
              fill: true,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: t.bodySmall)),
            Text(
              ok ? 'Present' : 'Missing',
              style: t.caption.copyWith(color: ok ? c.tx2 : c.warnt),
            ),
          ],
        ),
      ),
    );

    return AdminPanel(
      bare: bare,
      label: 'Activity details',
      children: [
        AdminPanelHeader(
          eyebrow: '${w.categoryLabel} · ${w.format} · ${w.minutes} min',
          title: w.title,
          badge: MfBadge(w.status.label, tone: w.status.tone),
          subtitle: '${w.intensity} · ${w.language} · version ${w.version}',
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdminLabel('Safety metadata'),
            const SizedBox(height: 4),
            check('Stop instructions', w.stopInstructions),
            check('Captions and transcript', w.captions),
            check('Safer alternative', w.alternatives.isNotEmpty),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdminLabel('Contraindications'),
            const SizedBox(height: 8),
            if (w.contraindications.isEmpty)
              Text('None listed', style: t.bodySmall.copyWith(color: c.tx2))
            else
              for (final x in w.contraindications)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: MfIcon(
                          Symbols.warning,
                          size: 16,
                          color: c.warnt,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(x, style: t.bodySmall)),
                    ],
                  ),
                ),
            const SizedBox(height: 12),
            const AdminLabel('Alternatives offered'),
            const SizedBox(height: 8),
            if (w.alternatives.isEmpty)
              Text(
                'None yet. Add a chair-based or eyes-open version.',
                style: t.bodySmall.copyWith(color: c.warnt),
              )
            else
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final x in w.alternatives)
                    MfBadge(x, tone: MfTone.primary, icon: Symbols.swap_horiz),
                ],
              ),
          ],
        ),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AdminLabel('Member feedback, 30 days'),
              const SizedBox(height: 6),
              Text(
                w.feedbackTotal == 0
                    ? 'No ratings in the last 30 days.'
                    : '${w.feedbackWorse} “uncomfortable” or “made me feel '
                          'worse” of ${w.feedbackTotal} ratings '
                          '(${(worseRate * 100).toStringAsFixed(1)}%).',
                style: t.bodySmall,
              ),
              const SizedBox(height: 4),
              Text(
                'Above 2% the activity is held back from recommendations and '
                'sent for review.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        MfButton.secondary(
          label: 'Open in content review',
          icon: Symbols.fact_check,
          size: MfButtonSize.dense,
          expand: true,
          onPressed: () {
            ref.read(contentSelectedProvider.notifier).set(w.id);
            ref.read(contentFilterProvider.notifier).set(null);
            context.go(Routes.adminContent);
          },
        ),
        AdminFacts([
          ('Instructor', w.instructor),
          ('Clinical reviewer', w.reviewer ?? 'Not approved yet'),
          ('Next review', adminDate(w.reviewDate)),
        ], labelWidth: 112),
      ],
    );
  }
}
