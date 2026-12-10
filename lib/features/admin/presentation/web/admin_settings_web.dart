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
import 'admin_pricing_tab.dart';

/// WEB / Admin / Settings — feature switches, the crisis resource directory
/// the app shows, data retention and privacy operations, deleted accounts
/// in cold storage, and Pro pricing.
class AdminSettingsWeb extends ConsumerWidget {
  const AdminSettingsWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(settingsTabProvider);
    return AdminPage(
      title: 'Settings',
      subtitle:
          'Which features are on, where crisis support points to, how long '
          'data is kept, deleted accounts, and what Pro costs.',
      children: [
        MfUnderlineTabs(
          labels: const [
            'Features',
            'Crisis resources',
            'Data retention',
            'Deleted accounts',
            'Plans & pricing',
          ],
          index: tab,
          onChanged: ref.read(settingsTabProvider.notifier).set,
        ),
        switch (tab) {
          0 => const _FeaturesTab(),
          1 => const _CrisisTab(),
          2 => const _RetentionTab(),
          3 => const _ArchivesTab(),
          _ => const AdminPricingTab(),
        },
      ],
    );
  }
}

// ── Features ───────────────────────────────────────────────────────────────

class _FeaturesTab extends ConsumerWidget {
  const _FeaturesTab();

  static const _about = {
    'companion': 'Text and voice conversations with the AI companion.',
    'capture': 'Optional recorded voice and video check-ins.',
    'booking': 'Booking sessions with verified professionals.',
    'video_calls':
        'Live video consultations. Pausing stops new joins; appointments stay booked.',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.read(adminActionsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MfBanner(
          icon: Symbols.toggle_on,
          tone: MfTone.neutral,
          title: 'Switch features on or off for everyone',
          body:
              'The app reads these when it starts. Crisis resources and '
              'people’s own data are never switched off.',
        ),
        const SizedBox(height: 24),
        AdminAsync<List<FeatureFlag>>(
          value: ref.watch(featureFlagsProvider),
          skeletonRows: 3,
          onRetry: () => ref.invalidate(featureFlagsProvider),
          data: (flags) => MfCard(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              children: [
                for (var i = 0; i < flags.length; i++) ...[
                  if (i > 0) const MfDivider(),
                  MfToggleRow(
                    title: flags[i].label,
                    description: _about[flags[i].key],
                    value: flags[i].enabled,
                    onChanged: (v) async {
                      final f = flags[i];
                      if (!v) {
                        final ok = await showMfConfirm(
                          context,
                          title: 'Turn off ${f.label.toLowerCase()}?',
                          body:
                              'Members stop seeing it the next time the app '
                              'starts. Nothing they saved is deleted.',
                          confirm: 'Turn off',
                          destructive: true,
                        );
                        if (ok != true || !context.mounted) return;
                      }
                      await runAdminAction(
                        context,
                        () => actions.setFlag(f.key, v),
                        done:
                            '${f.label} turned ${v ? 'on' : 'off'}. Recorded '
                            'in the audit log.',
                        icon: v ? Symbols.toggle_on : Symbols.toggle_off,
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── Crisis resources ───────────────────────────────────────────────────────

class _CrisisTab extends ConsumerWidget {
  const _CrisisTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MfBanner(
          icon: Symbols.health_and_safety,
          tone: MfTone.ok,
          title: 'What the app shows on the crisis page',
          body:
              'These numbers appear on the crisis page and in companion '
              'safety responses. They are free for everyone, on every plan, '
              'signed in or not. The directory is maintained on the server '
              'and changes go through clinical review.',
        ),
        const SizedBox(height: 24),
        AdminAsync<List<CrisisResource>>(
          value: ref.watch(crisisResourcesProvider),
          skeletonRows: 3,
          onRetry: () => ref.invalidate(crisisResourcesProvider),
          data: (list) => AdminTable<CrisisResource>(
            semanticLabel: 'Crisis resource directory',
            rows: list,
            minWidth: 640,
            emptyTitle: 'No crisis resources',
            emptyBody:
                'The server returned no crisis lines. This needs fixing '
                'before release.',
            rowLabel: (r) => '${r.name}, ${r.number}, ${r.detail}',
            columns: [
              AdminColumn(
                'Service',
                flex: 1.6,
                cell: (_, r) => AdminCellText(r.name),
              ),
              AdminColumn(
                'Number',
                flex: 1,
                cell: (_, r) => AdminCellText(r.number, tabular: true),
              ),
              AdminColumn(
                'Details',
                flex: 2.4,
                cell: (_, r) => AdminCellText(r.detail, muted: true),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Retention ──────────────────────────────────────────────────────────────

class _RetentionTab extends ConsumerWidget {
  const _RetentionTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _PrivacyOps(),
        const SizedBox(height: 24),
        AdminAsync<List<RetentionRule>>(
          value: ref.watch(retentionProvider),
          skeletonRows: 4,
          onRetry: () => ref.invalidate(retentionProvider),
          data: (rules) => AdminTable<RetentionRule>(
            semanticLabel: 'Retention schedule',
            rows: rules,
            minWidth: 640,
            emptyTitle: 'No retention rules',
            emptyBody: 'The server returned no retention schedule.',
            rowLabel: (r) => '${r.dataType}, kept ${r.keptFor}. ${r.detail}',
            columns: [
              AdminColumn(
                'Data',
                flex: 1.6,
                cell: (_, r) => AdminCellText(r.dataType),
              ),
              AdminColumn(
                'Kept for',
                flex: 1.4,
                cell: (_, r) => AdminCellText(r.keptFor),
              ),
              AdminColumn(
                'Details',
                flex: 2.6,
                cell: (_, r) => AdminCellText(r.detail, muted: true),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const AdminFootnote(
          'The schedule is set on the server and members see it in the same '
          'words in their privacy settings. Nothing here is used to train AI '
          'models.',
          icon: Symbols.info,
        ),
      ],
    );
  }
}

/// Pending deletions and exports, by status only, and the purge job.
class _PrivacyOps extends ConsumerWidget {
  const _PrivacyOps();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final actions = ref.read(adminActionsProvider);

    Future<void> purge(PrivacyOps ops) async {
      Map<String, dynamic> dry;
      try {
        dry = await actions.purge(dryRun: true);
      } catch (_) {
        if (context.mounted) {
          showMfToast(
            context,
            'We could not check what is due. Try again.',
            icon: Symbols.error,
          );
        }
        return;
      }
      if (!context.mounted) return;
      final due = dry['would_delete'] as int? ?? 0;
      if (due == 0) {
        showMfToast(
          context,
          'Nothing is due for deletion right now.',
          icon: Symbols.task_alt,
        );
        return;
      }
      final ok = await showMfConfirm(
        context,
        title: 'Permanently delete $due ${due == 1 ? 'account' : 'accounts'}?',
        body:
            'Their ${ops.windowDays}-day window has ended, or sign-up was '
            'never finished. Everything they hold is removed and cannot be '
            'recovered. The purge is recorded in the audit log.',
        confirm: 'Delete now',
        destructive: true,
      );
      if (ok != true || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.purge(),
        done: 'Purge finished. Recorded in the audit log.',
        icon: Symbols.delete,
      );
    }

    return AdminAsync<PrivacyOps>(
      value: ref.watch(privacyOpsProvider),
      skeletonRows: 3,
      onRetry: () => ref.invalidate(privacyOpsProvider),
      data: (ops) {
        final rows = [...ops.deletions, ...ops.exports];
        return AdminCard(
          title: 'Deletions and exports',
          subtitle:
              'Requests by status only. Nothing inside an export is '
              'visible here.',
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          trailing: ops.purgeAvailable
              ? MfButton.secondary(
                  label: 'Run purge',
                  icon: Symbols.delete_sweep,
                  size: MfButtonSize.dense,
                  onPressed: () => purge(ops),
                )
              : const MfBadge('Purge job not available', tone: MfTone.neutral),
          child: AdminTable<PrivacyItem>(
            flat: true,
            semanticLabel: 'Pending deletions and exports',
            rows: rows,
            minWidth: 560,
            emptyTitle: 'No open requests',
            emptyBody:
                'Deletion and export requests appear here while they are open.',
            rowLabel: (r) =>
                '${r.ref}, ${adminHumanise(r.status)}, requested '
                '${adminDate(r.requestedAt)}',
            footer: ops.exportCounts.isEmpty
                ? null
                : 'Exports so far: ${ops.exportCounts.entries.map((e) => '${e.value} ${adminHumanise(e.key).toLowerCase()}').join(', ')}',
            columns: [
              AdminColumn(
                'Request',
                flex: 1.2,
                cell: (_, r) => AdminCellStack(
                  r.ref,
                  r.ref.startsWith('EX') ? 'Data export' : 'Account deletion',
                ),
              ),
              AdminColumn(
                'Status',
                flex: 1.3,
                cell: (_, r) => AdminBadge(
                  adminHumanise(r.status),
                  tone: r.status == 'pending_deletion'
                      ? MfTone.warn
                      : MfTone.info,
                ),
              ),
              AdminColumn(
                'Requested',
                flex: 1,
                cell: (_, r) =>
                    AdminCellText(adminDate(r.requestedAt), muted: true),
              ),
              AdminColumn(
                'Due',
                flex: 1,
                cell: (_, r) =>
                    AdminCellText(adminDate(r.dueAt), tabular: true),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Deleted accounts (cold storage) ────────────────────────────────────────

/// Accounts whose 30-day deletion window ended: their data left Mettafy for
/// cold storage. Staff can find one by email, restore it, or erase it for
/// good (right to erasure). The archived data itself is never shown.
class _ArchivesTab extends ConsumerWidget {
  const _ArchivesTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final query = ref.watch(archiveQueryProvider);
    final actions = ref.read(adminActionsProvider);

    Future<void> restore(ColdArchive a) async {
      final ok = await showMfConfirm(
        context,
        title: 'Restore ${a.email}?',
        body:
            'The account and everything archived with it come back, and the '
            'person can sign in again. Recorded in the audit log.',
        confirm: 'Restore',
      );
      if (ok != true || !context.mounted) return;
      Map<String, dynamic>? out;
      final done = await runAdminAction(
        context,
        () async => out = await actions.restoreArchive(a.id),
        done: 'Account restored. Recorded in the audit log.',
        icon: Symbols.restore,
      );
      final skipped = out?['skipped'];
      if (done && context.mounted && skipped is Map && skipped.isNotEmpty) {
        showMfToast(
          context,
          'Restored ${out?['rows'] ?? 0} records; some could not be put '
          'back (${skipped.keys.join(', ')}).',
          icon: Symbols.info,
        );
      }
    }

    Future<void> erase(ColdArchive a) async {
      final reason = await showMfModal<String>(
        context,
        maxWidth: 460,
        builder: (_) => _EraseReason(email: a.email),
      );
      if (reason == null || !context.mounted) return;
      final ok = await showMfConfirm(
        context,
        title: 'Erase ${a.email} for good?',
        body:
            'Everything in this archive is permanently deleted and cannot be '
            'restored, by you or by the person. Only the audit entry and '
            'your reason remain.',
        confirm: 'Erase permanently',
        destructive: true,
      );
      if (ok != true || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.eraseArchive(a.id, reason),
        done: 'Archive erased. Recorded in the audit log.',
        icon: Symbols.delete_forever,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const MfBanner(
          icon: Symbols.inventory_2,
          tone: MfTone.neutral,
          title: 'Deleted accounts in secure storage',
          body:
              'After the 30-day window, an account\'s data leaves Mettafy for '
              'cold storage. The person can restore it by signing in with the '
              'same email and password. Erase an archive only when someone '
              'asks for their data to be deleted for good.',
        ),
        const SizedBox(height: 24),
        AdminFilterBar(
          filters: [
            if (query.isNotEmpty)
              AdminFilter(
                'Clear search',
                selected: false,
                onTap: () => ref.read(archiveQueryProvider.notifier).set(''),
              ),
          ],
          trailing: [
            AdminSubmitSearch(
              hint: 'Exact email address',
              keyboardType: TextInputType.emailAddress,
              onSubmitted: ref.read(archiveQueryProvider.notifier).set,
            ),
          ],
        ),
        const SizedBox(height: 16),
        AdminAsync<List<ColdArchive>>(
          value: ref.watch(archivesProvider),
          skeletonRows: 4,
          onRetry: () => ref.invalidate(archivesProvider),
          data: (items) => AdminTable<ColdArchive>(
            semanticLabel: 'Deleted accounts in cold storage',
            rows: items,
            minWidth: 820,
            emptyTitle: query.isEmpty
                ? 'No deleted accounts in storage'
                : 'No archive for $query',
            emptyBody: query.isEmpty
                ? 'Accounts appear here once their deletion window ends.'
                : 'Search needs the exact email the account used.',
            footer: query.isEmpty
                ? 'Showing the ${items.length} most recent archives'
                : null,
            rowLabel: (a) =>
                '${a.email}, ${adminHumanise(a.role)}, archived '
                '${adminDate(a.archivedAt)}, ${a.rows} records',
            columns: [
              AdminColumn(
                'Account',
                flex: 2,
                cell: (_, a) => AdminCellStack(a.email, adminHumanise(a.role)),
              ),
              AdminColumn(
                'Deletion asked',
                flex: 1,
                cell: (_, a) =>
                    AdminCellText(adminDate(a.requestedAt), muted: true),
              ),
              AdminColumn(
                'Archived',
                flex: 1,
                cell: (_, a) =>
                    AdminCellText(adminDate(a.archivedAt), muted: true),
              ),
              AdminColumn(
                'Held',
                flex: 1,
                cell: (_, a) => AdminCellText(
                  '${a.rows} records · ${_size(a.sizeBytes)}',
                  tabular: true,
                  muted: true,
                ),
              ),
              AdminColumn(
                '',
                flex: 1.8,
                cell: (_, a) => Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    MfButton.secondary(
                      label: 'Restore',
                      icon: Symbols.restore,
                      size: MfButtonSize.dense,
                      onPressed: () => restore(a),
                    ),
                    MfButton.ghost(
                      label: 'Erase',
                      icon: Symbols.delete_forever,
                      size: MfButtonSize.dense,
                      onPressed: () => erase(a),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const AdminFootnote(
          'Restores and erasures are written to the audit log with your name. '
          'Nothing inside an archive is visible here.',
          icon: Symbols.history,
        ),
      ],
    );
  }
}

String _size(int bytes) {
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(1)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

/// Asks why an archive is being erased (at least 10 characters; the server
/// stores it in the audit log).
class _EraseReason extends StatefulWidget {
  const _EraseReason({required this.email});
  final String email;

  @override
  State<_EraseReason> createState() => _EraseReasonState();
}

class _EraseReasonState extends State<_EraseReason> {
  final _ctl = TextEditingController();

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  bool get _ok => _ctl.text.trim().length >= 10;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('Why erase this archive?', style: t.section),
        const SizedBox(height: 8),
        Text(
          'Erasing ${widget.email} is permanent. Give the reason, for '
          'example the request it answers. It is stored in the audit log.',
          style: t.bodySmall.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 16),
        MfTextField(
          label: 'Reason',
          helper: 'At least 10 characters',
          controller: _ctl,
          autofocus: true,
          maxLines: 3,
          minLines: 2,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: MfButton.secondary(
                label: 'Cancel',
                onPressed: () => Navigator.pop(context),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: MfButton(
                label: 'Continue',
                variant: MfButtonVariant.danger,
                onPressed: _ok
                    ? () => Navigator.pop(context, _ctl.text.trim())
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
