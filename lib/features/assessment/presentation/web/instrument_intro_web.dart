import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_widgets.dart';
import '../shared/intro_parts.dart';

/// WEB / Assessment / Details and Consent — description on the left, the
/// consent card with the start button on the right.
class InstrumentIntroWeb extends ConsumerStatefulWidget {
  const InstrumentIntroWeb({super.key, required this.instrument});
  final Instrument instrument;

  @override
  ConsumerState<InstrumentIntroWeb> createState() => _InstrumentIntroWebState();
}

class _InstrumentIntroWebState extends ConsumerState<InstrumentIntroWeb> {
  late final List<bool> _consents;

  @override
  void initState() {
    super.initState();
    final s = ref.read(assessSessionsProvider)[widget.instrument.id];
    _consents = [s != null, s != null, s?.shareConsent ?? false];
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final i = widget.instrument;
    final pad = MfBreakpoints.margin(context.mfSize);
    final offline = ref.watch(assessStatusProvider).error != null;

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IntroHeading(instrument: i, wide: true),
        const SizedBox(height: 24),
        Text(i.summary, style: context.type.bodyLarge),
        const SizedBox(height: 24),
        const ScreeningBoundaryNote(),
        const SizedBox(height: 16),
        IntroExpectations(instrument: i),
        const SizedBox(height: 16),
        Text(sourceNote(i), style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );

    final right = MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ConsentChecklist(
            values: _consents,
            onChanged: (k, v) => setState(() => _consents[k] = v),
          ),
          const SizedBox(height: 16),
          IntroActions(instrument: i, consents: _consents),
        ],
      ),
    );

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1040,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: MfBreadcrumbs([
                context.l10n.assessAssessments,
                i.title,
              ], onTap: (_) => context.go(Routes.assess)),
            ),
            const SizedBox(height: 24),
            if (offline) ...[
              const AssessSyncBanner(),
              const SizedBox(height: 24),
            ],
            MfRise(
              child: LayoutBuilder(
                builder: (context, box) {
                  if (box.maxWidth < 820) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [left, const SizedBox(height: 24), right],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: left),
                      const SizedBox(width: 32),
                      SizedBox(width: 380, child: right),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
