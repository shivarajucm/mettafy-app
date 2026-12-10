import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/client_list_parts.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

/// WEB / Professional / Overview — "today's consultations, follow-ups due
/// and clients whose shared results changed" (canvas IA page).
class ProOverviewWeb extends ConsumerWidget {
  const ProOverviewWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(proNowProvider);
    final self = ref.watch(proSelfProvider);
    final clients = ref.watch(proClientsProvider);
    final appts = ref.watch(proAppointmentsProvider);
    final screening = ref.watch(screeningProvider);
    final plans = ref.watch(carePlansProvider);
    final notes = ref.watch(notesProvider);
    final unread = ref.watch(unreadMessagesProvider);

    ProClient? clientOf(String id) {
      for (final c in clients) {
        if (c.id == id) return c;
      }
      return null;
    }

    final today = appts.where((a) => ProFormat.sameDay(a.start, now)).toList();
    final remaining = today
        .where(
          (a) =>
              a.end.isAfter(now) &&
              a.status != ProAppointmentStatus.cancelled &&
              a.status != ProAppointmentStatus.completed,
        )
        .toList();
    final next = remaining.isEmpty ? null : remaining.first;

    final toReview = screening.where((r) {
      final cl = clientOf(r.clientId);
      return r.review == ReviewStatus.needsReview &&
          cl != null &&
          cl.consent.shares(ShareScope.screening);
    }).toList()..sort((a, b) => b.date.compareTo(a.date));

    final followUps = <(ProClient, CareTask)>[];
    for (final p in plans.values) {
      final cl = clientOf(p.clientId);
      if (cl == null) continue;
      for (final t in p.tasks) {
        if (!t.done && t.owner == TaskOwner.clinician) followUps.add((cl, t));
      }
    }
    final drafts = notes.where((n) => !n.locked).toList();
    final consentChanges = clients
        .where((c) => c.consent.status != ConsentStatus.active)
        .toList();
    final lastName = self.name.split(' ').last;
    final hour = now.hour;
    final greeting = hour < 12
        ? 'Good morning'
        : (hour < 17 ? 'Good afternoon' : 'Good evening');

    return ProPage(
      eyebrow: ProFormat.longDay(now),
      title: '$greeting, Dr. $lastName',
      subtitle:
          '${remaining.length} consultations still to come today, ${toReview.length} shared results waiting for your review and ${drafts.length} notes to sign.',
      actions: [
        MfButton.secondary(
          label: 'Open calendar',
          icon: Symbols.calendar_month,
          onPressed: () => context.go(Routes.proAppointments),
        ),
      ],
      children: [
        if (next != null)
          _UpNextCard(
            appointment: next,
            client: clientOf(next.clientId)!,
            now: now,
          ),
        MfAutoGrid(
          minItemWidth: 220,
          gap: responsive(context, phone: 12.0, desktop: 24.0),
          children: [
            ProStat(
              icon: Symbols.calendar_month,
              value:
                  '${today.where((a) => a.status != ProAppointmentStatus.cancelled).length}',
              label: 'Consultations today',
              hint: '${remaining.length} still to come',
              onTap: () => context.go(Routes.proAppointments),
            ),
            ProStat(
              icon: Symbols.fact_check,
              value: '${toReview.length}',
              label: 'Shared results to review',
              hint: 'Screening results, not diagnoses',
              onTap: () => context.go(Routes.proAssessments),
            ),
            ProStat(
              icon: Symbols.event_repeat,
              tone: MfTone.coral,
              value: '${followUps.length}',
              label: 'Follow-ups due',
              hint: 'From your care plans',
              onTap: () => context.go(Routes.proCarePlans),
            ),
            ProStat(
              icon: Symbols.chat,
              tone: MfTone.info,
              value: '$unread',
              label: 'Unread messages',
              hint: 'Secure messaging',
              onTap: () => context.go(Routes.proMessages),
            ),
          ],
        ),
        ProTwoColumn(
          main: [
            _TodayCard(appointments: today, clientOf: clientOf, now: now),
            _ChangedCard(
              clients: clients
                  .where((c) => c.sharedChanged && c.consent.canSee)
                  .toList(),
              toReview: toReview,
              now: now,
            ),
          ],
          side: [
            _FollowUpsCard(items: followUps),
            _NotesToSignCard(drafts: drafts, clientOf: clientOf),
            _ConsentChangesCard(clients: consentChanges),
          ],
        ),
        const PrivacyNote(
          'You see only what each client chooses to share with you, for as long as they share it. Every record you open is written to your access log.',
        ),
      ],
    );
  }
}

