import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

const _dayNames = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

String _rangeText(TimeRange r) =>
    '${ProFormat.minutes(r.startMinutes)} – ${ProFormat.minutes(r.endMinutes)}';

/// WEB / Professional / Availability — weekly hours, exceptions, session
/// types and fees, booking rules. A save bar appears once anything changes.
class ProAvailabilityWeb extends ConsumerWidget {
  const ProAvailabilityWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(availabilityProvider);
    final n = ref.read(availabilityProvider.notifier);
    final weeklyHours = s.week.fold<int>(
      0,
      (sum, d) =>
          sum + d.fold(0, (x, r) => x + (r.endMinutes - r.startMinutes)),
    );

    return Column(
      children: [
        Expanded(
          child: ProPage(
            title: 'Availability',
            subtitle:
                'When clients can book you. Changes apply to new bookings only; existing appointments stay as they are.',
            actions: [
              MfBadge(
                '${(weeklyHours / 60).toStringAsFixed(1)} h a week',
                tone: MfTone.primary,
                icon: Symbols.schedule,
              ),
            ],
            children: [
              ProTwoColumn(
                breakpoint: 940,
                main: const [_WeeklyHours(), _SessionTypes()],
                side: const [_BookingRules(), _Exceptions()],
              ),
              const PrivacyNote(
                'Times are in India Standard Time (UTC+5:30). Clients see open slots in their own time zone. If a new exception overlaps a booking, you will be asked to offer the client a new time.',
                icon: Symbols.public,
              ),
            ],
          ),
        ),
        AnimatedSwitcher(
          duration: context.motion(MfMotion.component),
          child: s.dirty
              ? _SaveBar(
                  key: const ValueKey('save'),
                  onSave: () {
                    n.save();
                    showMfToast(context, 'Availability saved');
                  },
                  onDiscard: n.discard,
                )
              : const SizedBox.shrink(key: ValueKey('none')),
        ),
      ],
    );
  }
}

class _SaveBar extends StatelessWidget {
  const _SaveBar({super.key, required this.onSave, required this.onDiscard});
  final VoidCallback onSave;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: c.sf,
          border: Border(top: BorderSide(color: c.bd)),
          boxShadow: context.sh2,
        ),
        child: Row(
          children: [
            MfIcon(Symbols.edit, size: 20, color: c.tx2),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Unsaved changes',
                maxLines: 2,
                style: context.type.bodySmall.w5,
              ),
            ),
            MfButton.ghost(
              label: 'Discard',
              size: MfButtonSize.dense,
              onPressed: onDiscard,
            ),
            const SizedBox(width: 8),
            MfButton(
              label: 'Save',
              size: MfButtonSize.dense,
              onPressed: onSave,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Weekly hours ──────────────────────────────────────────────────────────

class _WeeklyHours extends ConsumerWidget {
  const _WeeklyHours();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(availabilityProvider);
    return ProSection(
      title: 'Weekly hours',
      trailing: const MfBadge(
        'Shown to clients as open slots',
        icon: Symbols.visibility,
      ),
      gap: 4,
      child: Column(
        children: [
          for (var i = 0; i < 7; i++)
            ProListLine(
              first: i == 0,
              minHeight: 56,
              child: _DayRow(day: i, ranges: s.week[i]),
            ),
        ],
      ),
    );
  }
}

class _DayRow extends ConsumerWidget {
  const _DayRow({required this.day, required this.ranges});
  final int day;
  final List<TimeRange> ranges;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final n = ref.read(availabilityProvider.notifier);
    final on = ranges.isNotEmpty;
    final name = _dayNames[day];

    final chips = Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (!on)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              'Unavailable',
              style: context.type.bodySmall.copyWith(color: c.tx3),
            ),
          ),
        for (final r in ranges)
          _RangeChip(
            text: _rangeText(r),
            removeLabel: 'Remove ${_rangeText(r)} on $name',
            onRemove: () => n.setDay(day, ranges.where((x) => x != r).toList()),
          ),
        if (on)
          MfChip(
            label: 'Add hours',
            icon: Symbols.add,
            small: true,
            onTap: () => _addHours(context, ref, day, ranges),
          ),
      ],
    );

    final head = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        MfToggle(
          value: on,
          label: '$name available',
          onChanged: (v) => n.setDay(
            day,
            v ? const [TimeRange(9 * 60 + 30, 13 * 60)] : const [],
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 96,
          child: Text(name, style: context.type.bodySmall.w6),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        if (box.maxWidth < 480) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [head, const SizedBox(height: 8), chips],
          );
        }
        return Row(
          children: [
            head,
            const SizedBox(width: 12),
            Expanded(child: chips),
          ],
        );
      },
    );
  }
}

