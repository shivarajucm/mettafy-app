import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/care_plan_editor.dart';
import '../shared/pro_format.dart';
import '../shared/pro_ui.dart';

/// WEB / Professional / Care Plans — clients on the left with their plan
/// status, the selected plan's editor on the right. Stacks when narrow.
class ProCarePlansWeb extends ConsumerStatefulWidget {
  const ProCarePlansWeb({super.key});

  @override
  ConsumerState<ProCarePlansWeb> createState() => _ProCarePlansWebState();
}

class _ProCarePlansWebState extends ConsumerState<ProCarePlansWeb> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final clients = ref.watch(proClientsProvider);
    final plans = ref.watch(carePlansProvider);
    final now = ref.watch(proNowProvider);
    final selected = _selected ?? clients.first.id;
    final client = ref.watch(proClientProvider(selected));

    final list = _ClientPlanList(
      clients: clients,
      plans: plans,
      now: now,
      selected: selected,
      onSelect: (id) => setState(() => _selected = id),
    );

    final editor = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (client != null) ...[
          Row(
            children: [
              Expanded(
                child: ClientCell(client: client, size: 40, sub: client.reason),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
        CarePlanEditor(key: ValueKey(selected), clientId: selected),
      ],
    );

    return ProPage(
      title: 'Care plans',
      subtitle:
          'Goals and follow-up tasks you agree with each client. A plan reaches the client only when you share it.',
      children: [
        LayoutBuilder(
          builder: (context, box) {
            if (box.maxWidth < 860) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [list, const SizedBox(height: 24), editor],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 320, child: list),
                const SizedBox(width: 24),
                Expanded(child: editor),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ClientPlanList extends StatelessWidget {
  const _ClientPlanList({
    required this.clients,
    required this.plans,
    required this.now,
    required this.selected,
    required this.onSelect,
  });

  final List<ProClient> clients;
  final Map<String, CarePlan> plans;
  final DateTime now;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    return MfCard(
      padding: const EdgeInsets.symmetric(vertical: 8),
      clip: true,
      child: FocusTraversalGroup(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Semantics(
                header: true,
                child: Text('Clients', style: t.section),
              ),
            ),
            for (final cl in clients)
              Builder(
                builder: (context) {
                  final p = plans[cl.id];
                  final (String label, MfTone tone) = p == null
                      ? ('No plan', MfTone.neutral)
                      : p.shared
                      ? ('Shared', MfTone.coral)
                      : ('Draft', MfTone.primary);
                  final reviewDue =
                      p?.reviewOn != null &&
                      !p!.reviewOn!.isAfter(now.add(const Duration(days: 3)));
                  final sub = p == null
                      ? cl.status.label
                      : reviewDue
                      ? 'Review due ${ProFormat.short(p.reviewOn!)}'
                      : '${p.goals.length} goals · ${p.tasks.where((x) => !x.done).length} open tasks';
                  final on = cl.id == selected;
                  return MfPressable(
                    onTap: () => onSelect(cl.id),
                    selected: on,
                    pressScale: 1,
                    semanticLabel: '${cl.name}. Plan: $label. $sub',
                    borderRadius: BorderRadius.zero,
                    builder: (context, s, child) => AnimatedContainer(
                      duration: MfMotion.micro,
                      color: on ? c.soft : (s.hovered ? c.sf2 : c.sf),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      child: child,
                    ),
                    child: Row(
                      children: [
                        MfAvatar(cl.initials, size: 36),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                cl.name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: t.bodySmall.w6,
                              ),
                              Row(
                                children: [
                                  if (reviewDue) ...[
                                    MfIcon(
                                      Symbols.event,
                                      size: 14,
                                      color: c.warnt,
                                    ),
                                    const SizedBox(width: 4),
                                  ],
                                  Flexible(
                                    child: Text(
                                      sub,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: t.caption.copyWith(
                                        color: reviewDue ? c.warnt : c.tx2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        MfBadge(label, tone: tone),
                      ],
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
