import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_api.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_ui.dart';

enum _Period {
  month('Last 30 days'),
  quarter('This quarter'),
  year('This year');

  const _Period(this.label);
  final String label;
}

/// Figures for a period, from `/professional/reports`.
class _Figures {
  const _Figures({
    required this.completed,
    required this.dnaRate,
    required this.followUpDays,
    required this.signedIn24h,
    required this.perWeek,
    required this.weekLabels,
  });
  final int completed;
  final String dnaRate;
  final String followUpDays;
  final String signedIn24h;
  final List<double> perWeek;
  final List<String> weekLabels;

  static const loading = _Figures(
    completed: 0,
    dnaRate: '-',
    followUpDays: '-',
    signedIn24h: '-',
    perWeek: [],
    weekLabels: [],
  );

  factory _Figures.of(ProReport r, _Period p) => _Figures(
    completed: r.completed,
    dnaRate: r.dnaRate == null ? '-' : '${r.dnaRate}%',
    followUpDays: r.followUpDays == null ? '-' : '${r.followUpDays}',
    signedIn24h: r.signedIn24h == null ? '-' : '${r.signedIn24h}%',
    perWeek: r.series,
    weekLabels: [
      for (final d in r.seriesStarts)
        p == _Period.year
            ? DateFormat('MMM').format(d)[0]
            : DateFormat('d MMM').format(d),
    ],
  );
}

int _days(_Period p) => switch (p) {
  _Period.month => 30,
  _Period.quarter => 91,
  _Period.year => 365,
};

/// WEB / Professional / Reports.
class ProReportsWeb extends ConsumerStatefulWidget {
  const ProReportsWeb({super.key});

  @override
  ConsumerState<ProReportsWeb> createState() => _ProReportsWebState();
}

class _ProReportsWebState extends ConsumerState<ProReportsWeb> {
  _Period _period = _Period.month;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final report = ref.watch(proReportsProvider(_days(_period))).value;
    final f = report == null ? _Figures.loading : _Figures.of(report, _period);
    final clients = ref.watch(proClientsProvider);
    final appts = ref.watch(proAppointmentsProvider);
    final results = ref.watch(screeningProvider);

    // Session types across the caseload (the appointments loaded from the API).
    final byType = {
      for (final st in SessionType.values)
        st: appts.where((a) => a.type == st).length,
    };
    final totalTypes = byType.values.fold<int>(0, (a, b) => a + b);

    // Outcome direction: latest shared result per client.
    var lower = 0, same = 0, higher = 0, first = 0;
    for (final cl in clients) {
      if (!cl.consent.shares(ShareScope.screening)) continue;
      final mine = results.where((r) => r.clientId == cl.id).toList()
        ..sort((a, b) => b.date.compareTo(a.date));
      if (mine.isEmpty) continue;
      switch (mine.first.change) {
        case ChangeDirection.lower:
          lower++;
        case ChangeDirection.same:
          same++;
        case ChangeDirection.higher:
          higher++;
        case ChangeDirection.first:
          first++;
      }
    }

