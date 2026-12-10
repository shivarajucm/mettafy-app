import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/admin_models.dart';
import '../../data/admin_providers.dart';
import '../shared/admin_async.dart';
import '../shared/admin_layout.dart';
import '../shared/admin_table.dart';

/// WEB / Admin / Analytics — aggregated, privacy-protected product metrics.
/// Nothing here can identify a person: any group of fewer than 20 people
/// arrives from the server without a number and is shown as "fewer than
/// 20", never rounded down.
class AdminAnalyticsWeb extends ConsumerWidget {
  const AdminAnalyticsWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final range = ref.watch(analyticsRangeProvider);
    final value = ref.watch(analyticsProvider);

    return AdminPage(
      title: 'Analytics',
      subtitle:
          'How Mettafy is used, in aggregate. No individual can be '
          'picked out from anything on this page.',
      actions: [
        Semantics(
          label: 'Date range',
          child: MfSegmented<AnalyticsRange>(
            items: AnalyticsRange.values,
            value: range,
            labelOf: (r) => r.label,
            expand: false,
            onChanged: ref.read(analyticsRangeProvider.notifier).set,
          ),
        ),
      ],
      children: [
        const MfBanner(
          icon: Symbols.shield_person,
          tone: MfTone.neutral,
          title: 'Aggregated and privacy-protected',
          body:
              'Groups smaller than $reportingThreshold people are never '
              'shown, only “fewer than $reportingThreshold”. Clinical answers '
              'and conversation content are never used for analytics.',
        ),
        AdminAsync<AdminAnalytics>(
          value: value,
          onRetry: () => ref.invalidate(analyticsProvider),
          skeletonRows: 6,
          data: (a) => _AnalyticsBody(data: a),
        ),
      ],
    );
  }
}

class _AnalyticsBody extends StatelessWidget {
  const _AnalyticsBody({required this.data});
  final AdminAnalytics data;

  @override
  Widget build(BuildContext context) {
    final s = data.series;
    final last = s.isEmpty ? null : s.last;
    final labels = [for (final w in s) w.label];

    List<double?> seriesOf(KCell Function(AnalyticsWeek) cell) => [
      for (final w in s) cell(w).value?.toDouble(),
    ];
    double top(List<double?> v) =>
        math.max(20, v.whereType<double>().fold<double>(0, math.max) * 1.2);
    String describe(String what, KCell Function(AnalyticsWeek) cell) =>
        '$what per week: ${[for (final w in s) '${w.label} ${cell(w).display}'].join(', ')}';

    final signups = seriesOf((w) => w.signups);
    final checkIns = seriesOf((w) => w.checkInParticipants);
    final practice = seriesOf((w) => w.practiceParticipants);
    final hidden = signups.every((v) => v == null);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfAutoGrid(
          minItemWidth: 200,
          gap: 16,
          children: [
            AdminKpi(
              label: 'Sign-ups this week',
              value: last?.signups.display ?? '—',
              icon: Symbols.person_add,
            ),
            AdminKpi(
              label: 'Members who checked in this week',
              value: last?.checkInParticipants.display ?? '—',
              icon: Symbols.mood,
              tone: MfTone.cyan,
              note: last?.checkIns == null
                  ? 'Check-in count hidden for small groups'
                  : '${last!.checkIns} check-ins',
            ),
            AdminKpi(
              label: 'Members who practised this week',
              value: last?.practiceParticipants.display ?? '—',
              icon: Symbols.self_improvement,
              tone: MfTone.ok,
              note: last?.practiceMinutes == null
                  ? 'Minutes hidden for small groups'
                  : '${last!.practiceMinutes} practice minutes',
            ),
            AdminKpi(
              label: 'Appointment groups',
              value: '${data.appointments.length}',
              icon: Symbols.event_available,
              tone: MfTone.coral,
              note: 'By status, over ${data.weeks} weeks',
            ),
          ],
        ),
        const SizedBox(height: 24),
        if (hidden)
          const MfBanner(
            icon: Symbols.visibility_off,
            tone: MfTone.neutral,
            title: 'Every weekly group is below the threshold',
            body:
                'Charts fill in once a week has at least 20 people in it. '
                'Gaps in a chart are weeks with fewer than 20.',
          )
        else
          AdminTwoUp(
            left: AdminCard(
              title: 'Sign-ups per week',
              subtitle: 'Gaps are weeks with fewer than 20 sign-ups.',
              child: MfLineChart(
                series: signups,
                labels: labels,
                max: top(signups),
                height: 180,
                semanticLabel: describe('Sign-ups', (w) => w.signups),
              ),
            ),
            right: AdminCard(
              title: 'Check-in participation',
              subtitle: 'Members with at least one check-in that week.',
              child: MfLineChart(
                series: checkIns,
                secondary: practice,
                labels: labels,
                max: top([...checkIns, ...practice]),
                height: 180,
                semanticLabel: describe(
                  'Members checking in',
                  (w) => w.checkInParticipants,
                ),
              ),
            ),
          ),
        const SizedBox(height: 24),
        AdminTwoUp(
          left: AdminCard(
            title: 'Screenings by instrument and band',
            subtitle: 'People with a result in this range.',
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: AdminTable<ScreeningRow>(
              flat: true,
              semanticLabel: 'Screenings by instrument and band',
              rows: data.screenings,
              minWidth: 360,
              stackBelow: 360,
              emptyTitle: 'No screenings in this range',
              emptyBody: 'Results appear here as aggregated counts.',
              rowLabel: (r) =>
                  '${r.instrument.toUpperCase()}, ${adminHumanise(r.band)}, '
                  '${r.people.display} people',
              columns: [
                AdminColumn(
                  'Instrument',
                  flex: 1.1,
                  cell: (_, r) => Text(r.instrument.toUpperCase()),
                ),
                AdminColumn(
                  'Band',
                  flex: 1.2,
                  cell: (_, r) =>
                      AdminCellText(adminHumanise(r.band), muted: true),
                ),
                AdminColumn(
                  'People',
                  flex: 1.2,
                  cell: (_, r) => _Cell(r.people),
                ),
              ],
            ),
          ),
          right: AdminCard(
            title: 'Appointments by status',
            subtitle: 'Bookings with a start date in this range.',
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: AdminTable<AppointmentRow>(
              flat: true,
              semanticLabel: 'Appointments by status',
              rows: data.appointments,
              minWidth: 360,
              stackBelow: 360,
              emptyTitle: 'No appointments in this range',
              emptyBody: 'Bookings appear here as aggregated counts.',
              rowLabel: (r) =>
                  '${adminHumanise(r.status)}, ${r.people.display} people',
              columns: [
                AdminColumn(
                  'Status',
                  flex: 1.3,
                  cell: (_, r) => Text(adminHumanise(r.status)),
                ),
                AdminColumn(
                  'People',
                  flex: 1.2,
                  cell: (_, r) => _Cell(r.people),
                ),
                AdminColumn(
                  'Appointments',
                  flex: 1,
                  cell: (_, r) => _Value(r.appointments?.toString()),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell(this.cell);
  final KCell cell;

  @override
  Widget build(BuildContext context) => AdminCellText(
    cell.suppressed ? 'Fewer than 20' : cell.display,
    tabular: true,
    muted: cell.suppressed,
  );
}

class _Value extends StatelessWidget {
  const _Value(this.value);
  final String? value;

  @override
  Widget build(BuildContext context) {
    if (value == null) {
      return const AdminCellText('Hidden', muted: true);
    }
    return AdminCellText(value!, tabular: true);
  }
}
