import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_status.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Overview — what needs a decision today: KPIs, the approval
/// queue across content, instruments and AI, safety events awaiting review
/// and system health.
class AdminOverviewWeb extends ConsumerWidget {
  const AdminOverviewWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(adminOverviewProvider);
    final today = DateFormat('EEEE d MMMM').format(DateTime.now());

    return AdminPage(
      title: 'Overview',
      subtitle:
          '$today. Decisions waiting on you, and how the platform is running.',
      actions: [
        MfButton.secondary(
          label: 'Audit logs',
          icon: Symbols.history,
          size: MfButtonSize.dense,
          onPressed: () => context.go(Routes.adminAudit),
        ),
        MfButton(
          label: 'Review approvals',
          icon: Symbols.fact_check,
          size: MfButtonSize.dense,
          onPressed: () => context.go(Routes.adminContent),
        ),
      ],
      children: [
        AdminAsync<AdminOverview>(
          value: value,
          onRetry: () => ref.invalidate(adminOverviewProvider),
          skeletonRows: 6,
          data: (o) => _OverviewBody(overview: o),
        ),
        const MfBanner(
          icon: Symbols.lock,
          tone: MfTone.neutral,
          title: 'Administrators govern, without reading charts',
          body:
              'You can see safety events and audit logs, never the body of a '
              'clinical note, a check-in or a conversation.',
        ),
      ],
    );
  }
}

