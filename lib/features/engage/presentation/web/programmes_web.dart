import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engage_api.dart';
import '../shared/programme_parts.dart';

class _WebPage extends StatelessWidget {
  const _WebPage({required this.header, required this.body});

  final Widget header, body;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(child: header),
            const SizedBox(height: 24),
            MfRise(
              index: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: body,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProgrammesWeb extends StatelessWidget {
  const ProgrammesWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return _WebPage(
      header: MfPageHeader(
        breadcrumbs: [l.wellMyWellness, l.engageProgrammes],
        title: l.engageProgrammes,
        subtitle: l.engageProgrammesExploreBody,
      ),
      body: const ProgrammeListBody(),
    );
  }
}

class ProgrammeWeb extends ConsumerWidget {
  const ProgrammeWeb({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final title = ref.watch(programmeProvider(id)).value?.title ?? '';
    return _WebPage(
      header: MfPageHeader(
        breadcrumbs: [l.wellMyWellness, l.engageProgrammes, title],
        title: title,
      ),
      body: ProgrammeDetailBody(id: id),
    );
  }
}
