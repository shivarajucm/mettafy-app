import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/care_search_field.dart';
import '../shared/care_widgets.dart';
import '../shared/care_load.dart';

/// MOB / Care / Find a Professional. Each card says what that kind of
/// professional can and cannot do before any price or time.
class FindProfessionalMobile extends ConsumerWidget {
  const FindProfessionalMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final f = ref.watch(careFiltersProvider);
    final pros = ref.watch(filteredProfessionalsProvider);
    final count = f.sheetCount;
    final l = context.l10n;

    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            MfTopBar(
              title: l.careFindAProfessional,
              actions: [
                MfIconButton(
                  icon: Symbols.calendar_month,
                  label: l.careYourAppointments,
                  onPressed: () => context.go(Routes.appointments),
                ),
                MfIconButton(
                  icon: Symbols.tune,
                  label: count == 0 ? l.careFilters : l.careFiltersOn(count),
                  badge: count > 0,
                  onPressed: () => showCareFilters(context),
                ),
              ],
            ),
            Expanded(
              child: ListView(
                // Bottom space keeps the last card clear of the floating orb.
                padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 96),
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: CareSearchField(),
                  ),
                  const SizedBox(height: 16),
                  const CareKindChips(),
                  if (count > 0) ...[
                    const SizedBox(height: 12),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: ActiveFilterChips(),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Semantics(
                          liveRegion: true,
                          child: Text(
                            pros.isEmpty
                                ? l.careNoMatches
                                : l.careVerifiedProCount(pros.length),
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                        ),
                        const ProConsultNote(),
                        const SizedBox(height: 8),
                        if (careProsLoadView(ref) case final load?)
                          load
                        else if (pros.isEmpty)
                          const NoProfessionalsState()
                        else
                          for (var i = 0; i < pros.length; i++) ...[
                            MfRise(
                              index: i,
                              child: ProfessionalCard(
                                pro: pros[i],
                                onTap: () =>
                                    context.go(Routes.professional(pros[i].id)),
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        const SizedBox(height: 4),
                        MfRise(
                          index: pros.length,
                          child: const KindGuideCard(),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          l.careRegistrationCheckedNote,
                          textAlign: TextAlign.center,
                          style: context.type.caption.copyWith(color: c.tx3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
