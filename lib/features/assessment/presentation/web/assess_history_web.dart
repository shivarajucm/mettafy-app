import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_widgets.dart';
import '../shared/history_parts.dart';

/// WEB / Assessment / History — past results grouped by check, each with
/// its date and instrument version.
class AssessHistoryWeb extends ConsumerStatefulWidget {
  const AssessHistoryWeb({super.key});

  @override
  ConsumerState<AssessHistoryWeb> createState() => _AssessHistoryWebState();
}

class _AssessHistoryWebState extends ConsumerState<AssessHistoryWeb> {
  AssessArea? _area;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final pad = MfBreakpoints.margin(context.mfSize);
    final all = sortedHistory(ref);
    final status = ref.watch(assessStatusProvider);
    final filters = historyFilters(all);
    if (!filters.contains(_area)) _area = null;

    // Group by instrument, keeping newest-first order of first appearance.
    final groups = <String, List<AssessmentRecord>>{};
    for (final r in all) {
      final ins = ref.watch(instrumentProvider(r.instrumentId));
      if (ins == null || (_area != null && ins.area != _area)) continue;
      groups.putIfAbsent(ins.id, () => []).add(r);
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 960,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: MfBreadcrumbs([
                context.l10n.assessAssessments,
                context.l10n.assessHistoryLink,
              ], onTap: (_) => context.go(Routes.assess)),
            ),
            const SizedBox(height: 16),
            MfPageHeader(
              title: context.l10n.assessHistoryTitle,
              subtitle: historyNote,
              actions: [
                MfButton.secondary(
                  label: context.l10n.assessAssessments,
                  icon: Symbols.assignment,
                  onPressed: () => context.go(Routes.assess),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (status.error != null) ...[
              const AssessSyncBanner(),
              const SizedBox(height: 24),
            ],
            if (all.isEmpty && !status.historyLoaded && status.error == null)
              const AssessLoadingCard(lines: 3)
            else if (all.isEmpty)
              const HistoryEmpty()
            else ...[
              HistoryChips(
                filters: filters,
                value: _area,
                onChanged: (a) => setState(() => _area = a),
              ),
              const SizedBox(height: 24),
              for (final (k, e) in groups.entries.indexed) ...[
                if (k > 0) const SizedBox(height: 24),
                MfRise(
                  index: k,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          MfIconTile(
                            ref.watch(instrumentProvider(e.key))!.icon,
                            size: MfTileSize.small,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: MfSectionHeader(
                              ref.watch(instrumentProvider(e.key))!.title,
                            ),
                          ),
                          AssessLink(
                            context.l10n.assessTakeItAgain,
                            onTap: () => context.go(Routes.instrument(e.key)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      AssessListCard(
                        children: [
                          for (final r in e.value)
                            HistoryRow(record: r, showDelete: true),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Text(
                context.l10n.assessHistoryVersionsNote,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
