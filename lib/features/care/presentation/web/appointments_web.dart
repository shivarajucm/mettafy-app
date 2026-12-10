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
import '../../data/care_repository.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/appointment_detail_body.dart';
import '../shared/appointments_list.dart';
import '../shared/care_widgets.dart';

/// WEB / Appointments — list and detail side by side. Used for both
/// `/appointments` and `/appointments/:id` on tablet and desktop.
class AppointmentsWeb extends ConsumerStatefulWidget {
  const AppointmentsWeb({super.key, this.selectedId, this.previewJoin = false});

  final String? selectedId;
  final bool previewJoin;

  @override
  ConsumerState<AppointmentsWeb> createState() => _AppointmentsWebState();
}

class _AppointmentsWebState extends ConsumerState<AppointmentsWeb> {
  late String? _selected = widget.selectedId;

  @override
  void initState() {
    super.initState();
    // Open the tab the deep-linked appointment lives in.
    final id = widget.selectedId;
    if (id != null) {
      final a = ref.read(appointmentByIdProvider(id));
      if (a != null) {
        final tab = tabOf(a, ref.read(careNowProvider));
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) ref.read(appointmentTabProvider.notifier).set(tab);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final tab = ref.watch(appointmentTabProvider);
    final list = ref.watch(appointmentsByTabProvider(tab));
    final now = ref.watch(careNowProvider);

    // Selection follows the tab: keep it if it is in the list, else first.
    final inTab = list.any((a) => a.id == _selected);
    final selectedId = inTab ? _selected : list.firstOrNull?.id;
    final selected = selectedId == null
        ? null
        : ref.watch(appointmentByIdProvider(selectedId));

    final l = context.l10n;
    final header = MfPageHeader(
      title: l.careAppointmentsTitle,
      subtitle: l.careAppointmentsWebSubtitle(CarePolicy.joinEarly.inMinutes),
      actions: [
        MfButton.secondary(
          label: l.careCarePlan,
          icon: Symbols.fact_check,
          onPressed: () => context.go(Routes.carePlan),
        ),
        MfButton(
          label: l.careFindAProfessional,
          icon: Symbols.person_search,
          onPressed: () => context.go(Routes.care),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        final split = box.maxWidth - pad * 2 >= 820;

        final listPane = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppointmentTabs(showCounts: split || box.maxWidth > 560),
            const SizedBox(height: 16),
            AppointmentList(
              selectedId: split ? selectedId : null,
              onSelect: split ? (id) => setState(() => _selected = id) : null,
            ),
            const SizedBox(height: 16),
            const CarePlanLinkCard(),
            const SizedBox(height: 16),
            const ProSavingsNote(),
          ],
        );

        Widget detailPane() {
          if (selected == null) {
            return MfCard(
              padding: const EdgeInsets.all(32),
              child: AppointmentsEmpty(tab: tab),
            );
          }
          return MfCard(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CareHeading(
                        l.careAppointmentTitle,
                        style: context.type.section,
                      ),
                    ),
                    appointmentStatusBadge(selected, now),
                  ],
                ),
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: context.motion(MfMotion.component),
                  child: KeyedSubtree(
                    key: ValueKey('${selected.id}-${selected.status}'),
                    child: AppointmentDetailBody(
                      appointment: selected,
                      previewJoinOpen: widget.previewJoin,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        Widget body;
        if (split) {
          body = Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(width: 400, child: listPane),
              const SizedBox(width: 24),
              Expanded(child: detailPane()),
            ],
          );
        } else if (widget.selectedId != null) {
          final a = ref.watch(appointmentByIdProvider(widget.selectedId!));
          body = a == null
              ? const _Missing()
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: MfButton.ghost(
                        label: l.careAllAppointments,
                        icon: Symbols.arrow_back,
                        onPressed: () => context.go(Routes.appointments),
                      ),
                    ),
                    const SizedBox(height: 12),
                    MfCard(
                      padding: const EdgeInsets.all(24),
                      child: AppointmentDetailBody(
                        appointment: a,
                        previewJoinOpen: widget.previewJoin,
                      ),
                    ),
                  ],
                );
        } else {
          body = listPane;
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(pad),
          child: MfContentWidth(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MfRise(child: header),
                const SizedBox(height: 24),
                MfRise(index: 1, child: body),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Missing extends StatelessWidget {
  const _Missing();

  @override
  Widget build(BuildContext context) => CareStatePanel(
    icon: Symbols.event_busy,
    tone: MfTone.neutral,
    title: context.l10n.careAppointmentNotFoundTitle,
    body: context.l10n.careAppointmentNotFoundBodyWeb,
    primary: context.l10n.careAllAppointments,
    onPrimary: () => context.go(Routes.appointments),
  );
}
