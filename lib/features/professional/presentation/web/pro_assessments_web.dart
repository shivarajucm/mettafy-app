import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

enum _Filter { needsReview, reviewed, all }

/// WEB / Professional / Assessments — the inbox of screening results that
/// clients have shared, with review status. Results from clients who have
/// paused sharing are counted but never shown.
class ProAssessmentsWeb extends ConsumerStatefulWidget {
  const ProAssessmentsWeb({super.key});

  @override
  ConsumerState<ProAssessmentsWeb> createState() => _ProAssessmentsWebState();
}

class _ProAssessmentsWebState extends ConsumerState<ProAssessmentsWeb> {
  _Filter _filter = _Filter.needsReview;
  String _query = '';
  String? _selected;

  bool _matches(ScreeningRecord r, _Filter f) => switch (f) {
    _Filter.needsReview => r.review == ReviewStatus.needsReview,
    _Filter.reviewed => r.review != ReviewStatus.needsReview,
    _Filter.all => true,
  };

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final all = ref.watch(screeningProvider);

    ProClient? clientOf(String id) => ref.watch(proClientProvider(id));

    final visible = <ScreeningRecord>[];
    final hiddenBy = <String, int>{};
    for (final r in all) {
      final cl = clientOf(r.clientId);
      if (cl == null) continue;
      if (cl.consent.shares(ShareScope.screening)) {
        visible.add(r);
      } else {
        hiddenBy[cl.name] = (hiddenBy[cl.name] ?? 0) + 1;
      }
    }
    visible.sort(
      (a, b) => (b.sharedOn ?? b.date).compareTo(a.sharedOn ?? a.date),
    );

    final q = _query.trim().toLowerCase();
    final rows = visible
        .where((r) => _matches(r, _filter))
        .where(
          (r) =>
              q.isEmpty ||
              clientOf(r.clientId)!.name.toLowerCase().contains(q) ||
              r.instrument.toLowerCase().contains(q),
        )
        .toList();

    ScreeningRecord? current;
    for (final r in visible) {
      if (r.id == _selected) current = r;
    }
    current ??= rows.isNotEmpty ? rows.first : null;

    String count(_Filter f) => '${visible.where((r) => _matches(r, f)).length}';
    String label(_Filter f) => switch (f) {
      _Filter.needsReview => 'Needs review',
      _Filter.reviewed => 'Reviewed',
      _Filter.all => 'All',
    };

    final toolbar = Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final f in _Filter.values)
          MfChip(
            label: '${label(f)}  ${count(f)}',
            small: true,
            selected: _filter == f,
            onTap: () => setState(() => _filter = f),
          ),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 280),
          child: MfSearchField(
            hint: 'Search client or instrument',
            label: 'Search shared results',
            dense: true,
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
      ],
    );

    final table = MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ProTable(
            label: 'Shared screening results',
            minWidth: 680,
            columns: const [
              ProColumn('Client', flex: 1.6),
              ProColumn('Instrument', flex: 1.1),
              ProColumn('Date', flex: .9),
              ProColumn('Range', flex: 1.3),
              ProColumn('Change', flex: 1.5),
              ProColumn('Review', flex: 1.4),
            ],
            empty: MfEmptyState(
              icon: Symbols.inbox,
              title: _filter == _Filter.needsReview
                  ? 'Nothing waiting for review'
                  : 'No results match',
              body: _filter == _Filter.needsReview
                  ? 'New results appear here when a client shares them with you.'
                  : 'Try a different filter or search.',
              dashed: false,
            ),
            rows: [
              for (final r in rows)
                ProRow(
                  selected: r.id == current?.id,
                  onTap: () => setState(() => _selected = r.id),
                  semanticLabel:
                      '${clientOf(r.clientId)!.name}, ${r.instrument}, ${ProFormat.date(r.date)}, ${r.range.label}, ${r.changeText}, ${r.review.label}',
                  cells: [
                    ClientCell(client: clientOf(r.clientId)!),
                    Text(r.instrument, style: t.bodySmall.w6),
                    Text(ProFormat.short(r.date), style: t.bodySmall.tabular),
                    RangeBadge(r.range),
                    Row(
                      children: [
                        MfIcon(r.changeIcon, size: 18, color: c.tx2),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            r.changeText,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: t.bodySmall.copyWith(color: c.tx2),
                          ),
                        ),
                      ],
                    ),
                    ReviewBadge(r.review),
                  ],
                ),
            ],
          ),
          if (hiddenBy.isNotEmpty)
            Container(
              color: c.sf2,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  MfIcon(Symbols.lock, size: 18, color: c.tx2),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      [
                        for (final e in hiddenBy.entries)
                          '${e.value} ${e.value == 1 ? 'result' : 'results'} hidden: sharing paused by ${e.key}',
                      ].join(' · '),
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Text(
              'Showing ${rows.length} of ${visible.length} shared results',
              style: t.caption.copyWith(color: c.tx2),
            ),
          ),
        ],
      ),
    );

    final cur = current;
    final detail = cur == null
        ? const SizedBox.shrink()
        : _ResultDetail(
            record: cur,
            client: clientOf(cur.clientId)!,
            history:
                visible
                    .where(
                      (r) =>
                          r.clientId == cur.clientId &&
                          r.instrument == cur.instrument &&
                          r.id != cur.id,
                    )
                    .toList()
                  ..sort((a, b) => b.date.compareTo(a.date)),
          );

    return ProPage(
      title: 'Assessments',
      subtitle:
          'Screening results your clients have chosen to share with you. Review each one before the next session.',
      children: [
        toolbar,
        LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 980) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [table, const SizedBox(height: 24), detail],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: table),
                const SizedBox(width: 24),
                SizedBox(width: 360, child: detail),
              ],
            );
          },
        ),
        const PrivacyNote(
          'You see only results a client shares for consultations with you. Opening a result is written to the audit trail.',
        ),
      ],
    );
  }
}

