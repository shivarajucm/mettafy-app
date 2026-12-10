import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/responsive/breakpoints.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/care_repository.dart';
import 'shared/care_widgets.dart';
import 'shared/care_load.dart';

/// Route `/appointments/:id/feedback` · MOB / Appointment / Feedback.
/// One simple form; on wide screens it sits in a centred column.
class FeedbackScreen extends ConsumerStatefulWidget {
  const FeedbackScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<FeedbackScreen> createState() => _FeedbackScreenState();
}

class _FeedbackScreenState extends ConsumerState<FeedbackScreen> {
  SessionRating? _rating;
  bool _concern = false;
  bool _sent = false;
  final _comment = TextEditingController();

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  void _send() {
    ref
        .read(feedbackProvider.notifier)
        .submit(
          widget.id,
          FeedbackEntry(_rating!, _comment.text.trim(), concern: _concern),
        );
    setState(() => _sent = true);
  }

  void _skip() => context.canPop() ? context.pop() : context.go(Routes.home);

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final a = ref.watch(appointmentByIdProvider(widget.id));
    if (a == null) return const CareAppointmentMissing();
    final p = a.professional;
    final plan = ref.watch(carePlanProvider);
    final followUp = plan != null && plan.author.id == p.id;
    final l = context.l10n;

    final form = <Widget>[
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(l.careFeedbackTitle(p.shortName), style: t.h2),
          const SizedBox(height: 8),
          Text(
            l.careFeedbackIntro(p.shortName),
            style: t.body.copyWith(color: c.tx2),
          ),
        ],
      ),
      Semantics(
        label: l.careFeedbackRatingGroup,
        container: true,
        child: Row(
          children: [
            for (final r in SessionRating.values) ...[
              if (r.index > 0) const SizedBox(width: 8),
              Expanded(
                child: _RatingChip(
                  label: r.label,
                  selected: _rating == r,
                  onTap: () => setState(() => _rating = r),
                ),
              ),
            ],
          ],
        ),
      ),
      MfTextField(
        label: l.careFeedbackCommentLabel,
        hint: l.careOptional,
        controller: _comment,
        maxLines: 4,
        minLines: 2,
      ),
      if (followUp)
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const MfIconTile(Symbols.event_repeat, tone: MfTone.coral),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.careFollowUpSuggested(p.shortName),
                          style: t.cardTitle,
                        ),
                        Text(
                          l.careCarePlanUnderAppointments,
                          style: t.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              MfButton.secondary(
                label: l.careFindATime,
                expand: true,
                onPressed: () => context.go(Routes.book(p.id)),
              ),
            ],
          ),
        ),
      MfCard(
        variant: MfCardVariant.outline,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfPressable(
              onTap: () => setState(() => _concern = !_concern),
              semanticLabel: l.careConcernSemantics,
              selected: _concern,
              pressScale: .99,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 44),
                child: Row(
                  children: [
                    MfCheckbox(value: _concern),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.careConcernTitle, style: t.cardTitle),
                          Text(
                            l.careConcernBody(p.shortName),
                            style: t.caption.copyWith(color: c.tx2),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ];

    final sendBtn = MfButton(
      label: l.careSendFeedback,
      size: MfButtonSize.large,
      expand: true,
      onPressed: _rating == null ? null : _send,
    );

    final done = CareStatePanel(
      icon: Symbols.favorite,
      tone: MfTone.coral,
      title: l.careThankYou,
      body: _concern ? l.careFeedbackThanksConcern : l.careFeedbackThanks,
      primary: l.careBackToHome,
      onPrimary: () => context.go(Routes.home),
      secondary: followUp ? l.careViewCarePlan : l.careYourAppointments,
      onSecondary: () =>
          context.go(followUp ? Routes.carePlan : Routes.appointments),
    );

    if (context.isWide) {
      final pad = MfBreakpoints.margin(context.mfSize);
      return SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: MfContentWidth(
          max: 640,
          child: MfCard(
            padding: const EdgeInsets.all(32),
            child: _sent
                ? done
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: AlignmentDirectional.centerEnd,
                        child: MfButton.ghost(
                          label: l.careSkip,
                          onPressed: _skip,
                        ),
                      ),
                      for (var i = 0; i < form.length; i++) ...[
                        if (i > 0) const SizedBox(height: 24),
                        MfRise(index: i, child: form[i]),
                      ],
                      const SizedBox(height: 24),
                      sendBtn,
                    ],
                  ),
          ),
        ),
      );
    }

    return MfPhonePage(
      gap: 24,
      topBar: MfTopBar(
        showBack: false,
        actions: [
          if (!_sent)
            MfIconButton(
              icon: Symbols.close,
              label: l.careSkipFeedback,
              onPressed: _skip,
            ),
        ],
      ),
      footer: _sent ? null : sendBtn,
      children: _sent
          ? [done]
          : [
              for (var i = 0; i < form.length; i++)
                MfRise(index: i, child: form[i]),
            ],
    );
  }
}

/// Equal-width chip (.chip.f1.jc): label centred, selection shown by border,
/// fill and weight, never by colour alone.
class _RatingChip extends StatelessWidget {
  const _RatingChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(MfRadius.pill),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.component,
        curve: MfMotion.standard,
        height: 44,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? c.soft : c.sf,
          borderRadius: BorderRadius.circular(MfRadius.pill),
          border: Border.all(
            color: selected ? c.pri : (s.hovered ? c.bd2 : c.bd),
            width: 1.5,
          ),
        ),
        child: child,
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: context.type.body.copyWith(
          fontSize: 14,
          height: 20 / 14,
          color: selected ? c.pri : c.tx,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
        ),
      ),
    );
  }
}
