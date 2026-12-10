import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engage_api.dart';
import '../shared/programme_parts.dart';

class ProgrammesMobile extends StatelessWidget {
  const ProgrammesMobile({super.key});

  @override
  Widget build(BuildContext context) => MfPhonePage(
    topBar: MfTopBar(
      title: context.l10n.engageProgrammes,
      onBack: () =>
          context.canPop() ? context.pop() : context.go(Routes.explore),
    ),
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
    children: const [ProgrammeListBody()],
  );
}

class ProgrammeMobile extends ConsumerWidget {
  const ProgrammeMobile({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MfPhonePage(
    topBar: MfTopBar(
      title:
          ref.watch(programmeProvider(id)).value?.title ??
          context.l10n.engageProgrammes,
      onBack: () =>
          context.canPop() ? context.pop() : context.go(Routes.programmes),
    ),
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
    children: [ProgrammeDetailBody(id: id)],
  );
}
