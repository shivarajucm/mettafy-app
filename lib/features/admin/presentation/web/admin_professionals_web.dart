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

/// WEB / Admin / Professionals — credential verification queue. Only
/// verified professionals appear in member search; verification never opens
/// client records.
class AdminProfessionalsWeb extends ConsumerWidget {
  const AdminProfessionalsWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(professionalsProvider);
    final all = value.value?.items ?? const <AdminProfessional>[];
    final rows = ref.watch(visibleProfessionalsProvider);
    final tab = ref.watch(professionalTabProvider);
    final selected = ref.watch(professionalSelectedProvider);
    final queued = all
        .where((p) => p.status == CredentialStatus.pending)
        .length;

    void open(AdminProfessional p, bool split) {
      ref.read(professionalSelectedProvider.notifier).set(p.id);
      if (!split) {
        showAdminDetail(
          context,
          title: 'Credentials',
          builder: (_) => const ProfessionalPanel(bare: true),
        );
      }
    }

    return AdminPage(
      title: 'Professionals',
      subtitle:
          'Verify credentials and scope of practice before anyone can '
          'be booked. Each decision names the person who made it.',
      children: [
        MfUnderlineTabs(
          labels: [
            'Verification queue ($queued)',
            'All professionals (${all.length})',
          ],
          index: tab,
          onChanged: ref.read(professionalTabProvider.notifier).set,
        ),
        AdminAsync<Object>(
          value: value,
          onRetry: () => ref.invalidate(professionalsProvider),
          data: (_) => AdminSplit(
            panel: const ProfessionalPanel(),
            main: (context, split) => AdminTable<AdminProfessional>(
              semanticLabel: tab == 0
                  ? 'Verification queue'
                  : 'All professionals',
              rows: rows,
              idOf: (p) => p.id,
              selectedId: selected ?? rows.firstOrNull?.id,
              minWidth: 720,
              onTap: (p) => open(p, split),
              rowLabel: (p) =>
                  '${p.name}, ${p.discipline}, ${p.registration}, ${p.status.label}',
              footer: 'Showing ${rows.length} of ${all.length} professionals',
              emptyTitle: 'Queue is clear',
              emptyBody:
                  'New applications appear here as soon as a profile is '
                  'submitted.',
              columns: [
                AdminColumn(
                  'Professional',
                  flex: 2.1,
                  cell: (_, p) => AdminCellStack(p.name, p.discipline),
                ),
                AdminColumn(
                  'Registration',
                  flex: 1.8,
                  cell: (_, p) => AdminCellStack(
                    p.registration.isEmpty ? 'Not given' : p.registration,
                    p.credentials,
                  ),
                ),
                AdminColumn(
                  'Status',
                  flex: 1.3,
                  cell: (_, p) =>
                      AdminBadge(p.status.label, tone: p.status.tone),
                ),
                AdminColumn(
                  tab == 0 ? 'Submitted' : 'Clients',
                  flex: .9,
                  cell: (_, p) => AdminCellText(
                    tab == 0 ? adminDate(p.submitted) : '${p.activeClients}',
                    muted: true,
                    tabular: true,
                  ),
                ),
                AdminColumn(
                  'Verified on',
                  flex: .9,
                  cell: (_, p) =>
                      AdminCellText(adminDate(p.verifiedOn), muted: true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ProfessionalPanel extends ConsumerWidget {
  const ProfessionalPanel({super.key, this.bare = false});
  final bool bare;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final id =
        ref.watch(professionalSelectedProvider) ??
        ref.watch(visibleProfessionalsProvider).firstOrNull?.id;
    if (id == null) {
      return AdminPanel(
        bare: bare,
        label: 'Credential review',
        children: const [
          MfEmptyState(
            icon: Symbols.badge,
            title: 'Nobody waiting',
            body: 'Choose a professional to see their credentials.',
            dashed: false,
            tone: MfTone.neutral,
          ),
        ],
      );
    }
    return AdminPanel(
      bare: bare,
      label: 'Credential review',
      children: [
        AdminAsync<AdminProfessional>(
          value: ref.watch(professionalDetailProvider(id)),
          skeletonRows: 4,
          onRetry: () => ref.invalidate(professionalDetailProvider(id)),
          data: (p) => _ProfessionalDetail(pro: p),
        ),
      ],
    );
  }
}

class _ProfessionalDetail extends ConsumerWidget {
  const _ProfessionalDetail({required this.pro});
  final AdminProfessional pro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final p = pro;
    final checks =
        ref.watch(professionalChecksProvider)[p.id] ??
        List.filled(professionalChecklist.length, false);
    final open = checks.where((v) => !v).length;
    final actions = ref.read(adminActionsProvider);
    final first = p.name.replaceAll('Dr. ', '').split(' ').first;

    Future<void> verify() async {
      final ok = await showMfConfirm(
        context,
        title: 'Verify ${p.name}?',
        body:
            'They appear in member search and can be booked from today. '
            'Your name and the date are recorded against this decision.',
        confirm: 'Verify',
      );
      if (ok != true || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.approve(p.id),
        done: '${p.name} verified. They can now be booked.',
        icon: Symbols.verified,
      );
    }

    Future<void> reject() async {
      final reason = await askAdminReason(
        context,
        ref,
        pick: (r) => r.reject,
        title: p.status == CredentialStatus.verified
            ? 'Withdraw verification for ${p.name}?'
            : 'Don’t verify ${p.name}?',
        body:
            'They are hidden from member search and cannot take new '
            'bookings. Existing clients keep access to their own records.',
        confirm: p.status == CredentialStatus.verified
            ? 'Withdraw'
            : 'Not verified',
        destructive: true,
      );
      if (reason == null || !context.mounted) return;
      await runAdminAction(
        context,
        () => actions.reject(p.id, reason),
        done: '${p.name} is not verified. Recorded in the audit log.',
        icon: Symbols.block,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            MfAvatar(p.initials, size: 44, coral: p.coral),
            const SizedBox(width: 12),
            Expanded(
              child: AdminPanelHeader(eyebrow: p.discipline, title: p.name),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            MfBadge(p.status.label, tone: p.status.tone),
            MfBadge(
              p.mfa ? 'Two-step sign-in on' : 'Two-step sign-in off',
              tone: p.mfa ? MfTone.ok : MfTone.warn,
              icon: p.mfa ? Symbols.verified_user : Symbols.shield,
            ),
          ],
        ),
        const SizedBox(height: 16),
        AdminFacts([
          ('Credentials', p.credentials.isEmpty ? '—' : p.credentials),
          ('Registration', p.registration.isEmpty ? '—' : p.registration),
          ('Submitted', adminDate(p.submitted)),
          ('Verified on', adminDate(p.verifiedOn)),
          if (p.reason != null) ('Reason', adminHumanise(p.reason!)),
          ('City', p.city.isEmpty ? '—' : p.city),
          ('Experience', '${p.experienceYears} years'),
          ('Active clients', '${p.activeClients}'),
        ], labelWidth: 104),
        if (p.languages.isNotEmpty || p.focus.isNotEmpty) ...[
          const SizedBox(height: 16),
          const AdminLabel('Scope of practice'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final s in p.focus)
                MfBadge(adminHumanise(s), tone: MfTone.primary),
              for (final l in p.languages)
                MfBadge(l, tone: MfTone.neutral, icon: Symbols.translate),
            ],
          ),
        ],
        const SizedBox(height: 16),
        const AdminLabel('Documents'),
        const SizedBox(height: 8),
        if (p.docs.isEmpty)
          Text(
            'No documents uploaded yet.',
            style: t.bodySmall.copyWith(color: c.tx2),
          )
        else
          AdminSoftBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final d in p.docs)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: MergeSemantics(
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(d.name, style: t.bodySmall.w6),
                                Text(
                                  [
                                    d.issuer,
                                    if (d.expiresOn != null)
                                      'expires ${adminDate(d.expiresOn)}',
                                  ].where((x) => x.isNotEmpty).join(' · '),
                                  style: t.caption.copyWith(color: c.tx2),
                                ),
                              ],
                            ),
                          ),
                          AdminBadge(d.status, tone: MfTone.neutral),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        if (p.status != CredentialStatus.verified) ...[
          const SizedBox(height: 16),
          AdminLabel(
            'Verification checks',
            trailing: Text(
              '${checks.length - open} of ${checks.length}',
              style: t.caption.copyWith(color: c.tx2).tabular,
            ),
          ),
          const SizedBox(height: 6),
          AdminChecklist(
            items: professionalChecklist,
            values: checks,
            onToggle: (i) => ref
                .read(professionalChecksProvider.notifier)
                .toggle(p.id, i, length: professionalChecklist.length),
          ),
        ],
        const SizedBox(height: 16),
        if (!p.hasProfile)
          const MfBanner(
            icon: Symbols.pending,
            tone: MfTone.neutral,
            title: 'Profile not completed',
            body: 'They can be verified once their profile is submitted.',
          )
        else ...[
          if (p.status != CredentialStatus.verified) ...[
            MfButton(
              label: 'Verify $first',
              icon: Symbols.verified,
              expand: true,
              onPressed: open == 0 ? verify : null,
            ),
            const SizedBox(height: 8),
            Semantics(
              liveRegion: true,
              child: Text(
                open == 0
                    ? 'Verifying records your name and today’s date.'
                    : 'Complete every check to verify. $open still open.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ),
            const SizedBox(height: 8),
          ],
          if (p.status != CredentialStatus.rejected)
            MfButton(
              label: p.status == CredentialStatus.verified
                  ? 'Withdraw verification'
                  : 'Don’t verify',
              variant: MfButtonVariant.danger,
              icon: Symbols.block,
              size: MfButtonSize.dense,
              expand: true,
              onPressed: reject,
            ),
        ],
        const SizedBox(height: 16),
        const AdminFootnote(
          'Verification uses documents only. Client notes and sessions are '
          'never visible here.',
          icon: Symbols.visibility_off,
        ),
      ],
    );
  }
}
