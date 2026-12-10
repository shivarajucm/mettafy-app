import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart'
    show myProfessionalNameProvider;
import '../../data/assessment_repository.dart';
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';
import 'assess_widgets.dart';

/// MOB / Assessment / Details and Consent — pieces for both layouts.

class ConsentItem {
  const ConsentItem(this.title, this.detail, {this.required = true});
  final String title;
  final String detail;
  final bool required;
}

/// The consent ticks before a check. [pro] is the person's professional;
/// null (never booked) words the optional share as "your professional".
List<ConsentItem> consentItems({String? pro}) {
  return [
    ConsentItem(l10n.assessConsentScreening, l10n.assessConsentRequired),
    ConsentItem(l10n.assessConsentProcess, l10n.assessConsentRequired),
    ConsentItem(
      l10n.assessConsentShare(pro ?? l10n.assessYourProfessional),
      l10n.assessConsentShareDetail,
      required: false,
    ),
  ];
}

/// Eyebrow, title and fact badges.
class IntroHeading extends StatelessWidget {
  const IntroHeading({super.key, required this.instrument, this.wide = false});
  final Instrument instrument;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final i = instrument;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l.assessScreeningEyebrow,
          style: context.type.eyebrow.copyWith(color: c.pri),
        ),
        const SizedBox(height: 8),
        Semantics(
          header: true,
          child: Text(i.title, style: wide ? context.type.d2 : context.type.h1),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            MfBadge(l.assessQuestionCount(i.count)),
            MfBadge(l.assessAboutMinutes(i.minutes)),
            MfBadge(i.timeframeLabel),
            if (i.allowsSkip) MfBadge(l.assessSkipAnyQuestion),
          ],
        ),
      ],
    );
  }
}

class ScreeningBoundaryNote extends StatelessWidget {
  const ScreeningBoundaryNote({super.key});
  @override
  Widget build(BuildContext context) =>
      AssessInfoNote(context.l10n.assessBoundaryNote);
}

/// What to expect: privacy, saving, the result.
class IntroExpectations extends StatelessWidget {
  const IntroExpectations({super.key, required this.instrument});
  final Instrument instrument;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    Widget line(IconData icon, String text) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(icon, size: 20, color: c.tx2),
          const SizedBox(width: 12),
          Expanded(child: Text(text, style: context.type.bodySmall)),
        ],
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        line(Symbols.lock, context.l10n.assessExpectPrivate),
        line(Symbols.pause_circle, context.l10n.assessExpectPause),
        line(Symbols.notifications_off, context.l10n.assessExpectOnScreen),
      ],
    );
  }
}

class ConsentChecklist extends ConsumerWidget {
  const ConsentChecklist({
    super.key,
    required this.values,
    required this.onChanged,
  });
  final List<bool> values;
  final void Function(int index, bool value) onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final items = consentItems(pro: ref.watch(myProfessionalNameProvider));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: 4),
          child: Semantics(
            header: true,
            child: Text(
              context.l10n.assessBeforeYouStart,
              style: context.type.section,
            ),
          ),
        ),
        for (var i = 0; i < items.length; i++)
          MfPressable(
            onTap: () => onChanged(i, !values[i]),
            selected: values[i],
            pressScale: 1,
            semanticLabel: context.l10n.assessConsentSemantic(
              items[i].title,
              items[i].detail,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 52),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsetsDirectional.only(top: 2),
                      child: MfCheckbox(value: values[i]),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(items[i].title, style: context.type.body),
                          Text(
                            items[i].detail,
                            style: context.type.caption.copyWith(color: c.tx2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

String sourceNote(Instrument i) =>
    i.licensed ? l10n.assessSourceLicensed(i.code) : l10n.assessSourceOwn;

/// Start / resume actions. Required consents gate the start button.
class IntroActions extends ConsumerWidget {
  const IntroActions({
    super.key,
    required this.instrument,
    required this.consents,
  });

  final Instrument instrument;
  final List<bool> consents;

  bool get _ready => consents[0] && consents[1];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final session = ref.watch(assessSessionsProvider)[instrument.id];
    if (session != null) {
      final step = NextStep(
        Symbols.restart_alt,
        context.l10n.assessStartAgain,
        '',
        kind: NextStepKind.restart,
      );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton(
            label: context.l10n.assessResumeFromQuestion(session.index + 1),
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => context.go(Routes.questionnaire(instrument.id)),
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: context.l10n.assessStartAgain,
            expand: true,
            onPressed: () => runNextStep(context, ref, instrument, step),
          ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfButton(
          label: context.l10n.assessStartCheck,
          size: MfButtonSize.large,
          expand: true,
          onPressed: _ready
              ? () async {
                  try {
                    await ref
                        .read(assessSessionsProvider.notifier)
                        .start(instrument.id, shareConsent: consents[2]);
                  } on ApiException catch (e) {
                    if (context.mounted) showMfToast(context, e.message);
                    return;
                  }
                  if (context.mounted) {
                    context.go(Routes.questionnaire(instrument.id));
                  }
                }
              : null,
        ),
        if (!_ready) ...[
          const SizedBox(height: 8),
          Text(
            context.l10n.assessTickToContinue,
            textAlign: TextAlign.center,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ],
    );
  }
}
