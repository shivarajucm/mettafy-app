import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

/// WEB / Admin / Audit Logs — tamper-evident record of every access to
/// sensitive records and every administrative change (blueprint §14.2).
/// Entries are append-only and chained by hash.
class AdminAuditWeb extends ConsumerWidget {
  const AdminAuditWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(auditProvider);
    final cat = ref.watch(auditCategoryProvider);
    final range = ref.watch(auditRangeProvider);
    final page = ref.watch(auditPageProvider);
    final selected = ref.watch(auditSelectedProvider);

    void open(AuditEntry e, bool split) {
      ref.read(auditSelectedProvider.notifier).set(e.id);
      if (!split) {
        showAdminDetail(
          context,
          title: e.ref,
          builder: (_) => const AuditPanel(bare: true),
        );
      }
    }

    void setPage(int p) => ref.read(auditPageProvider.notifier).set(p);

    return AdminPage(
      title: 'Audit logs',
      subtitle:
          'Who accessed or changed what, and when. Entries cannot be '
          'edited or deleted, including by administrators.',
      actions: [
        MfButton.secondary(
          label: 'Verify chain',
          icon: Symbols.link,
          size: MfButtonSize.dense,
          onPressed: () => ref.invalidate(auditVerifyProvider),
        ),
      ],
      children: [
        const _ChainBanner(),
        AdminFilterBar(
          filters: [
            AdminFilter(
              'All',
              selected: cat == null,
              onTap: () {
                ref.read(auditCategoryProvider.notifier).set(null);
                setPage(1);
              },
            ),
            for (final c in AuditCategory.values)
              AdminFilter(
                c.label,
                selected: cat == c,
                onTap: () {
                  ref.read(auditCategoryProvider.notifier).set(c);
                  setPage(1);
                },
              ),
          ],
          trailing: [
            AdminSearch(
              hint: 'Person: email, account ID or role',
              width: 240,
              onChanged: (q) {
                ref.read(auditQueryProvider.notifier).set(q);
                setPage(1);
              },
            ),
            AdminSelect<AuditRange>(
              label: 'Date range',
              value: range,
              options: AuditRange.values,
              labelOf: (r) => r.label,
              width: 160,
              onChanged: (r) {
                ref.read(auditRangeProvider.notifier).set(r);
                setPage(1);
              },
            ),
          ],
        ),
        AdminAsync<AdminPageOf<AuditEntry>>(
          value: value,
          onRetry: () => ref.invalidate(auditProvider),
          data: (p) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AdminSplit(
                panel: const AuditPanel(),
                breakpoint: 1000,
                main: (context, split) => AdminTable<AuditEntry>(
                  semanticLabel: 'Audit log entries',
                  rows: p.items,
                  idOf: (e) => e.id,
                  selectedId: selected ?? p.items.firstOrNull?.id,
                  minWidth: 820,
                  onTap: (e) => open(e, split),
                  rowLabel: (e) =>
                      '${e.time}, ${e.actor}, ${e.action}, ${e.target}',
                  emptyTitle: 'No entries',
                  emptyBody: 'Nothing matches these filters in this range.',
                  footer:
                      'Showing ${p.items.length} of ${p.total} entries · '
                      '${range.label.toLowerCase()}',
                  columns: [
                    AdminColumn(
                      'Time',
                      flex: 1.2,
                      cell: (_, e) => AdminCellText(e.time, mono: true),
                    ),
                    AdminColumn(
                      'Person',
                      flex: 1.5,
                      cell: (_, e) => AdminCellStack(e.actor, e.role),
                    ),
                    AdminColumn(
                      'Action',
                      flex: 1.7,
                      cell: (_, e) =>
                          AdminCellStack(e.action, e.category.label),
                    ),
                    AdminColumn(
                      'Target',
                      flex: 1.5,
                      cell: (_, e) => AdminCellText(e.target),
                    ),
                    AdminColumn(
                      'Details',
                      flex: 1.6,
                      cell: (_, e) => AdminCellText(e.details, muted: true),
                    ),
                  ],
                ),
              ),
              if (p.pages > 1) ...[
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MfButton.secondary(
                      label: 'Newer',
                      icon: Symbols.chevron_left,
                      size: MfButtonSize.dense,
                      onPressed: page > 1 ? () => setPage(page - 1) : null,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Page $page of ${p.pages}',
                      style: context.type.caption,
                    ),
                    const SizedBox(width: 8),
                    MfButton.secondary(
                      label: 'Older',
                      icon: Symbols.chevron_right,
                      size: MfButtonSize.dense,
                      onPressed: page < p.pages
                          ? () => setPage(page + 1)
                          : null,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// Result of re-computing every hash on the server.
class _ChainBanner extends ConsumerWidget {
  const _ChainBanner();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final v = ref.watch(auditVerifyProvider);
    return v.when(
      skipLoadingOnRefresh: false,
      loading: () => const MfBanner(
        icon: Symbols.hourglass_top,
        tone: MfTone.neutral,
        title: 'Checking the chain…',
        body: 'Re-computing the hash of every entry.',
      ),
      error: (e, _) => AdminErrorBanner(
        error: e,
        title: 'We could not verify the chain',
        onRetry: () => ref.invalidate(auditVerifyProvider),
      ),
      data: (r) => r.intact
          ? MfBanner(
              icon: Symbols.verified,
              tone: MfTone.ok,
              title: 'Chain intact',
              body:
                  '${r.checked} entries checked ${adminDateTime(r.at)}. Each '
                  'entry carries the hash of the one before it, so a removed '
                  'or altered entry is detected.',
            )
          : MfBanner(
              icon: Symbols.link_off,
              tone: MfTone.warn,
              title: 'Chain break detected',
              body:
                  '${r.checked} entries checked ${adminDateTime(r.at)}. At '
                  'least one entry does not match the one before it. Raise an '
                  'incident with the security lead; nothing has been changed.',
            ),
    );
  }
}

class AuditPanel extends ConsumerWidget {
  const AuditPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final items = ref.watch(auditProvider).value?.items ?? const <AuditEntry>[];
    final id = ref.watch(auditSelectedProvider);
    final e = items.where((x) => x.id == id).firstOrNull ?? items.firstOrNull;
    if (e == null) {
      return AdminPanel(
        bare: bare,
        label: 'Audit entry',
        children: const [
          MfEmptyState(
            icon: Symbols.history,
            title: 'Nothing selected',
            body: 'Choose an entry to see its details and hashes.',
            dashed: false,
            tone: MfTone.neutral,
          ),
        ],
      );
    }

    Widget hash(String label, String value) => MergeSemantics(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 96,
            child: Text(label, style: t.caption.copyWith(color: c.tx2)),
          ),
          Expanded(child: Text(value, style: t.mono)),
        ],
      ),
    );

    return AdminPanel(
      bare: bare,
      label: 'Audit entry',
      children: [
        Row(
          children: [
            MfIconTile(
              e.category.icon,
              tone: e.category.tone,
              size: MfTileSize.small,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AdminPanelHeader(
                eyebrow: e.category.label,
                title: e.action,
              ),
            ),
          ],
        ),
        AdminFacts([
          ('Entry', e.ref),
          ('Time', e.time),
          ('Person', '${e.actor} · ${e.role}'),
          if (e.actorEmail != null) ('Account', e.actorEmail!),
          ('Target', e.target),
          ('Details', e.details),
        ], labelWidth: 88),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const AdminLabel('Integrity'),
              const SizedBox(height: 10),
              hash('This entry', e.hash),
              const SizedBox(height: 6),
              hash('Previous', e.prevHash),
            ],
          ),
        ),
        if (e.category == AuditCategory.access)
          const AdminFootnote(
            'Record access is allowed only with an active care relationship, '
            'consent and a stated purpose. The record itself is not shown here.',
            icon: Symbols.visibility_off,
          ),
        MfButton.secondary(
          label: 'Copy entry reference',
          icon: Symbols.content_copy,
          size: MfButtonSize.dense,
          expand: true,
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: '${e.ref} ${e.hash}'));
            if (context.mounted) {
              showMfToast(
                context,
                '${e.ref} copied for an incident record.',
                icon: Symbols.content_copy,
              );
            }
          },
        ),
      ],
    );
  }
}
