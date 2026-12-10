import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/resources_repository.dart';
import '../shared/resource_search.dart';
import '../shared/resources_cards.dart';

/// WEB / Resources — guides grid and questions, with crisis lines in a
/// right panel that is always in view on desktop.
class ResourcesWeb extends ConsumerWidget {
  const ResourcesWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final guides = ref.watch(filteredGuidesProvider);

    final main = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfSectionHeader(l.profGuidesHeader),
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: const ResourceSearch(),
          ),
        ),
        const SizedBox(height: 12),
        const ResourceTopicChips(wrap: true),
        const SizedBox(height: 16),
        if (guides.isEmpty)
          const NoGuidesFound()
        else
          MfAutoGrid(
            minItemWidth: 260,
            maxColumns: 3,
            children: [for (final g in guides) GuideCard(guide: g)],
          ),
        const SizedBox(height: 32),
        MfSectionHeader(l.profCommonQuestions),
        const SizedBox(height: 12),
        const FaqList(),
      ],
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.profResourcesTitle,
                subtitle: l.profResourcesWebSubtitle,
              ),
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, box) {
                if (box.maxWidth < 900) {
                  return MfRise(
                    index: 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const CrisisResourcesCard(),
                        const SizedBox(height: 24),
                        main,
                      ],
                    ),
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: MfRise(index: 1, child: main)),
                    const SizedBox(width: 24),
                    const SizedBox(
                      width: MfBreakpoints.rightPanelMax,
                      child: MfRise(index: 2, child: CrisisResourcesCard()),
                    ),
                  ],
                );
              },
            ),
            SizedBox(height: pad),
            Center(
              child: Text(
                l.profDisclaimer,
                style: context.type.caption.copyWith(color: c.tx3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
