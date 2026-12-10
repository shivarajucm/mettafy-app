import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../../../billing/presentation/pro_prompts.dart';
import '../shared/booking_steps.dart';
import '../shared/care_search_field.dart';
import '../shared/care_widgets.dart';
import '../shared/care_load.dart';

/// WEB / Care / Find a Professional — filters beside results; on wide
/// screens the selected professional previews in a side panel (list + detail).
class FindProfessionalWeb extends ConsumerStatefulWidget {
  const FindProfessionalWeb({super.key});

  @override
  ConsumerState<FindProfessionalWeb> createState() =>
      _FindProfessionalWebState();
}

class _FindProfessionalWebState extends ConsumerState<FindProfessionalWeb> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final pad = MfBreakpoints.margin(context.mfSize);
    final pros = ref.watch(filteredProfessionalsProvider);
    final f = ref.watch(careFiltersProvider);
    final selected =
        pros.where((p) => p.id == _selected).firstOrNull ?? pros.firstOrNull;

    final l = context.l10n;
    final header = MfPageHeader(
      title: l.careFindAProfessional,
      subtitle: l.careFindWebSubtitle,
      actions: [
        MfButton.secondary(
          label: l.careYourAppointments,
          icon: Symbols.calendar_month,
          onPressed: () => context.go(Routes.appointments),
        ),
      ],
    );

    return LayoutBuilder(
      builder: (context, box) {
        final inner = box.maxWidth - pad * 2;
        final showRail = inner >= 760;
        final showPreview = inner >= 1040;

        Widget results(bool withPreview) {
          final cards = [
            for (var i = 0; i < pros.length; i++)
              MfRise(
                index: i,
                child: ProfessionalCard(
                  pro: pros[i],
                  selected: withPreview && pros[i].id == selected?.id,
                  onTap: withPreview
                      ? () => setState(() => _selected = pros[i].id)
                      : () => context.go(Routes.professional(pros[i].id)),
                ),
              ),
          ];
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(child: CareSearchField()),
                  if (!showRail) ...[
                    const SizedBox(width: 12),
                    MfButton.secondary(
                      label: f.sheetCount == 0
                          ? l.careFilters
                          : l.careFiltersCount(f.sheetCount),
                      icon: Symbols.tune,
                      onPressed: () => showCareFilters(context),
                    ),
                  ],
                ],
              ),
              if (!showRail) ...[
                const SizedBox(height: 16),
                const CareKindChips(padding: 0),
                if (f.sheetCount > 0) ...[
                  const SizedBox(height: 12),
                  const ActiveFilterChips(),
                ],
              ],
              const SizedBox(height: 16),
              Semantics(
                liveRegion: true,
                child: Text(
                  pros.isEmpty
                      ? l.careNoMatches
                      : l.careVerifiedProCount(pros.length),
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
              const ProConsultNote(),
              const SizedBox(height: 12),
              if (careProsLoadView(ref) case final load?)
                load
              else if (pros.isEmpty)
                const MfCard(child: NoProfessionalsState())
              else if (withPreview)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final w in cards) ...[w, const SizedBox(height: 12)],
                  ],
                )
              else
                MfAutoGrid(minItemWidth: 300, gap: 16, children: cards),
              const SizedBox(height: 16),
              const KindGuideCard(),
            ],
          );
        }

        final rail = SizedBox(
          width: 272,
          child: MfCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: CareHeading(
                        l.careFilters,
                        style: context.type.section,
                      ),
                    ),
                    MfButton.ghost(
                      label: l.careClearAll,

                      onPressed: f.isEmpty
                          ? null
                          : ref.read(careFiltersProvider.notifier).clearAll,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const CareFiltersPanel(showType: true),
              ],
            ),
          ),
        );

        Widget body;
        if (!showRail) {
          body = results(false);
        } else if (!showPreview) {
          body = Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              rail,
              const SizedBox(width: 24),
              Expanded(child: results(false)),
            ],
          );
        } else {
          body = Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              rail,
              const SizedBox(width: 24),
              Expanded(child: results(true)),
              const SizedBox(width: 24),
              SizedBox(
                width: 360,
                child: selected == null
                    ? const SizedBox.shrink()
                    : AnimatedSwitcher(
                        duration: context.motion(MfMotion.component),
                        child: _ProPreview(
                          key: ValueKey(selected.id),
                          pro: selected,
                        ),
                      ),
              ),
            ],
          );
        }

        return SingleChildScrollView(
          padding: EdgeInsets.all(pad),
          child: MfContentWidth(
            max: showPreview ? MfBreakpoints.contentMaxWide : null,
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

/// Side panel: who they are, what they can do, next times, book.
class _ProPreview extends ConsumerWidget {
  const _ProPreview({super.key, required this.pro});
  final Professional pro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    return Semantics(
      container: true,
      label: l.carePreviewOf(pro.name),
      child: MfCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ProfileHeader(pro: pro),
            const SizedBox(height: 16),
            MfCard(
              variant: MfCardVariant.soft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.careWhatKindDoes(pro.kind.label.toLowerCase()),
                    style: t.cardTitle,
                  ),
                  const SizedBox(height: 4),
                  Text(pro.kind.explainer, style: t.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              pro.bio,
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: t.bodySmall.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final m in pro.modes) MfBadge(m.label, icon: modeIcon(m)),
                MfBadge(
                  l.careFeeMinutes(formatInr(pro.feeInr), pro.sessionMinutes),
                ),
              ],
            ),
            const SizedBox(height: 20),
            NextAvailable(
              pro: pro,
              onPick: (d) => context.go(bookLocation(pro.id, at: d)),
            ),
            const SizedBox(height: 20),
            MfButton(
              label: l.careSeeAllAvailability,
              expand: true,
              onPressed: () => context.go(Routes.book(pro.id)),
            ),
            const SizedBox(height: 8),
            MfButton.ghost(
              label: l.careViewFullProfile,
              expand: true,
              onPressed: () => context.go(Routes.professional(pro.id)),
            ),
          ],
        ),
      ),
    );
  }
}