class _UpNextCard extends StatelessWidget {
  const _UpNextCard({
    required this.appointment,
    required this.client,
    required this.now,
  });
  final ProAppointment appointment;
  final ProClient client;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final t = context.type;
    final soft = Colors.white.withValues(alpha: .85);
    final ready = appointment.status == ProAppointmentStatus.ready;
    return MfArtPanel(
      art: MfArt.brand,
      radius: 24,
      padding: const EdgeInsets.all(24),
      child: Wrap(
        spacing: 24,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Up next · ${ProFormat.until(appointment.start, now)}'
                      .toUpperCase(),
                  style: t.eyebrow.copyWith(color: soft),
                ),
                const SizedBox(height: 6),
                Semantics(
                  header: true,
                  child: Text(
                    '${client.name} · ${ProFormat.time(appointment.start)}',
                    style: t.h2.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${appointment.type.label} · ${appointment.mode.label} · ${appointment.minutes} min',
                  style: t.body.copyWith(color: soft),
                ),
                if (appointment.clientNote != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    '${client.firstName} wrote: “${appointment.clientNote}”',
                    style: t.bodySmall.copyWith(color: soft),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ConsentBadge(client.consent, long: true, onImage: true),
                    if (ready)
                      const MfBadge(
                        'Join is open',
                        onImage: true,
                        icon: Symbols.videocam,
                      ),
                  ],
                ),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfButton(
                label: 'Review client',
                variant: MfButtonVariant.glass,
                onPressed: () => context.go(Routes.proClient(client.id)),
              ),
              MfButton(
                label: 'Start session',
                icon: Symbols.videocam,
                variant: MfButtonVariant.onImage,
                onPressed: () => context.go(Routes.proSession(appointment.id)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.appointments,
    required this.clientOf,
    required this.now,
  });
  final List<ProAppointment> appointments;
  final ProClient? Function(String) clientOf;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ProSection(
      title: 'Today’s consultations',
      trailing: MfLink(
        'Open calendar',
        icon: Symbols.chevron_right,
        onTap: () => context.go(Routes.proAppointments),
      ),
      child: appointments.isEmpty
          ? const MfEmptyState(
              icon: Symbols.event_available,
              title: 'No consultations today',
              body: 'Your next bookings appear here on the day.',
            )
          : Column(
              children: [
                for (var i = 0; i < appointments.length; i++)
                  ProListLine(
                    first: i == 0,
                    minHeight: 64,
                    child: _agendaRow(
                      context,
                      appointments[i],
                      clientOf(appointments[i].clientId)!,
                      c,
                    ),
                  ),
              ],
            ),
    );
  }

  Widget _agendaRow(
    BuildContext context,
    ProAppointment a,
    ProClient cl,
    MfColors c,
  ) {
    final done = a.status == ProAppointmentStatus.completed;
    final ready = a.status == ProAppointmentStatus.ready;
    final time = SizedBox(
      width: 72,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ProFormat.time(a.start),
            style: context.type.bodySmall.w6.tabular.copyWith(
              color: done ? c.tx2 : c.tx,
            ),
          ),
          Text(
            '${a.minutes} min',
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
    final action = ready
        ? MfButton(
            label: 'Start',
            icon: Symbols.videocam,
            size: MfButtonSize.dense,
            semanticLabel: 'Start session with ${cl.name}',
            onPressed: () => context.go(Routes.proSession(a.id)),
          )
        : (done
              ? MfBadge('Completed', tone: MfTone.ok, icon: Symbols.check)
              : MfBadge(ProFormat.until(a.start, now), tone: MfTone.neutral));
    return LayoutBuilder(
      builder: (context, box) {
        final narrow = box.maxWidth < 420;
        final who = Expanded(
          child: ClientCell(
            client: cl,
            sub: '${a.type.label} · ${a.mode.label}',
          ),
        );
        if (narrow) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [time, who]),
              const SizedBox(height: 8),
              Align(alignment: Alignment.centerRight, child: action),
            ],
          );
        }
        return Row(
          children: [
            time,
            who,
            const SizedBox(width: 8),
            ConsentBadge(cl.consent),
            const SizedBox(width: 12),
            action,
          ],
        );
      },
    );
  }
}

