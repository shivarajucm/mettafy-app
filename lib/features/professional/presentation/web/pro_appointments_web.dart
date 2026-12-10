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

/// WEB / Professional / Appointments — day or week time grid with the
/// selected day's agenda and the selected appointment beside it.
class ProAppointmentsWeb extends ConsumerStatefulWidget {
  const ProAppointmentsWeb({super.key});

  @override
  ConsumerState<ProAppointmentsWeb> createState() => _ProAppointmentsWebState();
}

class _ProAppointmentsWebState extends ConsumerState<ProAppointmentsWeb> {
  bool _week = true;
  DateTime? _day;
  String? _selected;

  DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);

  void _shift(int dir) {
    final day = _day!;
    setState(() {
      _day = day.add(Duration(days: _week ? 7 * dir : dir));
      _selected = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final now = ref.watch(proNowProvider);
    final all = ref.watch(proAppointmentsProvider);
    final day = _day ??= _dateOnly(now);
    final weekStart = day.subtract(Duration(days: day.weekday - 1));
    final days = _week
        ? [for (var i = 0; i < 7; i++) weekStart.add(Duration(days: i))]
        : [day];
    final visible = all
        .where((a) => days.any((d) => ProFormat.sameDay(d, a.start)))
        .toList();
    final dayAppts = all.where((a) => ProFormat.sameDay(a.start, day)).toList();

    ProAppointment? selected;
    for (final a in all) {
      if (a.id == _selected) selected = a;
    }
    if (selected == null && dayAppts.isNotEmpty) {
      selected = dayAppts.firstWhere(
        (a) =>
            a.status == ProAppointmentStatus.ready ||
            a.status == ProAppointmentStatus.upcoming,
        orElse: () => dayAppts.first,
      );
    }

    final active = visible
        .where(
          (a) =>
              a.status != ProAppointmentStatus.cancelled &&
              a.status != ProAppointmentStatus.noShow,
        )
        .length;
    final toCome = visible
        .where(
          (a) =>
              a.start.isAfter(now) &&
              a.status != ProAppointmentStatus.cancelled,
        )
        .length;
    final rangeLabel = _week
        ? '${ProFormat.short(days.first)} – ${ProFormat.short(days.last)}'
        : ProFormat.longDay(day);

    final grid = _CalendarCard(
      days: days,
      appointments: visible,
      now: now,
      selectedDay: day,
      selectedId: selected?.id,
      onSelectDay: (d) => setState(() {
        _day = d;
        _selected = null;
      }),
      onSelect: (a) => setState(() {
        _day = _dateOnly(a.start);
        _selected = a.id;
      }),
    );

    final side = [
      _DayAgenda(
        day: day,
        now: now,
        appointments: dayAppts,
        selectedId: selected?.id,
        onSelect: (a) => setState(() => _selected = a.id),
      ),
      if (selected != null) _AppointmentDetail(appointment: selected, now: now),
    ];

    return ProPage(
      title: 'Appointments',
      subtitle:
          '$rangeLabel · $active consultation${active == 1 ? '' : 's'}, $toCome still to come. Times in India Standard Time.',
      actions: [
        MfSegmented<bool>(
          items: const [false, true],
          value: _week,
          expand: false,
          labelOf: (w) => w ? 'Week' : 'Day',
          onChanged: (w) => setState(() => _week = w),
        ),
        MfIconButton(
          icon: Symbols.chevron_left,
          label: _week ? 'Previous week' : 'Previous day',
          variant: MfIconButtonVariant.surface,
          onPressed: () => _shift(-1),
        ),
        MfButton.secondary(
          label: 'Today',
          onPressed: () => setState(() {
            _day = _dateOnly(now);
            _selected = null;
          }),
        ),
        MfIconButton(
          icon: Symbols.chevron_right,
          label: _week ? 'Next week' : 'Next day',
          variant: MfIconButtonVariant.surface,
          onPressed: () => _shift(1),
        ),
      ],
      children: [
        LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 1000) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  grid,
                  for (final s in side) ...[const SizedBox(height: 24), s],
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: grid),
                const SizedBox(width: 24),
                SizedBox(
                  width: 340,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = 0; i < side.length; i++) ...[
                        if (i > 0) const SizedBox(height: 24),
                        side[i],
                      ],
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const PrivacyNote(
          'You see shared summaries for a consultation only while the client’s sharing is active. Opening a consultation is written to your access log.',
        ),
      ],
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────

IconData statusIcon(ProAppointmentStatus s) => switch (s) {
  ProAppointmentStatus.upcoming => Symbols.schedule,
  ProAppointmentStatus.ready => Symbols.videocam,
  ProAppointmentStatus.completed => Symbols.check_circle,
  ProAppointmentStatus.noShow => Symbols.person_off,
  ProAppointmentStatus.cancelled => Symbols.event_busy,
};

MfTone _statusTone(ProAppointmentStatus s) => switch (s) {
  ProAppointmentStatus.upcoming => MfTone.primary,
  ProAppointmentStatus.ready => MfTone.ok,
  ProAppointmentStatus.completed => MfTone.neutral,
  ProAppointmentStatus.noShow => MfTone.neutral,
  ProAppointmentStatus.cancelled => MfTone.neutral,
};

IconData _modeIcon(CareMode m) => switch (m) {
  CareMode.video => Symbols.videocam,
  CareMode.audio => Symbols.call,
  CareMode.inPerson => Symbols.location_on,
  CareMode.chat => Symbols.chat,
};

// ── Calendar ──────────────────────────────────────────────────────────────

const _startHour = 8;
const _endHour = 22;
const _hourH = 52.0;
const _gutter = 56.0;

class _CalendarCard extends ConsumerWidget {
  const _CalendarCard({
    required this.days,
    required this.appointments,
    required this.now,
    required this.selectedDay,
    required this.selectedId,
    required this.onSelectDay,
    required this.onSelect,
  });

  final List<DateTime> days;
  final List<ProAppointment> appointments;
  final DateTime now;
  final DateTime selectedDay;
  final String? selectedId;
  final ValueChanged<DateTime> onSelectDay;
  final ValueChanged<ProAppointment> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final minW = days.length == 1 ? 300.0 : 760.0;
    final gridH = (_endHour - _startHour) * _hourH;

    Widget dayHeader(DateTime d) {
      final today = ProFormat.sameDay(d, now);
      final sel = ProFormat.sameDay(d, selectedDay);
      final count = appointments
          .where((a) => ProFormat.sameDay(a.start, d))
          .length;
      return MfPressable(
        onTap: () => onSelectDay(d),
        selected: sel,
        pressScale: 1,
        semanticLabel:
            '${ProFormat.longDay(d)}${today ? ', today' : ''}, $count appointment${count == 1 ? '' : 's'}',
        borderRadius: BorderRadius.circular(10),
        child: AnimatedContainer(
          duration: MfMotion.micro,
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: sel ? c.soft : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Text(
                ProFormat.day(d).split(' ').first.toUpperCase(),
                style: t.eyebrow.copyWith(color: today ? c.pri : c.tx2),
              ),
              const SizedBox(height: 4),
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: today ? c.pri : Colors.transparent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${d.day}',
                  style: t.cardTitle
                      .copyWith(color: today ? c.onpri : c.tx)
                      .tabular,
                ),
              ),
            ],
          ),
        ),
      );
    }

    Widget dayColumn(DateTime d) {
      final items = appointments
          .where((a) => ProFormat.sameDay(a.start, d))
          .toList();
      final showNow =
          ProFormat.sameDay(d, now) &&
          now.hour >= _startHour &&
          now.hour < _endHour;
      final nowTop = ((now.hour - _startHour) * 60 + now.minute) / 60 * _hourH;
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: ProFormat.sameDay(d, selectedDay)
                    ? c.soft.withValues(alpha: .35)
                    : Colors.transparent,
                border: Border(left: BorderSide(color: c.bd)),
              ),
            ),
          ),
          for (final a in items)
            Positioned(
              top:
                  ((a.start.hour - _startHour) * 60 + a.start.minute) /
                  60 *
                  _hourH,
              left: 3,
              right: 3,
              height: (a.minutes / 60 * _hourH).clamp(24.0, 400.0) - 2,
              child: _ApptBlock(
                appointment: a,
                selected: a.id == selectedId,
                onTap: () => onSelect(a),
              ),
            ),
          if (showNow)
            Positioned(
              top: nowTop - 1,
              left: 0,
              right: 0,
              child: ExcludeSemantics(
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: c.coral,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(child: Container(height: 2, color: c.coral)),
                  ],
                ),
              ),
            ),
        ],
      );
    }

    final body = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(_gutter, 12, 8, 8),
          child: Row(
            children: [for (final d in days) Expanded(child: dayHeader(d))],
          ),
        ),
        MfDivider(),
        SizedBox(
          height: gridH + 16,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(0, 8, 8, 8),
            child: Stack(
              children: [
                // Hour lines.
                for (var h = 0; h <= _endHour - _startHour; h++)
                  Positioned(
                    top: h * _hourH,
                    left: _gutter,
                    right: 0,
                    child: Container(height: 1, color: c.bd),
                  ),
                // Hour labels.
                for (var h = 0; h < _endHour - _startHour; h++)
                  Positioned(
                    top: h * _hourH - 7,
                    left: 0,
                    width: _gutter - 8,
                    child: ExcludeSemantics(
                      child: Text(
                        ProFormat.minutes(
                          (_startHour + h) * 60,
                        ).replaceAll(':00', ''),
                        textAlign: TextAlign.right,
                        style: t.caption.copyWith(color: c.tx3),
                      ),
                    ),
                  ),
                Positioned.fill(
                  left: _gutter,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final d in days) Expanded(child: dayColumn(d)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      semanticLabel: null,
      child: LayoutBuilder(
        builder: (context, box) {
          if (box.maxWidth >= minW) return body;
          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(width: minW, child: body),
          );
        },
      ),
    );
  }
}

