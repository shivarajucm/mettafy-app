import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/assessment_repository.dart';
import '../../domain/assessment_models.dart';
import '../shared/assess_widgets.dart';
import '../shared/intro_parts.dart';

/// MOB / Assessment / Details and Consent.
class InstrumentIntroMobile extends ConsumerStatefulWidget {
  const InstrumentIntroMobile({super.key, required this.instrument});
  final Instrument instrument;

  @override
  ConsumerState<InstrumentIntroMobile> createState() =>
      _InstrumentIntroMobileState();
}

class _InstrumentIntroMobileState extends ConsumerState<InstrumentIntroMobile> {
  late final List<bool> _consents;

  @override
  void initState() {
    super.initState();
    final s = ref.read(assessSessionsProvider)[widget.instrument.id];
    // Agreed when the check was started; otherwise every box starts empty.
    _consents = [s != null, s != null, s?.shareConsent ?? false];
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final i = widget.instrument;
    final offline = ref.watch(assessStatusProvider).error != null;
    return MfPhonePage(
      topBar: MfTopBar(onBack: () => context.go(Routes.assess)),
      footer: IntroActions(instrument: i, consents: _consents),
      children: [
        MfRise(child: IntroHeading(instrument: i)),
        if (offline) const AssessSyncBanner(),
        MfRise(index: 1, child: Text(i.summary, style: context.type.body)),
        const MfRise(index: 2, child: ScreeningBoundaryNote()),
        MfRise(index: 3, child: IntroExpectations(instrument: i)),
        MfRise(
          index: 4,
          child: ConsentChecklist(
            values: _consents,
            onChanged: (k, v) => setState(() => _consents[k] = v),
          ),
        ),
        Text(sourceNote(i), style: context.type.caption.copyWith(color: c.tx2)),
      ],
    );
  }
}
