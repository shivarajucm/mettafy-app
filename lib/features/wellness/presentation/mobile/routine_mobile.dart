import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../shared/routine_widgets.dart';
import '../shared/wellness_cards.dart';
import '../shared/wellness_states.dart';

/// MOB / Wellness / Daily Routine (+ Replace or Skip sheet, edit mode).
class RoutineMobile extends ConsumerStatefulWidget {
  const RoutineMobile({super.key});

  @override
  ConsumerState<RoutineMobile> createState() => _RoutineMobileState();
}

class _RoutineMobileState extends ConsumerState<RoutineMobile> {
  bool _editing = false;

  void _edit(bool v) {
    if (v) ref.read(todayRoutineProvider.notifier).restoreFullDay();
    setState(() => _editing = v);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final items = ref.watch(todayRoutineProvider);
    final minimum = ref.watch(minimumDayProvider);
    final allDone = items.isNotEmpty && items.every((r) => r.done || r.skipped);

    final header = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  localDate('EEEE, d MMMM').format(DateTime.now()),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
                Semantics(
                  header: true,
                  child: Text(
                    _editing ? l.wellEditRoutine : l.wellTodaysRoutine,
                    style: context.type.h2,
                  ),
                ),
              ],
            ),
          ),
          if (_editing)
            MfButton.soft(
              label: l.wellDone,
              size: MfButtonSize.dense,
              onPressed: () => _edit(false),
            )
          else
            MfIconButton(
              icon: Symbols.tune,
              label: l.wellEditRoutine,
              onPressed: () => _edit(true),
            ),
        ],
      ),
    );

    final List<Widget> body;
    if (_editing) {
      body = [
        Text(
          l.wellEditRoutineIntro,
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
        for (final s in RoutineSlot.values) RoutineEditSlot(slot: s),
        MfButton(
          label: l.wellSaveRoutine,
          expand: true,
          onPressed: () => _edit(false),
        ),
      ];
    } else {
      body = [
        const MfRise(child: RoutineProgressCard()),
        if (minimum) const MinimumDayBanner(),
        if (allDone) const AllDoneCard(),
        if (items.isEmpty)
          RoutineLoadState(
            empty: MfEmptyState(
              icon: Symbols.event_available,
              title: l.wellNothingPlanned,
              body: l.wellNothingPlannedBody,
              action: l.wellPlanSomething,
              onAction: () => _edit(true),
            ),
          ),
        for (var i = 0; i < items.length; i++)
          MfRise(
            index: i + 1,
            child: RoutineSlotTile(
              item: items[i],
              index: i,
              onEditAll: () => _edit(true),
            ),
          ),
      ];
    }

    return RoutineFailureToaster(
      child: Material(
        color: c.bg,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              header,
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
                  child: AnimatedSwitcher(
                    duration: context.motion(MfMotion.component),
                    child: Column(
                      key: ValueKey(_editing),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (var i = 0; i < body.length; i++) ...[
                          if (i > 0) const SizedBox(height: 16),
                          body[i],
                        ],
                        const SizedBox(height: 24),
                        const WellnessFootnote(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
