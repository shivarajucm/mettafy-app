import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/pro_providers.dart';
import '../../domain/pro_models.dart';
import '../shared/client_list_parts.dart';
import '../shared/pro_ui.dart';

/// WEB / Professional / My Clients — table with search and filters; on wide
/// screens a preview panel sits beside it (list + detail).
class ProClientsWeb extends ConsumerStatefulWidget {
  const ProClientsWeb({super.key});

  @override
  ConsumerState<ProClientsWeb> createState() => _ProClientsWebState();
}

class _ProClientsWebState extends ConsumerState<ProClientsWeb> {
  ClientFilter _filter = ClientFilter.all;
  String _query = '';
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final all = ref.watch(proClientsProvider);
    final now = ref.watch(proNowProvider);
    final list = filterClients(all, _filter, _query);
    final selected = list.isEmpty
        ? null
        : list.firstWhere((x) => x.id == _selected, orElse: () => list.first);

    final toolbar = Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ClientFilterChips(
          clients: all,
          value: _filter,
          onChanged: (f) => setState(() => _filter = f),
        ),
        SizedBox(
          width: 280,
          child: MfSearchField(
            hint: 'Search by name or language',
            label: 'Search clients',
            dense: true,
            onChanged: (v) => setState(() => _query = v),
          ),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        final split = box.maxWidth >= 1150;

        Widget table() => MfCard(
          padding: EdgeInsets.zero,
          clip: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ProTable(
                label: 'Clients',
                minWidth: 700,
                columns: const [
                  ProColumn('Client', flex: 2),
                  ProColumn('Next session', flex: 1.3),
                  ProColumn('Sharing', flex: 1.6),
                  ProColumn('Last shared update', flex: 1.7),
                  ProColumn('Status', flex: 1),
                ],
                empty: MfEmptyState(
                  icon: Symbols.search_off,
                  title: 'No clients match',
                  body: 'Try another name or clear the filter.',
                  action: 'Clear filters',
                  onAction: () => setState(() {
                    _filter = ClientFilter.all;
                    _query = '';
                  }),
                ),
                rows: [
                  for (final cl in list)
                    ProRow(
                      selected: split && cl.id == selected?.id,
                      semanticLabel:
                          '${cl.name}${cl.age == null ? '' : ', ${cl.age}'}. Next session ${nextSessionLine(cl, now)}. ${cl.consent.status.label}, ${consentDetail(cl.consent)}. Last shared update ${lastSharedLine(cl, now)}. ${cl.status.label}.',
                      onTap: () => split
                          ? setState(() => _selected = cl.id)
                          : context.go(Routes.proClient(cl.id)),
                      cells: [
                        ClientCell(
                          client: cl,
                          sub: '${cl.ageLine}${cl.languages.join(', ')}',
                        ),
                        Text(
                          nextSessionLine(cl, now),
                          style: context.type.bodySmall.tabular,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ConsentBadge(cl.consent),
                            const SizedBox(height: 2),
                            Text(
                              consentDetail(cl.consent),
                              style: context.type.caption.copyWith(
                                color: c.tx2,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            if (cl.sharedChanged && cl.consent.canSee) ...[
                              Semantics(
                                label: 'Changed since you last looked',
                                child: Container(
                                  width: 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: c.pri,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                            ],
                            Flexible(
                              child: Text(
                                lastSharedLine(cl, now),
                                style: context.type.bodySmall.copyWith(
                                  color: cl.consent.canSee ? c.tx : c.tx2,
                                ),
                              ),
                            ),
                          ],
                        ),
                        MfBadge(
                          cl.status.label,
                          tone: switch (cl.status) {
                            ClientStatus.followUpDue => MfTone.coral,
                            ClientStatus.newReferral => MfTone.info,
                            _ => MfTone.neutral,
                          },
                        ),
                      ],
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Text(
                  'Showing ${list.length} of ${all.length} clients',
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            ],
          ),
        );

        return ProPage(
          title: 'My Clients',
          subtitle:
              'Your caseload, with what each person shares with you and when it last changed.',
          actions: [
            MfButton.secondary(
              label: 'Appointments',
              icon: Symbols.calendar_month,
              onPressed: () => context.go(Routes.proAppointments),
            ),
          ],
          children: [
            toolbar,
            if (split && selected != null)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: table()),
                  const SizedBox(width: 24),
                  SizedBox(
                    width: 340,
                    child: ClientPreviewPanel(
                      key: ValueKey(selected.id),
                      client: selected,
                    ),
                  ),
                ],
              )
            else
              table(),
            const AuthorisedListNote(),
          ],
        );
      },
    );
  }
}
