import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

const _tabs = [
  'Profile',
  'Credentials',
  'Security',
  'Notifications',
  'Access log',
];

/// WEB / Professional / Settings.
class ProSettingsWeb extends ConsumerStatefulWidget {
  const ProSettingsWeb({super.key});

  @override
  ConsumerState<ProSettingsWeb> createState() => _ProSettingsWebState();
}

class _ProSettingsWebState extends ConsumerState<ProSettingsWeb> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return ProPage(
      title: 'Settings',
      subtitle:
          'Your public profile, verification, sign-in security and a record of every client file you opened.',
      maxWidth: 1040,
      children: [
        MfUnderlineTabs(
          labels: _tabs,
          index: _tab,
          onChanged: (i) => setState(() => _tab = i),
        ),
        AnimatedSwitcher(
          duration: context.motion(MfMotion.component),
          child: KeyedSubtree(
            key: ValueKey(_tab),
            child: switch (_tab) {
              0 => const _ProfileTab(),
              1 => const _CredentialsTab(),
              2 => const _SecurityTab(),
              3 => const _NotificationsTab(),
              _ => const _AccessLogTab(),
            },
          ),
        ),
      ],
    );
  }
}

// ── Profile ───────────────────────────────────────────────────────────────

class _ProfileTab extends ConsumerStatefulWidget {
  const _ProfileTab();
  @override
  ConsumerState<_ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends ConsumerState<_ProfileTab> {
  static const _allLanguages = [
    'English',
    'Hindi',
    'Kannada',
    'Tamil',
    'Telugu',
    'Malayalam',
    'Marathi',
    'Bengali', //
  ];
  late final Set<String> _langs = {...ref.read(proSelfProvider).languages};

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final me = ref.watch(proSelfProvider);
    return ProSection(
      title: 'Public profile',
      trailing: const MfBadge(
        'Shown to clients when they book',
        icon: Symbols.visibility,
      ),
      gap: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LayoutBuilder(
            builder: (context, box) {
              final two = box.maxWidth >= 560;
              final name = MfTextField(
                label: 'Display name',
                initialValue: me.name,
              );
              final title = MfTextField(label: 'Title', initialValue: me.title);
              if (!two) {
                return Column(
                  children: [name, const SizedBox(height: 16), title],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: name),
                  const SizedBox(width: 16),
                  Expanded(child: title),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          Text('Languages you consult in', style: context.type.label),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final l in _allLanguages)
                MfChip(
                  label: l,
                  small: true,
                  selected: _langs.contains(l),
                  onTap: () => setState(
                    () => _langs.contains(l) ? _langs.remove(l) : _langs.add(l),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          MfTextField(
            label: 'About you',
            initialValue: me.bio,
            maxLines: 5,
            minLines: 3,
            helper: 'Plain language. Avoid promising outcomes.',
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: c.sf2,
              borderRadius: BorderRadius.circular(MfRadius.control),
            ),
            child: Row(
              children: [
                MfIcon(Symbols.payments, color: c.tx2),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Fees, session types and hours are set in Availability.',
                    style: context.type.bodySmall,
                  ),
                ),
                MfLink(
                  'Open Availability',
                  icon: Symbols.arrow_forward,
                  onTap: () => context.go(Routes.proAvailability),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: MfButton(
              label: 'Save profile',
              onPressed: () => showMfToast(context, 'Profile saved'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Credentials ───────────────────────────────────────────────────────────

class _CredentialsTab extends ConsumerWidget {
  const _CredentialsTab();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final me = ref.watch(proSelfProvider);
    final creds = ref.watch(credentialsProvider);

    (MfTone, IconData) look(CredentialStatus s) => switch (s) {
      CredentialStatus.verified => (MfTone.ok, Symbols.verified),
      CredentialStatus.pending => (MfTone.info, Symbols.hourglass_empty),
      CredentialStatus.expiring => (MfTone.warn, Symbols.schedule),
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClinicianScopeCard(kind: me.kind, registration: me.registration),
        const SizedBox(height: 24),
        ProSection(
          title: 'Credentials and verification',
          gap: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < creds.length; i++)
                ProListLine(
                  first: i == 0,
                  minHeight: 64,
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 480),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            MfIconTile(
                              look(creds[i].status).$2,
                              size: MfTileSize.small,
                              tone: look(creds[i].status).$1,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(creds[i].name, style: t.bodySmall.w6),
                                  Text(
                                    '${creds[i].issuer} · ${creds[i].reference}',
                                    style: t.caption.copyWith(color: c.tx2),
                                  ),
                                  Text(switch (creds[i].status) {
                                    CredentialStatus.verified =>
                                      creds[i].checkedOn == null
                                          ? 'Verified'
                                          : 'Checked ${ProFormat.date(creds[i].checkedOn!)}',
                                    CredentialStatus.pending =>
                                      'Under review by the verification team, usually 2 working days',
                                    CredentialStatus.expiring =>
                                      'Expires ${ProFormat.date(creds[i].expiresOn!)}. Upload a renewal to keep taking bookings.',
                                  }, style: t.caption.copyWith(color: c.tx2)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          MfBadge(
                            creds[i].status.label,
                            tone: look(creds[i].status).$1,
                          ),
                          if (creds[i].status == CredentialStatus.expiring) ...[
                            const SizedBox(width: 8),
                            MfButton.soft(
                              label: 'Upload renewal',
                              icon: Symbols.upload,
                              size: MfButtonSize.dense,
                              onPressed: () => showMfToast(
                                context,
                                'Renewal uploaded. Verification usually takes 2 working days.',
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              const PrivacyNote(
                'Registration numbers are checked against the issuing council. Clients see a verified mark, never your documents.',
                icon: Symbols.verified_user,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Scope of practice, from the professional kind.
class ClinicianScopeCard extends StatelessWidget {
  const ClinicianScopeCard({
    super.key,
    required this.kind,
    required this.registration,
  });
  final ProfessionalKind kind;
  final String registration;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MfIconTile(Symbols.stethoscope, tone: MfTone.coral),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Scope of practice'.toUpperCase(),
                  style: context.type.eyebrow.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 4),
                Semantics(
                  header: true,
                  child: Text(kind.label, style: context.type.section),
                ),
                const SizedBox(height: 2),
                Text(kind.scope, style: context.type.bodySmall),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    const MfBadge(
                      'Verified',
                      tone: MfTone.ok,
                      icon: Symbols.verified,
                    ),
                    MfBadge(registration),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Security ──────────────────────────────────────────────────────────────

class _SecurityTab extends ConsumerStatefulWidget {
  const _SecurityTab();
  @override
  ConsumerState<_SecurityTab> createState() => _SecurityTabState();
}

class _SecurityTabState extends ConsumerState<_SecurityTab> {
  final _sessions = <(String, String, bool)>[
    ('Chrome · Windows', 'Bengaluru · this device', true),
    ('Mettafy for iPad', 'Bengaluru · active 2 h ago', false),
    ('Safari · macOS', 'Mysuru · active 4 days ago', false),
  ];

  Future<void> _setMfa(bool v) async {
    if (!v) {
      final ok = await showMfConfirm(
        context,
        title: 'Turn off two-step sign-in?',
        body:
            'Client records need two-step sign-in. While it is off you can only open your calendar and messages, not clinical records.',
        confirm: 'Turn off',
        destructive: true,
      );
      if (ok != true) return;
    }
    ref.read(proPrefsProvider.notifier).set('mfa', v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final mfa = ref.watch(proPrefsProvider)['mfa'] ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ProSection(
          title: 'Two-step sign-in',
          trailing: MfBadge(
            mfa ? 'On' : 'Off',
            tone: mfa ? MfTone.ok : MfTone.warn,
            icon: mfa ? Symbols.lock : Symbols.lock_open,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfToggleRow(
                title: 'Require a second step when signing in',
                description:
                    'Required for professionals who open clinical records.',
                icon: Symbols.passkey,
                value: mfa,
                onChanged: _setMfa,
              ),
              if (!mfa) ...[
                const SizedBox(height: 8),
                const MfBanner(
                  icon: Symbols.warning,
                  tone: MfTone.warn,
                  title: 'Clinical records are locked',
                  body: 'Turn two-step sign-in back on to open client records.',
                ),
              ],
              const SizedBox(height: 8),
              MfListRow(
                icon: Symbols.phonelink_lock,
                title: 'Authenticator app',
                subtitle: 'Set up 14 Sep 2026',
                trailing: MfButton.ghost(
                  label: 'Change',
                  size: MfButtonSize.dense,
                  onPressed: () =>
                      showMfToast(context, 'Scan the new code in your app'),
                ),
                chevron: false,
              ),
              MfListRow(
                icon: Symbols.key,
                title: 'Recovery codes',
                subtitle: '8 of 10 unused',
                trailing: MfButton.ghost(
                  label: 'View',
                  size: MfButtonSize.dense,
                  onPressed: () =>
                      showMfToast(context, 'Recovery codes shown once'),
                ),
                chevron: false,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        ProSection(
          title: 'Signed-in devices',
          gap: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < _sessions.length; i++)
                ProListLine(
                  first: i == 0,
                  minHeight: 56,
                  child: Row(
                    children: [
                      MfIcon(Symbols.devices, color: c.tx2),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_sessions[i].$1, style: t.bodySmall.w6),
                            Text(
                              _sessions[i].$2,
                              style: t.caption.copyWith(color: c.tx2),
                            ),
                          ],
                        ),
                      ),
                      if (_sessions[i].$3)
                        const MfBadge('This device', tone: MfTone.primary)
                      else
                        MfButton.ghost(
                          label: 'Sign out',
                          size: MfButtonSize.dense,
                          semanticLabel: 'Sign out ${_sessions[i].$1}',
                          onPressed: () {
                            final name = _sessions[i].$1;
                            setState(() => _sessions.removeAt(i));
                            showMfToast(context, 'Signed out of $name');
                          },
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Notifications ─────────────────────────────────────────────────────────

class _NotificationsTab extends ConsumerWidget {
  const _NotificationsTab();

  static const _items = [
    (
      'notify.results',
      'Shared results',
      'When a client shares a new screening result with you',
      Symbols.assignment,
    ),
    (
      'notify.messages',
      'Messages',
      'New secure messages from clients',
      Symbols.chat,
    ),
    (
      'notify.consent',
      'Consent changes',
      'When a client starts, pauses or ends sharing',
      Symbols.share,
    ),
    (
      'notify.reminders',
      'Session reminders',
      '10 minutes before each consultation',
      Symbols.alarm,
    ),
    (
      'notify.digest',
      'Morning digest',
      'Today’s consultations and follow-ups at 8 am',
      Symbols.wb_sunny,
    ),
    (
      'notify.email',
      'Email copies',
      'Without client details: only “You have an update”',
      Symbols.mail,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(proPrefsProvider);
    return ProSection(
      title: 'Notifications',
      gap: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (key, title, desc, icon) in _items)
            MfToggleRow(
              title: title,
              description: desc,
              icon: icon,
              value: prefs[key] ?? false,
              onChanged: (v) => ref.read(proPrefsProvider.notifier).set(key, v),
            ),
          const SizedBox(height: 8),
          const PrivacyNote(
            'Notifications never include a client’s results or message text on the lock screen.',
          ),
        ],
      ),
    );
  }
}

// ── Access log ────────────────────────────────────────────────────────────

class _AccessLogTab extends ConsumerStatefulWidget {
  const _AccessLogTab();
  @override
  ConsumerState<_AccessLogTab> createState() => _AccessLogTabState();
}

class _AccessLogTabState extends ConsumerState<_AccessLogTab> {
  int? _open;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final log = ref.watch(auditProvider);
    final glass = log.where((e) => e.action == AuditAction.breakGlass).toList();
    final open = _open == null ? null : log[_open!];

    Widget actionCell(AuditEntry e) => e.action == AuditAction.breakGlass
        ? MfBadge(e.action.label, tone: MfTone.warn, icon: Symbols.emergency)
        : Text(e.action.label, style: t.bodySmall.w5);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfBanner(
          icon: Symbols.history,
          tone: MfTone.info,
          title: 'Your record access',
          body:
              'Every time you open a client’s record it is logged with a purpose. Emergency (break-glass) access requires a written reason and is reviewed by clinical governance.',
          action: MfButton.secondary(
            label: 'Export my log',
            icon: Symbols.download,
            size: MfButtonSize.dense,
            onPressed: () => showMfToast(
              context,
              'Your access log is ready. The export itself is logged.',
            ),
          ),
        ),
        if (glass.isNotEmpty) ...[
          const SizedBox(height: 16),
          for (final e in glass)
            MfBanner(
              icon: Symbols.emergency,
              tone: MfTone.warn,
              title:
                  'Emergency access · ${e.clientName} · ${ProFormat.dayTime(e.at)}',
              body: 'Reason recorded: ${e.justification ?? 'none'}',
            ),
        ],
        const SizedBox(height: 16),
        MfCard(
          padding: EdgeInsets.zero,
          clip: true,
          child: ProTable(
            label: 'Record access log',
            minWidth: 760,
            columns: const [
              ProColumn('Time', flex: 1.2),
              ProColumn('Action', flex: 1.2),
              ProColumn('Client', flex: 1.1),
              ProColumn('Record', flex: 1.5),
              ProColumn('Purpose', flex: 1.3),
            ],
            rows: [
              for (var i = 0; i < log.length; i++)
                ProRow(
                  selected: _open == i,
                  onTap: () => setState(() => _open = _open == i ? null : i),
                  semanticLabel:
                      '${ProFormat.dayTime(log[i].at)}. ${log[i].action.label}. ${log[i].clientName}. ${log[i].record}. Purpose: ${log[i].purpose}.',
                  cells: [
                    Text(
                      ProFormat.dayTime(log[i].at),
                      style: t.bodySmall.tabular,
                    ),
                    actionCell(log[i]),
                    Text(
                      log[i].clientName,
                      style: t.bodySmall.w6,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(log[i].record, style: t.bodySmall),
                    Text(
                      log[i].purpose,
                      style: t.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
            ],
          ),
        ),
        if (open != null) ...[
          const SizedBox(height: 16),
          MfCard(
            padding: const EdgeInsets.all(20),
            borderColor: open.action == AuditAction.breakGlass ? c.warn : null,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    '${open.action.label} · ${open.record}',
                    style: t.section,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${open.clientName} · ${ProFormat.dayTime(open.at)} · ${open.device}',
                  style: t.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 4),
                Text('Purpose: ${open.purpose}', style: t.bodySmall),
                if (open.justification != null) ...[
                  const SizedBox(height: 8),
                  Text('Written reason', style: t.label),
                  const SizedBox(height: 2),
                  Text(open.justification!, style: t.bodySmall),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: 12),
        Text(
          'Select a row to see the device and any written reason. Showing the last ${log.length} entries.',
          style: t.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}