class _ApptBlock extends ConsumerWidget {
  const _ApptBlock({
    required this.appointment,
    required this.selected,
    required this.onTap,
  });

  final ProAppointment appointment;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final a = appointment;
    final client = ref.watch(proClientProvider(a.clientId));
    final muted =
        a.status == ProAppointmentStatus.cancelled ||
        a.status == ProAppointmentStatus.noShow;
    final (Color bg, Color fg, Color border) = switch (a.status) {
      ProAppointmentStatus.ready => (c.pri, c.onpri, c.pri),
      ProAppointmentStatus.upcoming => (c.soft, c.tx, c.soft),
      ProAppointmentStatus.completed => (c.sf2, c.tx2, c.sf2),
      _ => (c.sf, c.tx3, c.bd),
    };
    final name = client?.name ?? 'Client';
    return MfPressable(
      onTap: onTap,
      selected: selected,
      pressScale: .98,
      semanticLabel:
          '$name, ${a.type.label}, ${ProFormat.day(a.start)}, ${ProFormat.range(a.start, a.end)}, ${a.status.label}',
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: MfMotion.micro,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? c.fc : border,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (a.status == ProAppointmentStatus.upcoming)
              Container(width: 3, color: c.pri),
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        MfIcon(statusIcon(a.status), size: 12, color: fg),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: t.caption.copyWith(
                              color: fg,
                              fontWeight: FontWeight.w600,
                              decoration: muted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${ProFormat.time(a.start)} · ${a.status.label}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: t.caption.copyWith(color: fg, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Agenda and detail ─────────────────────────────────────────────────────

class _DayAgenda extends ConsumerWidget {
  const _DayAgenda({
    required this.day,
    required this.now,
    required this.appointments,
    required this.selectedId,
    required this.onSelect,
  });

  final DateTime day;
  final DateTime now;
  final List<ProAppointment> appointments;
  final String? selectedId;
  final ValueChanged<ProAppointment> onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final today = ProFormat.sameDay(day, now);
    return ProSection(
      title: today ? 'Today · ${ProFormat.day(day)}' : ProFormat.longDay(day),
      trailing: MfBadge('${appointments.length} booked'),
      gap: 8,
      child: appointments.isEmpty
          ? const MfEmptyState(
              icon: Symbols.event_available,
              title: 'Nothing booked',
              body:
                  'No consultations on this day. Open slots follow your availability.',
            )
          : Column(
              children: [
                for (var i = 0; i < appointments.length; i++)
                  Builder(
                    builder: (context) {
                      final a = appointments[i];
                      final client = ref.watch(proClientProvider(a.clientId));
                      if (client == null) return const SizedBox.shrink();
                      final sel = a.id == selectedId;
                      return MfPressable(
                        onTap: () => onSelect(a),
                        selected: sel,
                        pressScale: .99,
                        semanticLabel:
                            '${ProFormat.time(a.start)}, ${client.name}, ${a.type.label}, ${a.status.label}',
                        borderRadius: BorderRadius.circular(12),
                        child: AnimatedContainer(
                          duration: MfMotion.micro,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: sel ? c.soft : Colors.transparent,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              SizedBox(
                                width: 64,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      ProFormat.time(a.start),
                                      style: context.type.bodySmall.w6.tabular,
                                    ),
                                    Text(
                                      '${a.minutes} min',
                                      style: context.type.caption.copyWith(
                                        color: c.tx2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: ClientCell(
                                  client: client,
                                  sub: a.type.label,
                                ),
                              ),
                              const SizedBox(width: 8),
                              MfIcon(
                                statusIcon(a.status),
                                size: 18,
                                color: a.status == ProAppointmentStatus.ready
                                    ? c.okt
                                    : c.tx2,
                                label: a.status.label,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            ),
    );
  }
}

class _AppointmentDetail extends ConsumerWidget {
  const _AppointmentDetail({required this.appointment, required this.now});
  final ProAppointment appointment;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final a = appointment;
    final client = ref.watch(proClientProvider(a.clientId));
    if (client == null) return const SizedBox.shrink();
    final startable = a.canStart && ProFormat.sameDay(a.start, now);

    Widget info(IconData i, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          MfIcon(i, size: 18, color: c.tx2),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: t.bodySmall)),
        ],
      ),
    );

    final Widget primary;
    if (startable) {
      primary = MfButton(
        label: 'Start session',
        icon: Symbols.videocam,
        expand: true,
        onPressed: () => context.go(Routes.proSession(a.id)),
      );
    } else if (a.status == ProAppointmentStatus.completed) {
      primary = MfButton.soft(
        label: 'Open clinical notes',
        icon: Symbols.clinical_notes,
        expand: true,
        onPressed: () => context.go(Routes.proNotes),
      );
    } else if (a.status == ProAppointmentStatus.upcoming) {
      primary = MfButton(
        label: 'Join opens on ${ProFormat.day(a.start)}',
        icon: Symbols.videocam,
        expand: true,
      );
    } else {
      primary = MfButton.secondary(
        label: 'Offer a new time',
        icon: Symbols.event_repeat,
        expand: true,
        onPressed: () => context.go(Routes.proMessages),
      );
    }

    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text('Appointment', style: t.section),
                ),
              ),
              MfBadge(
                a.status.label,
                tone: _statusTone(a.status),
                icon: statusIcon(a.status),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClientCell(
            client: client,
            size: 44,
            sub: '${client.ageLine}${client.languages.join(', ')}',
          ),
          const SizedBox(height: 12),
          info(Symbols.event, ProFormat.longDay(a.start)),
          info(
            Symbols.schedule,
            a.start.isAfter(now)
                ? '${ProFormat.range(a.start, a.end)} · ${ProFormat.until(a.start, now)}'
                : ProFormat.range(a.start, a.end),
          ),
          info(_modeIcon(a.mode), '${a.mode.label} · ${a.type.label}'),
          if (a.clientNote != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: c.sf2,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SourceBadge(
                    DataSource.userReported,
                    text: 'User-reported · what to talk about',
                  ),
                  const SizedBox(height: 8),
                  Text('“${a.clientNote}”', style: t.bodySmall),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: ConsentBadge(client.consent, long: true),
          ),
          const SizedBox(height: 4),
          Text(
            consentDetail(client.consent),
            style: t.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 20),
          primary,
          if (startable) ...[
            const SizedBox(height: 6),
            Text(
              'Join opens 10 minutes before the start. The call is not recorded.',
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              MfButton.secondary(
                label: 'Client profile',
                size: MfButtonSize.dense,
                icon: Symbols.person,
                onPressed: () => context.go(Routes.proClient(client.id)),
              ),
              MfButton.ghost(
                label: 'Message',
                size: MfButtonSize.dense,
                icon: Symbols.chat,
                onPressed: () => context.go(Routes.proMessages),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