class _ResultDetail extends ConsumerWidget {
  const _ResultDetail({
    required this.record,
    required this.client,
    required this.history,
  });

  final ScreeningRecord record;
  final ProClient client;
  final List<ScreeningRecord> history;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final n = ref.read(screeningProvider.notifier);
    return Semantics(
      container: true,
      label: 'Result detail',
      child: MfCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.spaceBetween,
              children: [
                const SourceBadge(DataSource.questionnaire),
                ReviewBadge(record.review),
              ],
            ),
            const SizedBox(height: 12),
            ClientCell(
              client: client,
              size: 36,
              sub: '${client.ageLine}${client.languages.join(', ')}',
            ),
            const SizedBox(height: 16),
            Semantics(
              header: true,
              child: Text(record.instrument, style: t.h3),
            ),
            Text(
              ProFormat.date(record.date),
              style: t.bodySmall.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 16),
            Semantics(
              label: 'Range: ${record.range.label}',
              excludeSemantics: true,
              child: MfBand(
                active: record.range.band,
                labels: const ['Typical', 'Somewhat elevated', 'Elevated'],
              ),
            ),
            const SizedBox(height: 12),
            const NotADiagnosisNote(),
            const SizedBox(height: 12),
            for (final (k, v) in [
              if (record.scoreText != null)
                (
                  'Score${record.code == null ? '' : ' (${record.code})'}',
                  record.scoreText!,
                ),
              if (record.dailyLife != null)
                ('Effect on daily life', record.dailyLife!),
              if (record.supportLevel != null)
                ('Support level', record.supportLevel!.label),
              if (record.recheckOn != null)
                ('Suggested recheck', ProFormat.date(record.recheckOn!)),
            ])
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 140,
                      child: Text(k, style: t.bodySmall.copyWith(color: c.tx2)),
                    ),
                    Expanded(child: Text(v, style: t.bodySmall.w6)),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                MfIcon(record.changeIcon, size: 18, color: c.tx2),
                const SizedBox(width: 6),
                Expanded(child: Text(record.changeText, style: t.bodySmall)),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Earlier ${record.instrument.toLowerCase()} results',
              style: t.cardTitle,
            ),
            const SizedBox(height: 4),
            if (history.isEmpty)
              Text(
                'This is the first shared result.',
                style: t.caption.copyWith(color: c.tx2),
              )
            else
              for (var i = 0; i < history.length; i++)
                ProListLine(
                  first: i == 0,
                  minHeight: 40,
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          ProFormat.date(history[i].date),
                          style: t.bodySmall.tabular,
                        ),
                      ),
                      RangeBadge(history[i].range),
                    ],
                  ),
                ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: c.sf2,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ConsentBadge(client.consent),
                      Text(
                        consentDetail(client.consent),
                        style: t.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                  if (record.sharedOn != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Shared on ${ProFormat.date(record.sharedOn!)} by ${client.firstName}',
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                  if (record.reviewedBy != null &&
                      record.review != ReviewStatus.needsReview) ...[
                    const SizedBox(height: 2),
                    Text(
                      '${record.review.label} by ${record.reviewedBy}',
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Instrument names and scoring appear here once each licence is in place: [INSTRUMENT NAMES].',
              style: t.caption.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 16),
            if (record.review == ReviewStatus.needsReview)
              MfButton(
                label: 'Mark as reviewed',
                icon: Symbols.check,
                size: MfButtonSize.dense,
                onPressed: () {
                  n.setReview(record.id, ReviewStatus.reviewed);
                  showMfToast(context, 'Marked as reviewed');
                },
              ),
            if (record.review != ReviewStatus.discussed) ...[
              const SizedBox(height: 8),
              MfButton.secondary(
                label: 'Mark discussed in session',
                size: MfButtonSize.dense,
                onPressed: () {
                  n.setReview(record.id, ReviewStatus.discussed);
                  showMfToast(context, 'Marked as discussed in session');
                },
              ),
            ],
            const SizedBox(height: 8),
            MfButton.ghost(
              label: 'Open client profile',
              trailingIcon: Symbols.arrow_forward,
              size: MfButtonSize.dense,
              onPressed: () => context.go(Routes.proClient(client.id)),
            ),
          ],
        ),
      ),
    );
  }
}