class _OverviewBody extends ConsumerWidget {
  const _OverviewBody({required this.overview});
  final AdminOverview overview;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final o = overview;
    final approvals = o.queue;
    final toReview = o.safety;
    final healthy = o.health.where((s) => s.state == 'ok').length;
    final weeks = o.activeWeeks;
    final shown = weeks.where((w) => !w.$2.suppressed).length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfAutoGrid(
          minItemWidth: 220,
          gap: 16,
          children: [
            AdminKpi(
              label: 'Active members, last 30 days',
              value: '${o.count('active_30d')}',
              icon: Symbols.group,
              note:
                  '${o.count('active_7d')} in the last 7 days · '
                  '${o.count('members')} members',
              onTap: () => context.go(Routes.adminAnalytics),
            ),
            AdminKpi(
              label: 'Awaiting clinical approval',
              value:
                  '${o.count('content_in_review') + o.count('content_approved')}',
              icon: Symbols.fact_check,
              tone: MfTone.info,
              note:
                  '${o.count('content_approved')} approved, waiting to publish · '
                  '${o.count('content_draft')} drafts',
              onTap: () => context.go(Routes.adminContent),
            ),
            AdminKpi(
              label: 'Safety events to review',
              value: '${o.count('safety_open')}',
              icon: Symbols.health_and_safety,
              tone: MfTone.warn,
              note: toReview.isEmpty
                  ? 'Nothing waiting'
                  : 'Oldest waiting ${adminAgo(toReview.last.at)}',
              onTap: () => context.go(Routes.adminSafety),
            ),
            AdminKpi(
              label: 'Credential checks pending',
              value: '${o.count('professionals_pending')}',
              icon: Symbols.badge,
              tone: MfTone.coral,
              note:
                  '${o.count('professionals_verified')} verified · '
                  '${o.count('pending_deletions')} account deletions pending',
              onTap: () => context.go(Routes.adminProfessionals),
            ),
          ],
        ),
        const SizedBox(height: 24),
        AdminTwoUp(
          leftFlex: 3,
          rightFlex: 2,
          breakpoint: 980,
          left: AdminCard(
            title: 'Approval queue',
            subtitle:
                'Each item needs a named reviewer before it reaches members.',
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: AdminTable<ApprovalTask>(
              flat: true,
              semanticLabel: 'Approval queue',
              stackBelow: 480,
              minWidth: 480,
              rows: approvals,
              emptyTitle: 'Nothing waiting',
              emptyBody: 'Content and credential checks appear here.',
              rowLabel: (a) =>
                  '${a.title}, ${a.areaLabel}, waiting ${a.waiting}',
              onTap: (a) {
                if (a.kind == 'professional') {
                  ref.read(professionalSelectedProvider.notifier).set(a.id);
                  context.go(Routes.adminProfessionals);
                } else {
                  ref.read(contentSelectedProvider.notifier).set(a.id);
                  context.go(Routes.adminContent);
                }
              },
              columns: [
                AdminColumn(
                  'Item',
                  flex: 2.4,
                  cell: (_, a) => AdminCellStack(a.title, a.areaLabel),
                ),
                AdminColumn(
                  'Version',
                  flex: .7,
                  cell: (_, a) => AdminCellText(
                    a.version == null ? '—' : '${a.version}',
                    tabular: true,
                  ),
                ),
                AdminColumn(
                  'Approver',
                  flex: 1.6,
                  cell: (_, a) => a.approver == null
                      ? const AdminBadge('Needs approver', tone: MfTone.warn)
                      : Text(a.approver!),
                ),
                AdminColumn(
                  'Waiting',
                  flex: .8,
                  cell: (_, a) => AdminCellText(a.waiting, muted: true),
                ),
              ],
            ),
          ),
          right: AdminCard(
            title: 'Safety events to review',
            action: 'All events',
            onAction: () => context.go(Routes.adminSafety),
            child: toReview.isEmpty
                ? const MfEmptyState(
                    icon: Symbols.task_alt,
                    title: 'All reviewed',
                    body: 'New safety events appear here within a minute.',
                    dashed: false,
                    tone: MfTone.ok,
                  )
                : Column(
                    children: [
                      for (var i = 0; i < toReview.length; i++) ...[
                        if (i > 0) const MfDivider(),
                        _SafetyLine(
                          event: toReview[i],
                          onTap: () {
                            ref
                                .read(safetySelectedProvider.notifier)
                                .set(toReview[i].id);
                            context.go(Routes.adminSafety);
                          },
                        ),
                      ],
                      const SizedBox(height: 8),
                      const AdminFootnote(
                        'Only the trigger, what was shown and what happened '
                        'next are recorded. Conversation content is never shown here.',
                        icon: Symbols.visibility_off,
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 24),
        AdminTwoUp(
          breakpoint: 860,
          left: AdminCard(
            title: 'System health',
            trailing: MfBadge(
              '$healthy of ${o.health.length} operational',
              tone: healthy == o.health.length ? MfTone.ok : MfTone.warn,
            ),
            child: Column(
              children: [for (final s in o.health) _HealthLine(service: s)],
            ),
          ),
          right: AdminCard(
            title: 'Active members per week',
            subtitle:
                'Weeks with fewer than $reportingThreshold active members '
                'are not shown.',
            action: 'Analytics',
            onAction: () => context.go(Routes.adminAnalytics),
            child: Padding(
              padding: const EdgeInsets.only(top: 8),
              child: shown == 0
                  ? const MfEmptyState(
                      icon: Symbols.shield_person,
                      title: 'Fewer than 20 each week',
                      body:
                          'Small groups are hidden so no one can be picked out.',
                      dashed: false,
                      tone: MfTone.neutral,
                    )
                  : MfBarChart(
                      values: [for (final w in weeks) (w.$2.value ?? 0) / 1],
                      labels: [for (final w in weeks) w.$1],
                      highlight: weeks.length - 1,
                      height: 160,
                      semanticLabel:
                          'Active members per week: ${[for (final w in weeks) '${w.$1} ${w.$2.display}'].join(', ')}',
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class _SafetyLine extends StatelessWidget {
  const _SafetyLine({required this.event, required this.onTap});
  final SafetyEvent event;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      borderRadius: BorderRadius.circular(MfRadius.dense),
      semanticLabel:
          '${event.ref}, tier ${event.tier}, ${event.trigger}, ${event.when}, ${event.statusLabel}',
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfIconTile(
              event.tier == 1 ? Symbols.emergency_home : Symbols.support,
              size: MfTileSize.small,
              tone: event.tier == 1 ? MfTone.coral : MfTone.warn,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(event.trigger, style: t.bodySmall.w6),
                  const SizedBox(height: 2),
                  Text(
                    '${event.when} · ${event.sourceLabel}',
                    style: t.caption.copyWith(color: c.tx2),
                  ),
                  const SizedBox(height: 6),
                  AdminBadge(
                    event.handoffs.isEmpty
                        ? 'No handoff recorded'
                        : 'Handed to ${adminHumanise(event.handoffs.first.to)}',
                    tone: MfTone.neutral,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
          ],
        ),
      ),
    );
  }
}

class _HealthLine extends StatelessWidget {
  const _HealthLine({required this.service});
  final ServiceHealth service;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final (tone, label) = switch (service.state) {
      'ok' => (MfTone.ok, 'Operational'),
      'degraded' => (MfTone.warn, 'Degraded'),
      _ => (MfTone.err, 'Down'),
    };
    final (_, fg) = c.tone(tone);
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.name, style: t.bodySmall.w6),
                  Text(service.detail, style: t.caption.copyWith(color: c.tx2)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            AdminBadge(label, tone: tone),
          ],
        ),
      ),
    );
  }
}
