import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

/// Mean of the first and last seven check-ins in a 28-day series.
(double, double)? _ends(List<double?> s) {
  final v = s.whereType<double>().toList();
  if (v.length < 6) return null;
  final n = v.length < 14 ? v.length ~/ 2 : 7;
  double avg(Iterable<double> x) => x.reduce((a, b) => a + b) / x.length;
  return (avg(v.take(n)), avg(v.skip(v.length - n)));
}

String moodDirection(ProClient c) {
  final e = _ends(c.mood4w);
  if (e == null) return 'Too few check-ins to show a direction';
  final d = e.$2 - e.$1;
  if (d > .25) return 'Self-rated mood rising over 4 weeks';
  if (d < -.25) return 'Self-rated mood lower over 4 weeks';
  return 'Self-rated mood steady over 4 weeks';
}

List<int> _heat(List<double?> s) => [
  for (final v in s)
    v == null
        ? 0
        : (v >= 4
              ? 4
              : v >= 3.4
              ? 3
              : v >= 2.6
              ? 2
              : 1),
];

String _blockedReason(SharingConsent k) => switch (k.status) {
  ConsentStatus.paused => 'Sharing paused',
  ConsentStatus.pending => 'Awaiting consent',
  _ => 'Not shared',
};

/// WEB / Professional / Client Insights.
class ProInsightsWeb extends ConsumerStatefulWidget {
  const ProInsightsWeb({super.key});

  @override
  ConsumerState<ProInsightsWeb> createState() => _ProInsightsWebState();
}

