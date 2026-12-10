import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_widgets.dart';
import '../shared/history_parts.dart';

/// MOB / Assessment / History — every past result, newest first, filtered
/// by area. Long-press a row to delete it.
class AssessHistoryMobile extends ConsumerStatefulWidget {
  const AssessHistoryMobile({super.key});

  @override
  ConsumerState<AssessHistoryMobile> createState() =>
      _AssessHistoryMobileState();
}

class _AssessHistoryMobileState extends ConsumerState<AssessHistoryMobile> {
  AssessArea? _area;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final all = sortedHistory(ref);
    final status = ref.watch(assessStatusProvider);
    final filters = historyFilters(all);
    if (!filters.contains(_area)) _area = null;
    final shown = all
        .where(
          (r) =>
              _area == null ||
              ref.watch(instrumentProvider(r.instrumentId))?.area == _area,
        )
        .toList();

    return MfPhonePage(
      topBar: MfTopBar(
        title: context.l10n.assessHistoryTitle,
        onBack: () => context.go(Routes.assess),
      ),
      children: all.isEmpty
          ? [
              if (status.error != null) const AssessSyncBanner(),
              const SizedBox(height: 24),
              if (status.historyLoaded)
                const HistoryEmpty()
              else if (status.error == null)
                const AssessLoadingCard(lines: 3),
            ]
          : [
              if (status.error != null) const AssessSyncBanner(),
              HistoryChips(
                filters: filters,
                value: _area,
                onChanged: (a) => setState(() => _area = a),
              ),
              MfRise(
                child: AssessListCard(
                  children: [for (final r in shown) HistoryRow(record: r)],
                ),
              ),
              Text(
                historyNote,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
              const NotDiagnosisCaption(),
            ],
    );
  }
}
