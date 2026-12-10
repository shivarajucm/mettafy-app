import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../data/instrument_registry.dart';
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';
import 'assess_widgets.dart';

/// MOB / Assessment / History — shared pieces.

String get historyNote => l10n.assessHistoryNote;

/// Newest first.
List<AssessmentRecord> sortedHistory(WidgetRef ref) =>
    [...ref.watch(assessHistoryProvider)]
      ..sort((a, b) => b.completedAt.compareTo(a.completedAt));

/// Filter chips: All plus each area that has results.
List<AssessArea?> historyFilters(List<AssessmentRecord> records) {
  const order = [
    AssessArea.mood,
    AssessArea.anxiety,
    AssessArea.sleep,
    AssessArea.stress,
    AssessArea.wellbeing,
    AssessArea.resilience,
    AssessArea.loneliness,
  ];
  final present = {
    for (final r in records) InstrumentRegistry.byId(r.instrumentId)?.area,
  };
  return [null, ...order.where(present.contains)];
}

String recordMeta(Instrument ins, AssessmentRecord r) => l10n.assessRecordMeta(
  fmtDate(r.completedAt),
  ins.code,
  r.instrumentVersion,
);

void openRecord(BuildContext context, AssessmentRecord r) =>
    context.go('${Routes.result(r.instrumentId)}?record=${r.id}');

Future<void> confirmDeleteRecord(
  BuildContext context,
  WidgetRef ref,
  AssessmentRecord r,
) async {
  final ins = ref.read(instrumentProvider(r.instrumentId))!;
  final ok = await showMfConfirm(
    context,
    title: context.l10n.assessDeleteTitle,
    body: context.l10n.assessDeleteBody(
      ins.title.toLowerCase(),
      fmtDate(r.completedAt),
    ),
    cancel: context.l10n.assessKeepIt,
    confirm: context.l10n.assessDelete,
    destructive: true,
  );
  if (ok == true && context.mounted) {
    try {
      await ref.read(assessHistoryProvider.notifier).delete(r.id);
      if (context.mounted) {
        showMfToast(context, context.l10n.assessResultDeleted);
      }
    } on ApiException catch (e) {
      if (context.mounted) showMfToast(context, e.message);
    }
  }
}

class HistoryChips extends StatelessWidget {
  const HistoryChips({
    super.key,
    required this.filters,
    required this.value,
    required this.onChanged,
    this.bleed = 20,
  });

  final List<AssessArea?> filters;
  final AssessArea? value;
  final ValueChanged<AssessArea?> onChanged;

  /// Horizontal bleed so chips scroll edge to edge on phones.
  final double bleed;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          for (var i = 0; i < filters.length; i++) ...[
            if (i > 0) const SizedBox(width: 8),
            MfChip(
              label: filters[i]?.label ?? context.l10n.assessFilterAll,
              selected: filters[i] == value,
              onTap: () => onChanged(filters[i]),
            ),
          ],
        ],
      ),
    );
  }
}

class HistoryRow extends ConsumerWidget {
  const HistoryRow({super.key, required this.record, this.showDelete = false});
  final AssessmentRecord record;
  final bool showDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ins = ref.watch(instrumentProvider(record.instrumentId))!;
    final badge = historyBadge(ins, record.result);
    return GestureDetector(
      onLongPress: () => confirmDeleteRecord(context, ref, record),
      child: AssessRow(
        title: ins.title,
        subtitle: recordMeta(ins, record),
        semanticLabel: context.l10n.assessHistoryRowSemantic(
          ins.title,
          fmtDate(record.completedAt),
          badge,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MfBadge(badge),
            if (showDelete) ...[
              const SizedBox(width: 4),
              MfIconButton(
                icon: Symbols.delete,
                label: context.l10n.assessDeleteRecordLabel(
                  ins.title,
                  fmtDate(record.completedAt),
                ),
                iconSize: 20,
                onPressed: () => confirmDeleteRecord(context, ref, record),
              ),
            ],
          ],
        ),
        onTap: () => openRecord(context, record),
      ),
    );
  }
}

/// MOB / States / No Assessment Data.
class HistoryEmpty extends StatelessWidget {
  const HistoryEmpty({super.key});

  @override
  Widget build(BuildContext context) => MfEmptyState(
    icon: Symbols.assignment,
    title: context.l10n.assessNoResultsTitle,
    body: context.l10n.assessNoResultsBody,
    action: context.l10n.assessTakeWellbeingCheck,
    onAction: () => context.go(Routes.instrument('wellbeing')),
  );
}