class _RangeChip extends StatelessWidget {
  const _RangeChip({
    required this.text,
    required this.removeLabel,
    required this.onRemove,
  });
  final String text;
  final String removeLabel;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Container(
      height: 32,
      padding: const EdgeInsets.only(left: 12, right: 2),
      decoration: BoxDecoration(
        color: c.soft,
        borderRadius: BorderRadius.circular(MfRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: context.type.bodySmall
                .copyWith(color: c.pri, fontWeight: FontWeight.w500)
                .tabular,
          ),
          MfIconButton(
            icon: Symbols.close,
            label: removeLabel,
            size: 28,
            iconSize: 16,
            color: c.pri,
            onPressed: onRemove,
          ),
        ],
      ),
    );
  }
}

Future<void> _addHours(
  BuildContext context,
  WidgetRef ref,
  int day,
  List<TimeRange> ranges,
) {
  const starts = [
    8 * 60,
    9 * 60,
    9 * 60 + 30,
    10 * 60,
    12 * 60,
    14 * 60,
    16 * 60,
    18 * 60,
    20 * 60,
  ];
  const lengths = [60, 120, 180, 240];
  var start = 14 * 60;
  var len = 120;
  return showMfModal<void>(
    context,
    title: 'Add hours · ${_dayNames[day]}',
    maxWidth: 460,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) {
        final c = ctx.mf;
        final r = TimeRange(start, start + len);
        String? error;
        if (r.endMinutes > 22 * 60) {
          error =
              'Ends after 10 pm. Choose an earlier start or a shorter block.';
        } else if (ranges.any(
          (x) => r.startMinutes < x.endMinutes && x.startMinutes < r.endMinutes,
        )) {
          error = 'Overlaps hours you already offer on this day.';
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Starts', style: ctx.type.label),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final s in starts)
                  MfChip(
                    label: ProFormat.minutes(s),
                    small: true,
                    selected: s == start,
                    onTap: () => set(() => start = s),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Length', style: ctx.type.label),
            const SizedBox(height: 8),
            MfSegmented<int>(
              items: lengths,
              value: len,
              labelOf: (m) => '${m ~/ 60} h',
              onChanged: (m) => set(() => len = m),
            ),
            const SizedBox(height: 16),
            Text(
              error ?? _rangeText(r),
              style: ctx.type.bodySmall.copyWith(
                color: error == null ? c.tx : c.errt,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            MfButton(
              label: 'Add hours',
              expand: true,
              onPressed: error != null
                  ? null
                  : () {
                      final next = [...ranges, r]
                        ..sort(
                          (a, b) => a.startMinutes.compareTo(b.startMinutes),
                        );
                      ref.read(availabilityProvider.notifier).setDay(day, next);
                      Navigator.of(ctx).pop();
                    },
            ),
          ],
        );
      },
    ),
  );
}

// ── Session types and fees ────────────────────────────────────────────────

