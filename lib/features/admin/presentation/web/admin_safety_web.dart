import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Safety Events — escalation quality review. Each event shows
/// its trigger category, the guidance shown, every handoff attempt and the
/// outcome. The conversation or note body is never available here.
class AdminSafetyWeb extends ConsumerWidget {
  const AdminSafetyWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(safetyEventsProvider);
    final all = value.value ?? const <SafetyEvent>[];
    final rows = ref.watch(visibleSafetyProvider);
    final filter = ref.watch(safetyFilterProvider);
    final selected = ref.watch(safetySelectedProvider);

    void open(SafetyEvent e, bool split) {
      ref.read(safetySelectedProvider.notifier).set(e.id);
      if (!split) {
        showAdminDetail(
          context,
          title: e.ref,
          builder: (_) => const SafetyPanel(bare: true),
        );
      }
    }

    return AdminPage(
      title: 'Safety events',
      subtitle:
          'Review how each escalation was handled. You see what was '
          'shown and what happened next, never what was said.',
      actions: [
        MfButton.secondary(
          label: 'Refresh',
          icon: Symbols.refresh,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(safetyEventsProvider),
        ),
      ],
      children: [
        AdminFilterBar(
          filters: [
            for (final s in SafetyReview.values)
              AdminFilter(
                s.label,
                count: all.where((e) => e.review == s).length,
                selected: filter == s,
                onTap: () => ref.read(safetyFilterProvider.notifier).set(s),
              ),
            AdminFilter(
              'All',
              count: all.length,
              selected: filter == null,
              onTap: () => ref.read(safetyFilterProvider.notifier).set(null),
            ),
          ],
        ),
        AdminAsync<Object>(
          value: value,
          onRetry: () => ref.invalidate(safetyEventsProvider),
          data: (_) => AdminSplit(
            panel: const SafetyPanel(),
            breakpoint: 960,
            main: (context, split) => AdminTable<SafetyEvent>(
              semanticLabel: 'Safety events',
              rows: rows,
              idOf: (e) => e.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 720,
              onTap: (e) => open(e, split),
              rowLabel: (e) =>
                  '${e.ref}, ${e.when}, tier ${e.tier}, ${e.trigger}, '
                  '${e.statusLabel}',
              emptyTitle: 'Nothing waiting',
              emptyBody: 'Every safety event in this view has been reviewed.',
              footer: 'Showing ${rows.length} of ${all.length} recent events',
              columns: [
                AdminColumn(
                  'Event',
                  flex: 1.1,
                  cell: (_, e) => AdminCellStack(e.ref, e.when),
                ),
                AdminColumn(
                  'Trigger',
                  flex: 2.2,
                  cell: (_, e) => AdminCellStack(e.trigger, e.sourceLabel),
                ),
                AdminColumn(
                  'Tier',
                  flex: .8,
                  cell: (_, e) => _TierBadge(tier: e.tier),
                ),
                AdminColumn(
                  'Handoff',
                  flex: 1.4,
                  cell: (_, e) => AdminCellText(
                    e.handoffs.isEmpty
                        ? 'None recorded'
                        : adminHumanise(e.handoffs.last.to),
                    muted: true,
                  ),
                ),
                AdminColumn(
                  'Review',
                  flex: 1.1,
                  cell: (_, e) =>
                      AdminBadge(e.statusLabel, tone: e.review.tone),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TierBadge extends StatelessWidget {
  const _TierBadge({required this.tier});
  final int tier;

  @override
  Widget build(BuildContext context) => AdminBadge(
    'Tier $tier',
    tone: switch (tier) {
      1 => MfTone.warn,
      2 => MfTone.info,
      _ => MfTone.neutral,
    },
  );
}

class SafetyPanel extends ConsumerWidget {
  const SafetyPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final all = ref.watch(visibleSafetyProvider);
    final id = ref.watch(safetySelectedProvider);
    final e =
        (ref.watch(safetyEventsProvider).value ?? const <SafetyEvent>[])
            .where((x) => x.id == id)
            .firstOrNull ??
        all.firstOrNull;
    if (e == null) {
      return AdminPanel(
        bare: bare,
        label: 'Safety event review',
        children: const [
          MfEmptyState(
            icon: Symbols.task_alt,
            title: 'Nothing selected',
            body: 'Choose an event to review how it was handled.',
            dashed: false,
            tone: MfTone.ok,
          ),
        ],
      );
    }
    final closed = e.review == SafetyReview.closed;
    final reasons = ref.watch(adminReasonsProvider).value;
    final actions = ref.read(adminActionsProvider);

    Future<void> close(String status) async {
      final outcome = await askAdminReason(
        context,
        ref,
        pick: (r) => r.safety,
        title: status == 'handed_off'
            ? 'Record ${e.ref} as handed off'
            : 'Close the review of ${e.ref}',
        body:
            'Choose what happened. Only the category is stored, never a '
            'note about the person.',
        confirm: status == 'handed_off' ? 'Handed off' : 'Mark reviewed',
      );
      if (outcome == null || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.reviewSafety(e.id, status: status, outcome: outcome),
        done: '${e.ref} closed. Recorded in the audit log.',
      );
    }

    return AdminPanel(
      bare: bare,
      label: 'Safety event review',
      children: [
        AdminPanelHeader(
          eyebrow: '${e.ref} · ${adminDateTime(e.at)}',
          title: e.trigger,
          badge: MfBadge(e.statusLabel, tone: e.review.tone),
          subtitle: e.sourceLabel,
        ),
        const AdminSoftBox(
          child: AdminFootnote(
            'Conversation content is not visible to administrators. Only the '
            'trigger category, what was shown and what happened next are '
            'recorded.',
            icon: Symbols.visibility_off,
          ),
        ),
        AdminFacts([
          ('Tier', 'Tier ${e.tier}'),
          ('Guidance shown', e.guidance),
          if (e.outcome != null)
            (
              'Outcome',
              reasons?.label(reasons.safety, e.outcome) ??
                  adminHumanise(e.outcome!),
            ),
          if (e.reviewer != null) ('Reviewer', e.reviewer!),
          if (e.reviewedAt != null) ('Reviewed', adminDateTime(e.reviewedAt)),
        ], labelWidth: 108),
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const AdminLabel('Handoff attempts'),
            const SizedBox(height: 10),
            if (e.handoffs.isEmpty)
              Text(
                'The person did not record contacting anyone.',
                style: t.bodySmall.copyWith(color: c.tx2),
              )
            else
              AdminTimeline(
                steps: [
                  for (final h in e.handoffs)
                    (
                      adminDateTime(h.at),
                      'Contacted ${adminHumanise(h.to).toLowerCase()}',
                      'Recorded by the person',
                      true,
                    ),
                ],
              ),
          ],
        ),
        const MfDivider(),
        if (closed)
          MfBanner(
            icon: Symbols.task_alt,
            tone: MfTone.ok,
            title: 'Reviewed by ${e.reviewer ?? 'an administrator'}',
            body: e.outcome == null
                ? 'Closed.'
                : reasons?.label(reasons.safety, e.outcome) ??
                      adminHumanise(e.outcome!),
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfButton(
                label: 'Mark reviewed',
                expand: true,
                onPressed: () => close('reviewed'),
              ),
              const SizedBox(height: 8),
              MfButton.secondary(
                label: 'Record a handoff',
                expand: true,
                onPressed: () => close('handed_off'),
              ),
              if (e.review == SafetyReview.needsReview) ...[
                const SizedBox(height: 8),
                MfButton.ghost(
                  label: 'Start review',
                  expand: true,
                  onPressed: () => runAdminAction(
                    context,
                    () => actions.reviewSafety(e.id, status: 'in_review'),
                    done: '${e.ref} is now in review.',
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                'Outcomes feed the monthly escalation quality report as '
                'counts only.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
      ],
    );
  }
}
