import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/resources_repository.dart';
import '../shared/resource_search.dart';
import '../shared/resources_cards.dart';

/// MOB / Resources — crisis lines first, then guides and questions.
class ResourcesMobile extends ConsumerWidget {
  const ResourcesMobile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final guides = ref.watch(filteredGuidesProvider);
    return Material(
      color: c.bg,
      child: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(l.profResourcesTitle, style: context.type.h2),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.profResourcesSubtitle,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
              sliver: SliverList.list(
                children: [
                  const MfRise(child: CrisisResourcesCard()),
                  const SizedBox(height: 24),
                  MfRise(index: 1, child: MfSectionHeader(l.profGuidesHeader)),
                  const SizedBox(height: 12),
                  const ResourceSearch(),
                  const SizedBox(height: 12),
                  const ResourceTopicChips(),
                  const SizedBox(height: 16),
                  if (guides.isEmpty)
                    const NoGuidesFound()
                  else
                    for (var i = 0; i < guides.length; i++) ...[
                      if (i > 0) const SizedBox(height: 16),
                      MfRise(
                        index: 2 + i,
                        child: GuideCard(guide: guides[i]),
                      ),
                    ],
                  const SizedBox(height: 24),
                  MfSectionHeader(l.profCommonQuestions),
                  const SizedBox(height: 12),
                  const FaqList(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
