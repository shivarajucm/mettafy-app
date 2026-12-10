import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../../app/router/routes.dart';
import '../../../../../core/api/api_client.dart';
import '../../../../../core/design_system/design_system.dart';
import '../../../../../core/i18n/i18n.dart';
import '../../../../../shared/models/models.dart';
import '../../../../../shared/widgets/widgets.dart';
import '../../../data/engine_api.dart';
import '../assess_widgets.dart';
import 'engine_labels.dart';

/// The integrated report, in separate layers that are never added together:
/// validated questionnaires, task performance, exploratory recordings, then
/// what is missing, data quality, limitations and suggestions with reasons.
class EngineReport {
  EngineReport(this.j);
  final Map<String, dynamic> j;
  Map<String, dynamic> get body => _m(j['report']);
  Map<String, dynamic>? get narrative =>
      j['narrative'] == null ? null : _m(j['narrative']);
  bool get requiresReview => j['requires_review'] == true;
  String get runId => j['run_id'] as String;
  Map<String, dynamic> section(String k) => _m(_m(body['sections'])[k]);
  List<Map<String, dynamic>> items(String k) => _l(section(k)['items']);
  Map<String, dynamic> get findings => _m(body['findings']);
  List<Map<String, dynamic>> get missing => _l(findings['missing']);
  List<Map<String, dynamic>> get lowQuality =>
      _l(_m(findings['data_quality'])['low_quality_tasks']);
  List<String> get limitations => [
    for (final x in (findings['limitations'] as List?) ?? const []) '$x',
  ];
  List<Map<String, dynamic>> get suggestions => _l(body['suggestions']);
  bool get safety => _m(body['safety'])['flag'] == true;
  String get pathwayName => _m(body['pathway'])['name'] as String? ?? '';
  Map<String, dynamic> get versions => _m(body['versions']);
}

Map<String, dynamic> _m(Object? o) =>
    o is Map ? o.cast<String, dynamic>() : <String, dynamic>{};
List<Map<String, dynamic>> _l(Object? o) => [
  for (final x in (o as List?) ?? const []) _m(x),
];

class ReportSafetyCard extends StatelessWidget {
  const ReportSafetyCard({super.key});
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return MfBanner(
      icon: Symbols.volunteer_activism,
      title: l.engSafetyTitle,
      body: l.engSafetyBody,
      tone: MfTone.coral,
      action: MfButton(
        label: l.engTalkNow,
        size: MfButtonSize.dense,
        onPressed: () => context.go(Routes.crisis),
      ),
    );
  }
}

class ReportReviewNote extends StatelessWidget {
  const ReportReviewNote({super.key});
  @override
  Widget build(BuildContext context) => MfBanner(
    icon: Symbols.stethoscope,
    title: context.l10n.engReviewTitle,
    body: context.l10n.engReviewBody,
    tone: MfTone.info,
  );
}

/// Optional AI summary: only present when the person allowed AI processing,
/// always labelled, never containing numbers or diagnoses (server-checked).
class ReportNarrative extends StatelessWidget {
  const ReportNarrative({super.key, required this.n});
  final Map<String, dynamic> n;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final hl = [for (final x in (n['highlights'] as List?) ?? const []) '$x'];
    return MfCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(n['summary'] as String? ?? '', style: context.type.bodyLarge),
          for (final h in hl)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '• $h',
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ),
          const SizedBox(height: 8),
          Text(
            n['label'] as String? ?? '',
            style: context.type.caption.copyWith(color: c.tx3),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, [this.note]);
  final String title;
  final String? note;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(title, style: context.type.h3)),
        if (note != null && note!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              note!,
              style: context.type.caption.copyWith(color: context.mf.tx2),
            ),
          ),
      ],
    ),
  );
}

