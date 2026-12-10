import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import 'care_widgets.dart';
import 'care_load.dart';

/// Tabs (upcoming / past / cancelled) with counts.
class AppointmentTabs extends ConsumerWidget {
  const AppointmentTabs({super.key, this.showCounts = false});

  /// Counts fit beside the labels on wide layouts only.
  final bool showCounts;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(appointmentTabProvider);
    final counts = {
      for (final t in AppointmentTab.values)
        t: ref.watch(appointmentsByTabProvider(t)).length,
    };
    return MfSegmented<AppointmentTab>(
      items: AppointmentTab.values,
      value: tab,
      labelOf: (t) => !showCounts || counts[t] == 0
          ? t.label
          : context.l10n.careTabWithCount(t.label, counts[t]!),
      onChanged: ref.read(appointmentTabProvider.notifier).set,
    );
  }
}

/// Cards for the current tab, or its empty state.
class AppointmentList extends ConsumerWidget {
  const AppointmentList({super.key, this.selectedId, this.onSelect});

  final String? selectedId;

  /// Wide layouts select in place; phones navigate to the detail page.
  final ValueChanged<String>? onSelect;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tab = ref.watch(appointmentTabProvider);
    final list = ref.watch(appointmentsByTabProvider(tab));
    final load = careAppointmentsLoadView(ref);
    if (load != null) return load;
    if (list.isEmpty) return AppointmentsEmpty(tab: tab);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < list.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          MfRise(
            index: i,
            child: AppointmentCard(
              appointment: list[i],
              selected: list[i].id == selectedId,
              onTap: onSelect == null ? null : () => onSelect!(list[i].id),
            ),
          ),
        ],
      ],
    );
  }
}

/// Link to the clinician-authored care plan, coral because it is human care.
class CarePlanLinkCard extends ConsumerWidget {
  const CarePlanLinkCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(carePlanProvider);
    if (plan == null) return const SizedBox.shrink();
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      onTap: () => context.go(Routes.carePlan),
      semanticLabel: l.careCarePlanLinkSemantics(
        plan.author.name,
        plan.updated,
      ),
      child: Row(
        children: [
          const MfIconTile(Symbols.fact_check, tone: MfTone.coral),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.careYourCarePlan, style: context.type.cardTitle),
                Text(
                  l.careWrittenByUpdated(plan.author.name, plan.updated),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
        ],
      ),
    );
  }
}
