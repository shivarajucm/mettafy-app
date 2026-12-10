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
import 'pro_format.dart';
import 'pro_ui.dart';

/// Filters on My Clients.
enum ClientFilter {
  all('All'),
  changed('Shared results changed'),
  followUp('Follow-up due'),
  newClients('New'),
  sharing('Sharing paused or ending');

  const ClientFilter(this.label);
  final String label;

  bool test(ProClient c) => switch (this) {
    ClientFilter.all => true,
    ClientFilter.changed => c.sharedChanged && c.consent.canSee,
    ClientFilter.followUp => c.status == ClientStatus.followUpDue,
    ClientFilter.newClients => c.status == ClientStatus.newReferral,
    ClientFilter.sharing =>
      c.consent.status == ConsentStatus.paused ||
          c.consent.status == ConsentStatus.expiring ||
          c.consent.status == ConsentStatus.pending,
  };
}

List<ProClient> filterClients(
  List<ProClient> all,
  ClientFilter f,
  String query,
) {
  final q = query.trim().toLowerCase();
  return all
      .where((c) => f.test(c))
      .where(
        (c) =>
            q.isEmpty ||
            c.name.toLowerCase().contains(q) ||
            c.languages.any((l) => l.toLowerCase().contains(q)),
      )
      .toList();
}

/// "Mood check result · Today, 9:12 am", hiding content when not shared.
String lastSharedLine(ProClient c, DateTime now) {
  if (c.consent.status == ConsentStatus.pending) return 'Nothing shared yet';
  if (!c.consent.canSee) return 'Hidden · sharing paused';
  if (c.lastSharedUpdate == null) return 'Nothing shared yet';
  return '${c.lastSharedWhat ?? 'Update'} · ${ProFormat.relative(c.lastSharedUpdate!, now)}';
}

String nextSessionLine(ProClient c, DateTime now) {
  final n = c.nextSession;
  if (n == null) return 'Not booked';
  if (ProFormat.sameDay(n, now)) return 'Today, ${ProFormat.time(n)}';
  return ProFormat.dayTime(n);
}

/// Filter chips row with counts.
class ClientFilterChips extends StatelessWidget {
  const ClientFilterChips({
    super.key,
    required this.clients,
    required this.value,
    required this.onChanged,
    this.scroll = false,
  });
  final List<ProClient> clients;
  final ClientFilter value;
  final ValueChanged<ClientFilter> onChanged;
  final bool scroll;

  @override
  Widget build(BuildContext context) {
    final chips = [
      for (final f in ClientFilter.values)
        MfChip(
          label: '${f.label} ${clients.where(f.test).length}',
          small: true,
          selected: f == value,
          onTap: () => onChanged(f),
        ),
    ];
    if (!scroll) return Wrap(spacing: 8, runSpacing: 8, children: chips);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < chips.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            chips[i],
          ],
        ],
      ),
    );
  }
}

/// Banner stating why only some people appear.
class AuthorisedListNote extends StatelessWidget {
  const AuthorisedListNote({super.key});
  @override
  Widget build(BuildContext context) => const PrivacyNote(
    'Only people with an active or authorised care relationship with you appear here. What you can open depends on what each person shares, and every record you open is logged.',
  );
}

/// Preview panel on wide screens (list + detail).
class ClientPreviewPanel extends ConsumerWidget {
  const ClientPreviewPanel({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final now = ref.watch(proNowProvider);
    final results = ref.watch(clientScreeningProvider(client.id));
    final plan = ref.watch(carePlansProvider)[client.id];
    final openTasks = plan?.tasks.where((t) => !t.done).length ?? 0;

    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MfAvatar(client.initials, size: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(client.name, style: context.type.h3),
                    ),
                    Text(
                      '${client.ageLine}${client.languages.join(', ')} · Prefers ${client.prefers.label.toLowerCase()}',
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: c.sf2,
              borderRadius: BorderRadius.circular(14),
            ),
            child: ConsentPanel(client: client, compact: true),
          ),
          const SizedBox(height: 16),
          _line(
            context,
            Symbols.event,
            'Next session',
            nextSessionLine(client, now),
          ),
          _line(
            context,
            Symbols.share,
            'Last shared update',
            lastSharedLine(client, now),
          ),
          if (results.isNotEmpty)
            _line(
              context,
              Symbols.fact_check,
              'Latest result',
              '${results.first.instrument} · ${results.first.range.label} · ${results.first.review.label}',
            ),
          _line(
            context,
            Symbols.checklist,
            'Care plan',
            plan == null
                ? 'No plan yet'
                : '$openTasks open tasks${plan.shared ? ' · shared' : ' · draft'}',
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SourceMark(DataSource.userReported, size: 28),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '“${client.reason}”',
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          MfButton(
            label: 'Open client profile',
            icon: Symbols.person,
            expand: true,
            onPressed: () => context.go(Routes.proClient(client.id)),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: 'Message',
                  icon: Symbols.chat,
                  size: MfButtonSize.dense,
                  expand: true,
                  onPressed: () => context.go(Routes.proMessages),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: MfButton.secondary(
                  label: 'Calendar',
                  icon: Symbols.calendar_month,
                  size: MfButtonSize.dense,
                  expand: true,
                  onPressed: () => context.go(Routes.proAppointments),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _line(BuildContext context, IconData icon, String label, String v) {
    final c = context.mf;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: MergeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfIcon(icon, size: 18, color: c.tx2),
            const SizedBox(width: 10),
            SizedBox(
              width: 120,
              child: Text(
                label,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ),
            Expanded(child: Text(v, style: context.type.bodySmall)),
          ],
        ),
      ),
    );
  }
}

/// Card row used by the phone list.
class ClientListCard extends ConsumerWidget {
  const ClientListCard({super.key, required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final now = ref.watch(proNowProvider);
    return MfCard(
      onTap: () => context.go(Routes.proClient(client.id)),
      semanticLabel:
          '${client.name}. ${client.consent.status.label}. Next session ${nextSessionLine(client, now)}. Last shared update ${lastSharedLine(client, now)}.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: ClientCell(
                  client: client,
                  size: 40,
                  sub: '${client.ageLine}${client.languages.join(', ')}',
                ),
              ),
              if (client.sharedChanged && client.consent.canSee)
                MfBadge('Updated', tone: MfTone.primary),
              const SizedBox(width: 4),
              MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ConsentBadge(client.consent),
              if (client.status != ClientStatus.active)
                MfBadge(client.status.label),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              MfIcon(Symbols.event, size: 16, color: c.tx2),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  nextSessionLine(client, now),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              MfIcon(Symbols.share, size: 16, color: c.tx2),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  lastSharedLine(client, now),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