class ReportScreening extends StatelessWidget {
  const ReportScreening({super.key, required this.r});
  final EngineReport r;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final items = r.items('screening');
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(
          l.engSectionScreening,
          r.section('screening')['note'] as String?,
        ),
        for (final s in items) ...[
          MfCard(
            onTap: s['result_id'] == null
                ? null
                : () => context.go(
                    '${Routes.result(s['instrument_id'] as String)}?record=${s['result_id']}',
                  ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  s['title'] as String? ?? '',
                  style: context.type.cardTitle,
                ),
                const SizedBox(height: 4),
                if (s['band'] is String &&
                    ScreeningBand.values.any((b) => b.name == s['band'])) ...[
                  Text(
                    s['band_label'] as String? ?? '',
                    style: context.type.body,
                  ),
                  const SizedBox(height: 8),
                  ResultBand(
                    band: ScreeningBand.values.byName(s['band'] as String),
                  ),
                ] else if (s['band_label'] != null)
                  Text(s['band_label'] as String, style: context.type.body)
                else
                  Text(
                    s['reason'] as String? ?? l.engNotDone,
                    style: context.type.body.copyWith(color: c.tx2),
                  ),
                if (_m(s['change'])['text'] is String)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _m(s['change'])['text'] as String,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

/// Task results: one plain number each, with the previous comparable one.
class ReportTasks extends StatelessWidget {
  const ReportTasks({
    super.key,
    required this.r,
    required this.section,
    required this.title,
  });
  final EngineReport r;
  final String section, title;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final items = r
        .items(section)
        .where((x) => x['status'] == 'completed')
        .toList();
    if (items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(title, r.section(section)['note'] as String?),
        for (final t in items) ...[
          MfCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MfIconTile(
                  kindIcon(t['kind'] as String? ?? ''),
                  size: MfTileSize.small,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        t['title'] as String? ?? '',
                        style: context.type.cardTitle,
                      ),
                      ..._headline(context, _m(t['headline'])),
                      if (_m(t['quality'])['ok'] == false)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            l.engLowQuality,
                            style: context.type.caption.copyWith(
                              color: c.warnt,
                            ),
                          ),
                        ),
                      if (_m(t['previous'])['value'] != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            l.engPreviously(
                              headlineValue({
                                    ..._m(t['headline']),
                                    'value': _m(t['previous'])['value'],
                                  }) ??
                                  '',
                              _m(t['previous'])['on'] as String? ?? '',
                            ),
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  List<Widget> _headline(BuildContext context, Map<String, dynamic> h) {
    if (h.isEmpty) return const [];
    final c = context.mf;
    final sec = h['secondary'] is Map ? _m(h['secondary']) : null;
    return [
      const SizedBox(height: 4),
      Text(
        '${h['label']}: ${headlineValue(h) ?? '–'}',
        style: context.type.body,
      ),
      if (sec != null && headlineValue(sec) != null)
        Text(
          '${sec['label']}: ${headlineValue(sec)}',
          style: context.type.caption.copyWith(color: c.tx2),
        ),
    ];
  }
}

class ReportMissingAndQuality extends StatelessWidget {
  const ReportMissingAndQuality({super.key, required this.r});
  final EngineReport r;
  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    if (r.missing.isEmpty && r.limitations.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l.engSectionMissing),
        if (r.missing.isEmpty)
          Text(
            l.engNothingMissing,
            style: context.type.body.copyWith(color: c.tx2),
          )
        else
          for (final m in r.missing)
            MfListRow(
              leading: Icon(Symbols.remove_circle_outline, color: c.tx2),
              title: m['title'] as String? ?? '',
              subtitle: m['reason'] as String?,
              chevron: false,
            ),
        if (r.lowQuality.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l.engQualityNote,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ),
        if (r.limitations.isNotEmpty) ...[
          _SectionTitle(l.engSectionLimits),
          for (final x in r.limitations)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                '• $x',
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ),
          Text(
            l.engNoCombinedScore,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ],
    );
  }
}

class ReportSuggestions extends StatelessWidget {
  const ReportSuggestions({super.key, required this.r});
  final EngineReport r;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(context.l10n.engSectionNext),
        for (final s in r.suggestions) ...[
          MfCard(
            onTap: s['route'] is String
                ? () => context.go(s['route'] as String)
                : null,
            child: Row(
              children: [
                MfIconTile(switch (s['kind']) {
                  'crisis' => Symbols.call,
                  'psychologist' ||
                  'psychiatrist_or_psychologist' => Symbols.stethoscope,
                  'sleep' => Symbols.bedtime,
                  'stress' => Symbols.air,
                  'meditation' => Symbols.self_improvement,
                  'yoga' => Symbols.sports_gymnastics,
                  _ => Symbols.event_repeat,
                }, tone: s['kind'] == 'crisis' ? MfTone.coral : MfTone.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        s['title'] as String? ?? '',
                        style: context.type.cardTitle,
                      ),
                      Text(
                        s['because'] as String? ?? '',
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                Icon(Symbols.chevron_right, color: c.tx3),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

/// What happened to the recordings, and a one-tap delete for any kept.
class ReportRecordings extends ConsumerStatefulWidget {
  const ReportRecordings({super.key, required this.runId});
  final String runId;
  @override
  ConsumerState<ReportRecordings> createState() => _ReportRecordingsState();
}

class _ReportRecordingsState extends ConsumerState<ReportRecordings> {
  List<Map<String, dynamic>>? rows;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final r = await ref.read(engineApiProvider).recordings(widget.runId);
      if (mounted) setState(() => rows = r);
    } on ApiException {
      if (mounted) setState(() => rows = const []);
    }
  }

  Future<void> _delete() async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.engDeleteRecordingsTitle,
      body: l.engDeleteRecordingsBody,
      confirm: l.engDelete,
      destructive: true,
    );
    if (ok != true) return;
    try {
      await ref.read(engineApiProvider).deleteRecordings(widget.runId);
      if (mounted) showMfToast(context, l.engRecordingsDeleted);
      await _load();
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final r = rows;
    if (r == null || r.isEmpty) return const SizedBox.shrink();
    final kept = r.where((x) => x['kept'] == true).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(l.engSectionRecordings),
        Text(
          kept.isEmpty ? l.engRecordingsGone : l.engRecordingsKept(kept.length),
          style: context.type.body.copyWith(color: c.tx2),
        ),
        if (kept.isNotEmpty) ...[
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton.secondary(
              label: l.engDeleteRecordings,
              icon: Symbols.delete,
              onPressed: _delete,
            ),
          ),
        ],
      ],
    );
  }
}

class ReportVersions extends StatelessWidget {
  const ReportVersions({super.key, required this.r});
  final EngineReport r;
  @override
  Widget build(BuildContext context) {
    final v = r.versions;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Text(
        context.l10n.engVersions(
          '${v['pathway']}',
          '${v['rules']}',
          '${v['report']}',
          '${v['task_scoring']}',
        ),
        style: context.type.caption.copyWith(color: context.mf.tx3),
      ),
    );
  }
}