class _SessionTypes extends ConsumerWidget {
  const _SessionTypes();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(availabilityProvider);
    final n = ref.read(availabilityProvider.notifier);
    final c = context.mf;
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
            child: Semantics(
              header: true,
              child: Text(
                'Session types and fees',
                style: context.type.section,
              ),
            ),
          ),
          ProTable(
            label: 'Session types and fees',
            minWidth: 600,
            columns: const [
              ProColumn('Session type', flex: 1.7),
              ProColumn('Length', flex: .7),
              ProColumn('Modes', flex: 1.5),
              ProColumn('Fee', flex: .8, alignEnd: true),
              ProColumn('Offered', flex: .8, alignEnd: true),
            ],
            rows: [
              for (final o in s.offerings)
                ProRow(
                  semanticLabel:
                      '${o.type.label}, ${o.type.minutes} minutes, ${o.modes.map((m) => m.label).join(', ')}, ${ProFormat.inr(o.feeInr)}, ${o.enabled ? 'offered' : 'not offered'}',
                  cells: [
                    Text(
                      o.type.label,
                      style: context.type.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                        color: o.enabled ? c.tx : c.tx3,
                      ),
                    ),
                    Text(
                      '${o.type.minutes} min',
                      style: context.type.bodySmall.tabular,
                    ),
                    Text(
                      o.modes.map((m) => m.label).join(' · '),
                      maxLines: 2,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                    Text(
                      ProFormat.inr(o.feeInr),
                      style: context.type.bodySmall.w6.tabular,
                    ),
                    MfToggle(
                      value: o.enabled,
                      label: 'Offer ${o.type.label}',
                      onChanged: (v) => n.setOffering(o.copyWith(enabled: v)),
                    ),
                  ],
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
            child: Text(
              'Clients see the fee and length before they book. Payments and refunds follow the cancellation policy in Settings.',
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Booking rules ─────────────────────────────────────────────────────────

class _BookingRules extends ConsumerWidget {
  const _BookingRules();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(availabilityProvider);
    final n = ref.read(availabilityProvider.notifier);

    Widget rule(String title, String hint, Widget control) => Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: context.type.label),
          Text(
            hint,
            style: context.type.caption.copyWith(color: context.mf.tx2),
          ),
          const SizedBox(height: 8),
          control,
        ],
      ),
    );

    return ProSection(
      title: 'Booking rules',
      child: Column(
        children: [
          rule(
            'Break between sessions',
            'Time kept free for notes after each consultation',
            MfSegmented<int>(
              items: const [0, 10, 15, 30],
              value: s.bufferMinutes,
              labelOf: (v) => '$v min',
              onChanged: (v) => n.setRules(buffer: v),
            ),
          ),
          rule(
            'Minimum notice',
            'How soon before a slot clients can book it',
            MfSegmented<int>(
              items: const [2, 12, 24, 48],
              value: s.noticeHours,
              labelOf: (v) => '$v h',
              onChanged: (v) => n.setRules(notice: v),
            ),
          ),
          rule(
            'Booking window',
            'How far ahead clients can book',
            MfSegmented<int>(
              items: const [2, 4, 6, 8],
              value: s.windowWeeks,
              labelOf: (v) => '$v wk',
              onChanged: (v) => n.setRules(window: v),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Exceptions ────────────────────────────────────────────────────────────

class _Exceptions extends ConsumerWidget {
  const _Exceptions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(availabilityProvider);
    final n = ref.read(availabilityProvider.notifier);
    final c = context.mf;
    return ProSection(
      title: 'Time off and exceptions',
      gap: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (s.exceptions.isEmpty)
            const MfEmptyState(
              icon: Symbols.event_available,
              title: 'No exceptions',
              body: 'Your weekly hours apply every week.',
            ),
          for (var i = 0; i < s.exceptions.length; i++)
            ProListLine(
              first: i == 0,
              child: Row(
                children: [
                  const MfIconTile(
                    Symbols.event_busy,
                    size: MfTileSize.small,
                    tone: MfTone.neutral,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${ProFormat.day(s.exceptions[i].date)} · ${s.exceptions[i].reason}',
                          style: context.type.bodySmall.w6,
                        ),
                        Text(
                          s.exceptions[i].range == null
                              ? 'Unavailable all day'
                              : 'Unavailable ${_rangeText(s.exceptions[i].range!)}',
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                  MfIconButton(
                    icon: Symbols.delete,
                    label:
                        'Remove ${s.exceptions[i].reason} on ${ProFormat.day(s.exceptions[i].date)}',
                    size: 36,
                    iconSize: 20,
                    color: c.tx2,
                    onPressed: () => n.removeException(s.exceptions[i]),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: MfButton.ghost(
              label: 'Add exception',
              icon: Symbols.add,
              size: MfButtonSize.dense,
              onPressed: () => _addException(context, ref),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> _addException(BuildContext context, WidgetRef ref) {
  final now = ref.read(proNowProvider);
  final base = DateTime(now.year, now.month, now.day);
  final dates = [for (var i = 1; i <= 21; i++) base.add(Duration(days: i))];
  var date = dates.first;
  var allDay = true;
  final reason = TextEditingController(text: 'Leave');
  return showMfModal<void>(
    context,
    title: 'Add time off',
    maxWidth: 520,
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, set) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Date', style: ctx.type.label),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final d in dates)
                  MfChip(
                    label: ProFormat.day(d),
                    small: true,
                    selected: d == date,
                    onTap: () => set(() => date = d),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            MfToggleRow(
              title: 'All day',
              description: allDay
                  ? 'No bookings on this date'
                  : 'Afternoon and evening blocked (2 pm – 8 pm)',
              value: allDay,
              onChanged: (v) => set(() => allDay = v),
            ),
            const SizedBox(height: 12),
            MfTextField(
              label: 'Reason (only you see this)',
              controller: reason,
            ),
            const SizedBox(height: 20),
            MfButton(
              label: 'Add time off',
              expand: true,
              onPressed: () {
                ref
                    .read(availabilityProvider.notifier)
                    .addException(
                      AvailabilityException(
                        date: date,
                        reason: reason.text.trim().isEmpty
                            ? 'Unavailable'
                            : reason.text.trim(),
                        range: allDay
                            ? null
                            : const TimeRange(14 * 60, 20 * 60),
                      ),
                    );
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    ),
  ).whenComplete(reason.dispose);
}