class _ProInsightsWebState extends ConsumerState<ProInsightsWeb> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final clients = ref.watch(proClientsProvider);
    final sharing = clients
        .where((x) => x.consent.shares(ShareScope.trends))
        .toList();
    final blocked = clients
        .where((x) => !x.consent.shares(ShareScope.trends))
        .toList();
    final current = sharing.isEmpty
        ? null
        : sharing.firstWhere(
            (x) => x.id == _selected,
            orElse: () => sharing.first,
          );

    return ProPage(
      title: 'Client insights',
      subtitle:
          'Trends from what clients chose to share with you. Nothing here is a clinical measure unless it is marked as a validated questionnaire.',
      children: [
        // Caseload strip.
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text('Sharing trends with you', style: t.section),
            ),
            const SizedBox(height: 12),
            if (sharing.isEmpty)
              const MfEmptyState(
                icon: Symbols.lock,
                title: 'No client is sharing trends',
                body:
                    'Clients choose what to share for consultations with you. Their trends appear here once they do.',
                tone: MfTone.neutral,
              )
            else
              MfAutoGrid(
                minItemWidth: 220,
                gap: 16,
                maxColumns: 5,
                children: [
                  for (final cl in sharing)
                    MfCard(
                      selected: cl.id == current?.id,
                      onTap: () => setState(() => _selected = cl.id),
                      semanticLabel: '${cl.name}. ${moodDirection(cl)}',
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClientCell(
                            client: cl,
                            sub: consentDetail(cl.consent),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              MfIcon(Symbols.person, size: 16, color: c.tx2),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  moodDirection(cl),
                                  style: t.caption.copyWith(color: c.tx2),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            if (blocked.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'Not available to you'.toUpperCase(),
                style: t.eyebrow.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final cl in blocked)
                    Semantics(
                      label:
                          '${cl.name}: ${_blockedReason(cl.consent)}. Trends hidden.',
                      excludeSemantics: true,
                      child: Container(
                        height: 32,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: c.sf2,
                          borderRadius: BorderRadius.circular(MfRadius.pill),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            MfIcon(Symbols.lock, size: 16, color: c.tx3),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Text(
                                '${cl.name} · ${_blockedReason(cl.consent)}',
                                overflow: TextOverflow.ellipsis,
                                style: t.caption.copyWith(color: c.tx2),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
        if (current != null) _ClientInsights(client: current),
        const PrivacyNote(
          'Only data covered by each client’s current consent is shown. When a client stops sharing, their trends disappear from this page immediately, and every view is written to your access log.',
        ),
      ],
    );
  }
}

class _ClientInsights extends ConsumerWidget {
  const _ClientInsights({required this.client});
  final ProClient client;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final k = client.consent;
    final end = DateTime(2026, 12, 6);
    final start = end.subtract(const Duration(days: 27));
    final mid = end.subtract(const Duration(days: 13));
    final checkIns = client.mood4w.whereType<double>().length;
    final results = ref.watch(clientScreeningProvider(client.id));
    final aiState =
        ref.watch(aiSummaryReviewProvider)[client.id] ??
        (client.aiReviewed ? AiSummaryState.reviewed : AiSummaryState.pending);

    Widget card(String title, DataSource src, Widget body, {String? badge}) =>
        ProSection(
          title: title,
          trailing: SourceBadge(src, text: badge),
          child: body,
        );

    final weeks = ['Wk 1', 'Wk 2', 'Wk 3', 'Wk 4'];

    final cards = <Widget>[
      card(
        'Mood, 4 weeks',
        DataSource.userReported,
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfLineChart(
              series: client.mood4w,
              min: 1,
              max: 5,
              height: 140,
              labels: [
                ProFormat.short(start),
                ProFormat.short(mid),
                ProFormat.short(end),
              ],
              semanticLabel:
                  'Self-rated mood over four weeks for ${client.firstName}. ${moodDirection(client)}.',
            ),
            const SizedBox(height: 8),
            Text(
              '$checkIns check-ins. Self-rated, not a clinical measure.',
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
        ),
      ),
      card(
        'Sleep, weekly average',
        DataSource.userReported,
        client.sleep4w.isEmpty
            ? Text(
                'No sleep entries shared.',
                style: t.bodySmall.copyWith(color: c.tx2),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfBarChart(
                    values: client.sleep4w,
                    labels: weeks,
                    highlight: client.sleep4w.length - 1,
                    max: 9,
                    semanticLabel:
                        'Self-reported sleep per week: ${client.sleep4w.map((v) => '${v.toStringAsFixed(1)} hours').join(', ')}.',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Latest week ${client.sleep4w.last.toStringAsFixed(1)} h a night. From the client’s sleep diary.',
                    style: t.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
      ),
      card(
        'Check-in days',
        DataSource.userReported,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 260),
              child: MfHeatmap(
                levels: _heat(client.mood4w),
                semanticLabel:
                    '$checkIns of 28 days with a check-in. Darker means a higher self-rated mood.',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$checkIns of 28 days. Darker squares are higher self-rated mood. Gaps are not a concern in themselves.',
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
        ),
      ),
      card(
        'Practice minutes',
        DataSource.userReported,
        client.practiceWeeks.isEmpty
            ? Text(
                'No practice shared.',
                style: t.bodySmall.copyWith(color: c.tx2),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  MfBarChart(
                    values: client.practiceWeeks,
                    labels: weeks,
                    highlight: client.practiceWeeks.length - 1,
                    semanticLabel:
                        'Practice minutes per week: ${client.practiceWeeks.map((v) => v.round()).join(', ')}.',
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${client.practiceWeeks.fold<double>(0, (a, b) => a + b).round()} minutes of breathing, meditation and movement in 4 weeks.',
                    style: t.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
      ),
      card(
        'Screening history',
        DataSource.questionnaire,
        !k.shares(ShareScope.screening)
            ? NotSharedState(client: client, what: 'Screening results')
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (results.isEmpty)
                    Text(
                      'No results shared yet.',
                      style: t.bodySmall.copyWith(color: c.tx2),
                    ),
                  for (var i = 0; i < results.length; i++)
                    ProListLine(
                      first: i == 0,
                      child: Row(
                        children: [
                          SizedBox(
                            width: 64,
                            child: Text(
                              ProFormat.short(results[i].date),
                              style: t.caption.copyWith(color: c.tx2).tabular,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              results[i].instrument,
                              style: t.bodySmall.w6,
                            ),
                          ),
                          const SizedBox(width: 8),
                          RangeBadge(results[i].range),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                  const NotADiagnosisNote(),
                ],
              ),
      ),
      if (k.shares(ShareScope.voiceFeatures))
        card(
          'Voice check-in features',
          DataSource.machineFeature,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Speech rate in the last two voice check-ins was slower than ${client.firstName}’s own earlier recordings.',
                style: t.bodySmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Experimental, not validated, and never shown as a probability. Compared only with the client’s own recordings.',
                style: t.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Wrap(
            spacing: 16,
            runSpacing: 12,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: ClientCell(
                        client: client,
                        size: 44,
                        sub:
                            '${client.ageLine}client since ${ProFormat.monthYear(client.since)}',
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        ConsentBadge(k, long: true),
                        MfBadge(consentDetail(k), icon: Symbols.event),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Purpose: ${k.purpose}. ${client.firstName} can change or stop sharing at any time.',
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              MfButton.secondary(
                label: 'Open profile',
                icon: Symbols.person,
                size: MfButtonSize.dense,
                onPressed: () => context.go(Routes.proClient(client.id)),
              ),
            ],
          ),
        ),
        if (k.shares(ShareScope.aiSummary) &&
            client.aiSummary != null &&
            aiState != AiSummaryState.hidden) ...[
          const SizedBox(height: 24),
          AiCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SourceMark(DataSource.aiSummary),
                        const SizedBox(width: 8),
                        Semantics(
                          header: true,
                          child: Text('Trend summary', style: t.section),
                        ),
                      ],
                    ),
                    MfBadge(
                      aiState == AiSummaryState.reviewed
                          ? 'AI summary · reviewed by you'
                          : 'AI summary · needs review',
                      tone: MfTone.cyan,
                      icon: Symbols.auto_awesome,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(client.aiSummary!, style: t.body),
                const SizedBox(height: 8),
                Text(
                  'Written by AI from user-reported check-ins and questionnaire results. A reading aid, not a clinical finding.',
                  style: t.bodySmall.copyWith(color: c.tx2),
                ),
                if (aiState == AiSummaryState.pending) ...[
                  const SizedBox(height: 12),
                  MfButton(
                    label: 'Mark as reviewed',
                    size: MfButtonSize.dense,
                    onPressed: () => ref
                        .read(aiSummaryReviewProvider.notifier)
                        .set(client.id, AiSummaryState.reviewed),
                  ),
                ],
              ],
            ),
          ),
        ],
        const SizedBox(height: 24),
        MfAutoGrid(minItemWidth: 320, maxColumns: 3, children: cards),
      ],
    );
  }
}