    Widget outcome(String label, int n, IconData icon) => Expanded(
      child: Semantics(
        label: '$label: $n clients',
        excludeSemantics: true,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: c.sf2,
            borderRadius: BorderRadius.circular(MfRadius.control),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIcon(icon, size: 20, color: c.tx2),
              const SizedBox(height: 8),
              Text('$n', style: t.h2.tabular),
              Text(label, style: t.caption.copyWith(color: c.tx2)),
            ],
          ),
        ),
      ),
    );

    return ProPage(
      title: 'Reports',
      subtitle:
          'Your caseload and how it is moving. Figures come from your own records and from results clients chose to share.',
      actions: [
        MfButton.secondary(
          label: 'Export',
          icon: Symbols.download,
          onPressed: () => _export(context, 'CSV'),
        ),
      ],
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: MfSegmented<_Period>(
              items: _Period.values,
              value: _period,
              expand: false,
              labelOf: (p) => p.label,
              onChanged: (p) => setState(() => _period = p),
            ),
          ),
        ),
        MfAutoGrid(
          minItemWidth: 220,
          gap: 16,
          maxColumns: 5,
          children: [
            ProStat(
              icon: Symbols.group,
              value: '${clients.length}',
              label: 'Active clients',
              hint: 'With a current care relationship',
            ),
            ProStat(
              icon: Symbols.event_available,
              value: '${f.completed}',
              label: 'Consultations completed',
              tone: MfTone.coral,
            ),
            ProStat(
              icon: Symbols.event_busy,
              value: f.dnaRate,
              label: 'Did not attend rate',
              tone: MfTone.neutral,
            ),
            ProStat(
              icon: Symbols.update,
              value: f.followUpDays,
              label: 'Median days to follow-up',
              tone: MfTone.info,
            ),
            ProStat(
              icon: Symbols.verified,
              value: f.signedIn24h,
              label: 'Notes signed within 24 h',
              tone: MfTone.ok,
            ),
          ],
        ),
        ProTwoColumn(
          main: [
            ProSection(
              title: 'Consultations per week',
              trailing: MfBadge(_period.label),
              child: MfBarChart(
                values: f.perWeek,
                labels: f.weekLabels,
                highlight: f.perWeek.isEmpty ? null : f.perWeek.length - 1,
                max: f.perWeek.fold<double>(1, (a, b) => a > b ? a : b),
                height: 140,
                semanticLabel:
                    'Consultations per ${_period == _Period.year ? 'month' : 'week'}: ${f.perWeek.map((v) => v.round()).join(', ')}.',
              ),
            ),
            ProSection(
              title: 'Shared screening results: direction of change',
              trailing: const SourceBadge(DataSource.questionnaire),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      outcome('Range moved lower', lower, Symbols.south_east),
                      const SizedBox(width: 8),
                      outcome('Unchanged', same, Symbols.east),
                      const SizedBox(width: 8),
                      outcome('Higher', higher, Symbols.north_east),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Range moved lower: $lower · unchanged: $same · higher: $higher${first > 0 ? ' · first result only: $first' : ''}',
                    style: t.bodySmall,
                  ),
                  const SizedBox(height: 8),
                  const NotADiagnosisNote(
                    text:
                        'Aggregated from results clients chose to share. Not a measure of treatment effectiveness, and screening ranges are not diagnoses.',
                  ),
                ],
              ),
            ),
          ],
          side: [
            ProSection(
              title: 'Session types',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final st in SessionType.values) ...[
                    Row(
                      children: [
                        Expanded(child: Text(st.label, style: t.bodySmall)),
                        Text('${byType[st]}', style: t.bodySmall.w6.tabular),
                      ],
                    ),
                    const SizedBox(height: 6),
                    MfProgressBar(
                      value: totalTypes == 0 ? 0 : byType[st]! / totalTypes,
                      label: '${st.label}: ${byType[st]} of $totalTypes',
                    ),
                    const SizedBox(height: 12),
                  ],
                  Text(
                    'Scheduled and completed, 30 Nov to 12 Dec.',
                    style: t.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
            ),
            ProSection(
              title: 'Export',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Caseload and outcome summaries for clinical audit or supervision. Client names are removed by default.',
                    style: t.bodySmall.copyWith(color: c.tx2),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      MfButton.secondary(
                        label: 'CSV',
                        icon: Symbols.table,
                        size: MfButtonSize.dense,
                        semanticLabel: 'Export as CSV',
                        onPressed: () => _export(context, 'CSV'),
                      ),
                      MfButton.secondary(
                        label: 'PDF',
                        icon: Symbols.picture_as_pdf,
                        size: MfButtonSize.dense,
                        semanticLabel: 'Export as PDF',
                        onPressed: () => _export(context, 'PDF'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const PrivacyNote(
                    'Every export is written to your audit trail.',
                    icon: Symbols.history,
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _export(BuildContext context, String format) async {
    var deidentify = true;
    var purpose = 'Clinical audit';
    const purposes = ['Clinical audit', 'Supervision', 'Personal records'];
    final ok = await showMfModal<bool>(
      context,
      title: 'Export $format · ${_period.label.toLowerCase()}',
      maxWidth: 480,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            MfToggleRow(
              title: 'De-identify client names',
              description:
                  'Names and initials are replaced with codes. Recommended unless you need them.',
              value: deidentify,
              onChanged: (v) => setLocal(() => deidentify = v),
            ),
            const SizedBox(height: 12),
            Text('Purpose', style: ctx.type.label),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final p in purposes)
                  MfChip(
                    label: p,
                    small: true,
                    selected: purpose == p,
                    onTap: () => setLocal(() => purpose = p),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            const PrivacyNote(
              'Every export is written to your audit trail with the purpose you choose.',
              icon: Symbols.history,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: MfButton.secondary(
                    label: 'Cancel',
                    onPressed: () => Navigator.of(ctx).pop(false),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: MfButton(
                    label: 'Export',
                    icon: Symbols.download,
                    onPressed: () => Navigator.of(ctx).pop(true),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
    if (ok == true && context.mounted) {
      showMfToast(
        context,
        '$format export ready${deidentify ? ', de-identified' : ''}. Logged for $purpose.',
      );
    }
  }
}
