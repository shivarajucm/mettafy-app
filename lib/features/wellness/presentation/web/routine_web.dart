import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../shared/routine_widgets.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// WEB / Daily Routine — the phone plan unfolded: a day timeline on the left,
/// progress, the lighter-day switch and "how this was planned" on the right.
class RoutineWeb extends ConsumerStatefulWidget {
  const RoutineWeb({super.key});

  @override
  ConsumerState<RoutineWeb> createState() => _RoutineWebState();
}

class _RoutineWebState extends ConsumerState<RoutineWeb> {
  bool _editing = false;

  void _edit(bool v) {
    if (v) ref.read(todayRoutineProvider.notifier).restoreFullDay();
    setState(() => _editing = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final items = ref.watch(todayRoutineProvider);
    final minimum = ref.watch(minimumDayProvider);
    final allDone = items.isNotEmpty && items.every((r) => r.done || r.skipped);

    final timeline = MfCard(
      padding: const EdgeInsetsDirectional.fromSTEB(24, 20, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    _editing ? l.wellEditEachPart : l.wellYourDay,
                    style: context.type.section,
                  ),
                ),
              ),
              if (!_editing)
                MfBadge(
                  l.wellDoneOf(items.where((r) => r.done).length, items.length),
                  tone: MfTone.primary,
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (_editing) ...[
            Text(
              l.wellEditRoutineIntro,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
            for (final s in RoutineSlot.values) ...[
              const SizedBox(height: 16),
              RoutineEditSlot(slot: s),
            ],
            const SizedBox(height: 16),
          ] else if (items.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: RoutineLoadState(
                empty: MfEmptyState(
                  icon: Symbols.event_available,
                  title: l.wellNothingPlanned,
                  body: l.wellNothingPlannedBody,
                  action: l.wellPlanSomething,
                  onAction: () => _edit(true),
                ),
              ),
            )
          else
            for (var i = 0; i < items.length; i++)
              _TimelineRow(
                item: items[i],
                index: i,
                last: i == items.length - 1,
                onEditAll: () => _edit(true),
              ),
        ],
      ),
    );

    final side = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RoutineProgressCard(padding: 24),
        if (minimum) ...[const SizedBox(height: 16), const MinimumDayBanner()],
        if (allDone) ...[const SizedBox(height: 16), const AllDoneCard()],
        const SizedBox(height: 16),
        const HowPlanWorksCard(),
      ],
    );

    return RoutineFailureToaster(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MfRise(
                child: MfPageHeader(
                  eyebrow: localDate('EEEE, d MMMM').format(DateTime.now()),
                  title: l.wellDailyRoutine,
                  subtitle: l.wellDailyRoutineSubtitle,
                  actions: [
                    if (_editing)
                      MfButton(
                        label: l.wellSaveRoutine,
                        icon: Symbols.check,
                        onPressed: () => _edit(false),
                      )
                    else
                      MfButton.secondary(
                        label: l.wellEditRoutine,
                        icon: Symbols.tune,
                        onPressed: () => _edit(true),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              MfRise(
                index: 1,
                child: LayoutBuilder(
                  builder: (context, box) {
                    if (box.maxWidth < 860) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [side, const SizedBox(height: 24), timeline],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: timeline),
                        const SizedBox(width: 24),
                        SizedBox(
                          width: MfBreakpoints.rightPanelMax,
                          child: side,
                        ),
                      ],
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),
              const WellnessFootnote(),
            ],
          ),
        ),
      ),
    );
  }
}

/// One slot on the web timeline: time label · rail dot · the item row.
class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.item,
    required this.index,
    required this.last,
    required this.onEditAll,
  });

  final RoutineItem item;
  final int index;
  final bool last;
  final VoidCallback onEditAll;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Stack(
      children: [
        // Rail: a dot per slot joined by a line, drawn behind the row.
        PositionedDirectional(
          start: 96 + 4,
          top: 20,
          bottom: 0,
          width: 12,
          child: Column(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: item.done ? c.pri : c.sf,
                  border: Border.all(
                    color: item.done ? c.pri : c.bd2,
                    width: 1.5,
                  ),
                ),
              ),
              if (!last) Expanded(child: Container(width: 1.5, color: c.bd)),
            ],
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 96,
              child: Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Semantics(
                  header: true,
                  child: Text(
                    item.slot.label.toUpperCase(),
                    style: context.type.eyebrow.copyWith(color: c.tx2),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 28),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: last ? null : Border(bottom: BorderSide(color: c.bd)),
                ),
                child: AnimatedSwitcher(
                  duration: context.motion(const Duration(milliseconds: 240)),
                  child: KeyedSubtree(
                    key: ValueKey(item.activity.id),
                    child: RoutineItemRow(
                      item: item,
                      index: index,
                      showReason: true,
                      showStart: true,
                      onEditAll: onEditAll,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