class _ChangedCard extends StatelessWidget {
  const _ChangedCard({
    required this.clients,
    required this.toReview,
    required this.now,
  });
  final List<ProClient> clients;
  final List<ScreeningRecord> toReview;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ProSection(
      title: 'Shared results changed',
      trailing: const SourceBadge(DataSource.questionnaire),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (clients.isEmpty)
            Text(
              'Nothing new since you last looked.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          else
            for (var i = 0; i < clients.length; i++)
              ProListLine(
                first: i == 0,
                minHeight: 60,
                child: _row(context, clients[i]),
              ),
          const SizedBox(height: 8),
          const NotADiagnosisNote(),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, ProClient cl) {
    final c = context.mf;
    ScreeningRecord? r;
    for (final x in toReview) {
      if (x.clientId == cl.id) {
        r = x;
        break;
      }
    }
    final sub = r == null
        ? lastSharedLine(cl, now)
        : '${r.instrument}: ${r.range.label} · ${r.changeText}';
    return MfPressable(
      onTap: () => context.go(Routes.proClient(cl.id)),
      semanticLabel: '${cl.name}. $sub. Open profile',
      pressScale: .99,
      borderRadius: BorderRadius.circular(12),
      child: Row(
        children: [
          Expanded(
            child: ClientCell(client: cl, sub: sub),
          ),
          const SizedBox(width: 8),
          if (r != null) ReviewBadge(r.review),
          const SizedBox(width: 4),
          MfIcon(Symbols.chevron_right, size: 20, color: c.tx3),
        ],
      ),
    );
  }
}

class _FollowUpsCard extends StatelessWidget {
  const _FollowUpsCard({required this.items});
  final List<(ProClient, CareTask)> items;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ProSection(
      title: 'Follow-ups due',
      trailing: MfLink(
        'Care plans',
        onTap: () => context.go(Routes.proCarePlans),
      ),
      child: items.isEmpty
          ? Text(
              'You are up to date.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          : Column(
              children: [
                for (var i = 0; i < items.length; i++)
                  ProListLine(
                    first: i == 0,
                    child: MfListRow(
                      padding: EdgeInsets.zero,
                      leading: MfAvatar(items[i].$1.initials, size: 32),
                      title: items[i].$2.title,
                      subtitle: '${items[i].$1.name} · ${items[i].$2.due}',
                      onTap: () => context.go(Routes.proClient(items[i].$1.id)),
                    ),
                  ),
              ],
            ),
    );
  }
}

class _NotesToSignCard extends StatelessWidget {
  const _NotesToSignCard({required this.drafts, required this.clientOf});
  final List<EncounterNote> drafts;
  final ProClient? Function(String) clientOf;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Consumer(
      builder: (context, ref, _) {
        return ProSection(
          title: 'Notes to sign',
          trailing: MfBadge('${drafts.length} drafts', tone: MfTone.coral),
          child: drafts.isEmpty
              ? Text(
                  'All notes are signed.',
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                )
              : Column(
                  children: [
                    for (var i = 0; i < drafts.length; i++)
                      ProListLine(
                        first: i == 0,
                        child: MfListRow(
                          padding: EdgeInsets.zero,
                          icon: Symbols.edit_note,
                          iconTone: MfTone.coral,
                          title: clientOf(drafts[i].clientId)?.name ?? 'Client',
                          subtitle:
                              '${drafts[i].type.label} · ${ProFormat.short(drafts[i].date)}${drafts[i].aiDraft != null ? ' · AI draft to review' : ''}',
                          onTap: () {
                            ref
                                .read(selectedNoteProvider.notifier)
                                .select(drafts[i].id);
                            context.go(Routes.proNotes);
                          },
                        ),
                      ),
                  ],
                ),
        );
      },
    );
  }
}

class _ConsentChangesCard extends StatelessWidget {
  const _ConsentChangesCard({required this.clients});
  final List<ProClient> clients;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return ProSection(
      title: 'Sharing changes',
      child: clients.isEmpty
          ? Text(
              'Every client’s sharing is active.',
              style: context.type.bodySmall.copyWith(color: c.tx2),
            )
          : Column(
              children: [
                for (var i = 0; i < clients.length; i++)
                  ProListLine(
                    first: i == 0,
                    child: MfPressable(
                      onTap: () => context.go(Routes.proClient(clients[i].id)),
                      semanticLabel:
                          '${clients[i].name}: ${clients[i].consent.status.label}, ${consentDetail(clients[i].consent)}',
                      pressScale: .99,
                      borderRadius: BorderRadius.circular(12),
                      child: Row(
                        children: [
                          Expanded(
                            child: ClientCell(
                              client: clients[i],
                              sub: consentDetail(clients[i].consent),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ConsentBadge(clients[i].consent),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }
}
