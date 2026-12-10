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

/// WEB / Admin / Users — account administration only. No clinical data is
/// available here: no scores, check-ins, notes or conversations, only how
/// many records exist per category.
class AdminUsersWeb extends ConsumerWidget {
  const AdminUsersWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(usersProvider);
    final filter = ref.watch(userFilterProvider);
    final page = ref.watch(userPageProvider);
    final selected = ref.watch(userSelectedProvider);

    void open(AdminUser u, bool split) {
      ref.read(userSelectedProvider.notifier).set(u.id);
      if (!split) {
        showAdminDetail(
          context,
          title: 'Account',
          builder: (_) => const UserPanel(bare: true),
        );
      }
    }

    void setFilter(UserFilter f) {
      ref.read(userFilterProvider.notifier).set(f);
      ref.read(userPageProvider.notifier).set(1);
    }

    return AdminPage(
      title: 'Users',
      subtitle:
          'Accounts and access. Clinical records are not visible to '
          'administrators.',
      children: [
        AdminFilterBar(
          filters: [
            for (final f in UserFilter.values)
              AdminFilter(
                f.label,
                count: f == filter ? value.value?.total : null,
                selected: filter == f,
                onTap: () => setFilter(f),
              ),
          ],
          trailing: [
            AdminSearch(
              hint: 'Search name or email',
              onChanged: (q) {
                ref.read(userQueryProvider.notifier).set(q);
                ref.read(userPageProvider.notifier).set(1);
              },
            ),
          ],
        ),
        AdminAsync<AdminPageOf<AdminUser>>(
          value: value,
          onRetry: () => ref.invalidate(usersProvider),
          data: (p) {
            final rows = p.items;
            final selectedId = selected ?? rows.firstOrNull?.id;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AdminSplit(
                  panel: rows.isEmpty && selected == null
                      ? const SizedBox.shrink()
                      : const UserPanel(),
                  main: (context, split) => AdminTable<AdminUser>(
                    semanticLabel: 'User accounts',
                    rows: rows,
                    idOf: (u) => u.id,
                    selectedId: selectedId,
                    minWidth: 720,
                    onTap: (u) => open(u, split),
                    rowLabel: (u) =>
                        '${u.name}, ${u.role.label}, ${u.status.label}, '
                        'last signed in ${adminAgo(u.lastSignIn)}',
                    emptyTitle: 'No accounts match',
                    emptyBody: 'Try another filter or clear the search.',
                    footer: p.total == 0
                        ? null
                        : 'Showing ${(p.page - 1) * p.size + 1}–'
                              '${(p.page - 1) * p.size + rows.length} of '
                              '${p.total} accounts',
                    columns: [
                      AdminColumn(
                        'Person',
                        flex: 2.2,
                        cell: (_, u) => AdminCellStack(u.name, u.emailMasked),
                      ),
                      AdminColumn(
                        'Role',
                        flex: 1.1,
                        cell: (_, u) =>
                            AdminCellText(u.role.label, muted: true),
                      ),
                      AdminColumn(
                        'Status',
                        flex: 1.3,
                        cell: (_, u) =>
                            AdminBadge(u.status.label, tone: u.status.tone),
                      ),
                      AdminColumn(
                        'Joined',
                        flex: 1,
                        cell: (_, u) =>
                            AdminCellText(adminDate(u.joined), muted: true),
                      ),
                      AdminColumn(
                        'Last sign-in',
                        flex: 1,
                        cell: (_, u) =>
                            AdminCellText(adminAgo(u.lastSignIn), muted: true),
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
                        label: 'Previous',
                        icon: Symbols.chevron_left,
                        size: MfButtonSize.dense,
                        onPressed: page > 1
                            ? () => ref
                                  .read(userPageProvider.notifier)
                                  .set(page - 1)
                            : null,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Page $page of ${p.pages}',
                        style: context.type.caption,
                      ),
                      const SizedBox(width: 8),
                      MfButton.secondary(
                        label: 'Next',
                        icon: Symbols.chevron_right,
                        size: MfButtonSize.dense,
                        onPressed: page < p.pages
                            ? () => ref
                                  .read(userPageProvider.notifier)
                                  .set(page + 1)
                            : null,
                      ),
                    ],
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class UserPanel extends ConsumerWidget {
  const UserPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id =
        ref.watch(userSelectedProvider) ??
        ref.watch(usersProvider).value?.items.firstOrNull?.id;
    if (id == null) {
      return AdminPanel(
        bare: bare,
        label: 'Account details',
        children: const [
          MfEmptyState(
            icon: Symbols.person_search,
            title: 'Choose an account',
            body: 'Select someone in the list to see their account.',
            dashed: false,
            tone: MfTone.neutral,
          ),
        ],
      );
    }
    final value = ref.watch(userDetailProvider(id));
    return AdminPanel(
      bare: bare,
      label: 'Account details',
      children: [
        AdminAsync<AdminUserDetail>(
          value: value,
          skeletonRows: 4,
          onRetry: () => ref.invalidate(userDetailProvider(id)),
          data: (d) => _UserDetail(detail: d),
        ),
      ],
    );
  }
}

class _UserDetail extends ConsumerWidget {
  const _UserDetail({required this.detail});
  final AdminUserDetail detail;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final u = detail.user;
    final restricted =
        u.status == AccountStatus.suspended || u.status == AccountStatus.locked;
    final actions = ref.read(adminActionsProvider);
    final last = detail.history.firstOrNull;

    Future<void> suspend() async {
      final reason = await askAdminReason(
        context,
        ref,
        pick: (r) => r.suspend,
        title: 'Suspend ${u.name}?',
        body:
            'They can no longer sign in. Crisis resources stay reachable '
            'from the sign-in screen. Their data is not changed.',
        confirm: 'Suspend',
        destructive: true,
      );
      if (reason == null || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.suspend(u.id, reason),
        done: '${u.name} suspended. Recorded in the audit log.',
        icon: Symbols.block,
      );
    }

    Future<void> reactivate() async {
      final reason = await askAdminReason(
        context,
        ref,
        pick: (r) => r.reactivate,
        title: 'Restore access for ${u.name}?',
        body: 'They can sign in again straight away.',
        confirm: 'Restore access',
      );
      if (reason == null || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.reactivate(u.id, reason),
        done: 'Access restored for ${u.name}.',
        icon: Symbols.lock_open,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MfAvatar(u.initials, size: 44),
            const SizedBox(width: 12),
            Expanded(
              child: AdminPanelHeader(
                eyebrow: '${u.role.label} · ${u.ref}',
                title: u.name,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            MfBadge(u.status.label, tone: u.status.tone),
            MfBadge(
              u.mfa ? 'Two-step sign-in on' : 'Two-step sign-in off',
              tone: u.mfa ? MfTone.ok : MfTone.neutral,
              icon: u.mfa ? Symbols.verified_user : Symbols.shield,
            ),
          ],
        ),
        const SizedBox(height: 16),
        AdminFacts([
          ('Email', detail.email),
          ('Joined', adminDate(u.joined)),
          ('Last sign-in', adminDateTime(u.lastSignIn)),
          ('Onboarding', u.onboarded ? 'Completed' : 'Not finished'),
          ('Consents on', '${detail.consentsOn} of ${detail.consents.length}'),
        ], labelWidth: 100),
        const SizedBox(height: 4),
        const AdminFootnote(
          'Opening this account was written to the audit log.',
          icon: Symbols.policy,
        ),
        const SizedBox(height: 16),
        const MfDivider(),
        const SizedBox(height: 16),
        const AdminLabel('Consents'),
        const SizedBox(height: 8),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final cs in detail.consents)
              MfBadge(
                cs.label,
                tone: cs.granted ? MfTone.ok : MfTone.neutral,
                icon: cs.granted ? Symbols.check : Symbols.remove,
              ),
          ],
        ),
        const SizedBox(height: 16),
        const AdminLabel('Records held'),
        const SizedBox(height: 8),
        AdminSoftBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final r in detail.records)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: MergeSemantics(
                    child: Row(
                      children: [
                        Expanded(child: Text(r.label, style: t.bodySmall)),
                        Text('${r.count}', style: t.bodySmall.w6.tabular),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 6),
              Text(
                'Counts only. What is inside these records is never shown '
                'to administrators.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const MfDivider(),
        const SizedBox(height: 16),
        AdminLabel(
          'Access',
          trailing: last == null
              ? null
              : Text(
                  '${adminHumanise(last.action)} ${adminDate(last.at)}',
                  style: t.caption.copyWith(color: c.tx2),
                ),
        ),
        const SizedBox(height: 8),
        if (u.role == AdminRole.admin)
          const AdminFootnote(
            'Administrator accounts are managed by a second administrator '
            'outside this screen.',
            icon: Symbols.admin_panel_settings,
          )
        else if (restricted)
          MfButton.soft(
            label: 'Restore access',
            icon: Symbols.lock_open,
            size: MfButtonSize.dense,
            expand: true,
            onPressed: reactivate,
          )
        else
          MfButton(
            label: 'Suspend account',
            variant: MfButtonVariant.danger,
            icon: Symbols.block,
            size: MfButtonSize.dense,
            expand: true,
            onPressed: u.status == AccountStatus.pendingDeletion
                ? null
                : suspend,
          ),
        const SizedBox(height: 16),
        const AdminFootnote(
          'Clinical records, check-ins and conversations are not available '
          'to administrators. Every action here is written to the audit log.',
          icon: Symbols.visibility_off,
        ),
      ],
    );
  }
}
