import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../domain/assessment_models.dart';
import 'assess_widgets.dart';
import '../../../safety/data/crisis_line.dart';

/// MOB / Assessment / Question, Pause and Resume, Processing — and the
/// supportive safety interstitial (blueprint §10).

/// Top of a question: close, "Question 6 of 9" with a progress bar, Pause.
class QuestionTopBar extends StatelessWidget {
  const QuestionTopBar({
    super.key,
    required this.index,
    required this.total,
    required this.onPause,
  });

  final int index;
  final int total;
  final VoidCallback onPause;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final label = l.assessQuestionOf(index + 1, total);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 8),
      child: Row(
        children: [
          MfIconButton(
            icon: Symbols.close,
            label: l.assessPause,
            onPressed: onPause,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ExcludeSemantics(
                    child: Text(
                      label,
                      style: context.type.caption
                          .copyWith(color: c.tx2)
                          .tabular,
                    ),
                  ),
                  const SizedBox(height: 6),
                  MfProgressBar(value: (index + 1) / total, label: label),
                ],
              ),
            ),
          ),
          MfButton.ghost(label: l.assessPause, onPressed: onPause),
        ],
      ),
    );
  }
}

/// One question, one step.
class QuestionBody extends StatelessWidget {
  const QuestionBody({
    super.key,
    required this.instrument,
    required this.index,
    required this.selected,
    required this.onPick,
    this.onSkip,
    required this.onWhy,
  });

  final Instrument instrument;
  final int index;
  final int? selected;
  final ValueChanged<int> onPick;
  final VoidCallback? onSkip;
  final VoidCallback onWhy;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final q = instrument.questions[index];
    final options = instrument.optionsFor(index);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // The entry question and the closing daily-life question stand on
        // their own: the stem ("In the past month, have you…") doesn't lead
        // into them. Approved wording is shown exactly as written.
        if (!q.gate && !q.askIfAny && instrument.stem.isNotEmpty) ...[
          Text(
            instrument.wordingLoaded
                ? instrument.stem
                : instrument.stem.toUpperCase(),
            style: instrument.wordingLoaded
                ? context.type.bodySmall.copyWith(
                    color: c.tx2,
                    fontWeight: FontWeight.w600,
                  )
                : context.type.eyebrow.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 8),
        ],
        Semantics(header: true, child: Text(q.text, style: context.type.h2)),
        // Our plain-language topic stands in for licensed wording that isn't
        // loaded; next to the approved question it would only repeat it.
        if (q.topic != null && !instrument.wordingLoaded) ...[
          const SizedBox(height: 6),
          Text(
            l.assessQuestionAbout(q.topic!),
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ],
        const SizedBox(height: 24),
        Semantics(
          container: true,
          label: l.assessAnswerGroup,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var k = 0; k < options.length; k++) ...[
                if (k > 0) const SizedBox(height: 8),
                Semantics(
                  inMutuallyExclusiveGroup: true,
                  child: MfOption(
                    label: options[k].label,
                    selected: selected == options[k].value,
                    mark: MfOptionMark.none,
                    leading: MfRadio(selected: selected == options[k].value),
                    onTap: () => onPick(options[k].value),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 24,
          children: [
            if (onSkip != null)
              AssessLink(l.assessSkipQuestion, onTap: onSkip!),
            AssessLink(l.assessWhyAsked, onTap: onWhy),
          ],
        ),
      ],
    );
  }
}

/// Previous-question button (.btn.sec.lg, icon only).
class PreviousButton extends StatelessWidget {
  const PreviousButton({super.key, this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final enabled = onPressed != null;
    return MfPressable(
      onTap: onPressed,
      semanticLabel: context.l10n.assessPreviousQuestion,
      borderRadius: BorderRadius.circular(16),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: enabled ? (s.hovered ? c.sf2 : c.sf) : c.sf2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: enabled ? c.bd2 : Colors.transparent),
        ),
        child: child,
      ),
      child: Center(
        child: MfIcon(Symbols.arrow_back, color: enabled ? c.tx : c.tx3),
      ),
    );
  }
}

enum PauseChoice { keepGoing, saveAndExit, discard }

/// "Pause here?" — sheet on phones, centred panel on wide screens.
Future<PauseChoice?> showPauseSheet(
  BuildContext context, {
  required int answered,
  required int resumeAt,
}) {
  return showMfSheet<PauseChoice>(
    context,
    builder: (ctx) {
      final c = ctx.mf;
      final l = ctx.l10n;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l.assessPauseTitle, style: ctx.type.h3),
          ),
          const SizedBox(height: 4),
          Text(
            answered == 0
                ? l.assessPauseNothingSaved
                : l.assessPauseSaved(answered, resumeAt + 1),
            style: ctx.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: l.assessKeepGoing,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => Navigator.pop(ctx, PauseChoice.keepGoing),
          ),
          const SizedBox(height: 12),
          MfButton.secondary(
            label: answered == 0 ? l.assessLeave : l.assessSaveAndExit,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => Navigator.pop(ctx, PauseChoice.saveAndExit),
          ),
          if (answered > 0) ...[
            const SizedBox(height: 12),
            MfPressable(
              onTap: () => Navigator.pop(ctx, PauseChoice.discard),
              semanticLabel: l.assessDiscardAnswers,
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                height: 48,
                child: Center(
                  child: Text(
                    l.assessDiscardAnswers,
                    style: ctx.type.button.copyWith(color: c.errt),
                  ),
                ),
              ),
            ),
          ],
        ],
      );
    },
  );
}

/// MOB / States / Session Expired.
Future<bool?> showSessionExpired(
  BuildContext context, {
  required int answered,
  required int resumeAt,
}) {
  return showMfModal<bool>(
    context,
    builder: (ctx) {
      final c = ctx.mf;
      final l = ctx.l10n;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfIconTile(Symbols.lock_clock, tone: MfTone.neutral),
          ),
          const SizedBox(height: 12),
          Semantics(
            header: true,
            child: Text(l.assessExpiredTitle, style: ctx.type.h3),
          ),
          const SizedBox(height: 12),
          Text(
            l.assessExpiredBody(answered, resumeAt + 1),
            style: ctx.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          MfButton(
            label: l.assessLogInAgain,
            expand: true,
            onPressed: () => Navigator.pop(ctx, true),
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.assessNotNow,
            expand: true,
            onPressed: () => Navigator.pop(ctx, false),
          ),
        ],
      );
    },
  );
}

/// Supportive interstitial after an item-level safety response. Never
/// paywalled; offers human support first and lets the person continue.
class SafetyInterstitial extends StatelessWidget {
  const SafetyInterstitial({super.key, required this.onContinue});
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final wide = context.isWide;
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Align(
          alignment: AlignmentDirectional.centerStart,
          child: MfIconTile(
            Symbols.volunteer_activism,
            size: MfTileSize.large,
            tone: MfTone.coral,
          ),
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          liveRegion: true,
          child: Text(l.assessSafetyTitle, style: context.type.h2),
        ),
        const SizedBox(height: 8),
        Text(
          l.assessSafetyBody,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 20),
        AssessListCard(
          children: [
            AssessRow(
              icon: Symbols.call,
              title: l.assessSafetyTalkNow,
              subtitle: l.assessSafetyTalkNowDetail(crisisLine),
              onTap: () => context.push(Routes.crisis),
            ),
            AssessRow(
              icon: Symbols.person_search,
              title: l.assessSafetyBookPro,
              subtitle: l.assessStepProDetail,
              onTap: () => context.go(Routes.care),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(l.assessSafetyDanger, style: context.type.bodySmall.w6),
        const SizedBox(height: 8),
        Text(
          l.assessSafetyPrivacy,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ],
    );

    final actions = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfButton(
          label: l.assessSafetyGetSupport,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () => context.push(Routes.crisis),
        ),
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.assessSafetyContinue,
          expand: true,
          onPressed: onContinue,
        ),
      ],
    );

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.fromSTEB(20, wide ? 48 : 24, 20, 24),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    content,
                    if (wide) ...[const SizedBox(height: 32), actions],
                  ],
                ),
              ),
            ),
          ),
        ),
        if (!wide)
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 16),
            child: actions,
          ),
      ],
    );
  }
}

/// MOB / Assessment / Processing. Deterministic scoring, so no AI orb here:
/// a calm progress ring instead.
class ProcessingView extends StatelessWidget {
  const ProcessingView({
    super.key,
    required this.offline,
    required this.onShow,
    required this.onRetry,
  });

  final bool offline;
  final VoidCallback onShow;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (offline)
                const MfIconTile(
                  Symbols.cloud_off,
                  size: MfTileSize.large,
                  tone: MfTone.neutral,
                )
              else
                MfProgressRing(
                  value: .64,
                  size: 120,
                  label: l.assessProcessingLabel,
                  child: MfIcon(Symbols.assignment, size: 40, color: c.pri),
                ),
              const SizedBox(height: 24),
              Semantics(
                liveRegion: true,
                child: Column(
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        offline
                            ? l.assessProcessingOfflineTitle
                            : l.assessProcessingTitle,
                        style: context.type.h2,
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      offline
                          ? l.assessProcessingOfflineBody
                          : l.assessProcessingBody,
                      style: context.type.body.copyWith(color: c.tx2),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (offline) ...[
                MfButton(label: l.assessTryAgain, onPressed: onRetry),
                const SizedBox(height: 8),
                MfButton.ghost(
                  label: l.assessBackToAssessments,
                  onPressed: () => context.go(Routes.assess),
                ),
              ] else ...[
                const SizedBox(width: 200, child: MfProgressBar(value: .64)),
                const SizedBox(height: 24),
                MfButton.ghost(label: l.assessShowResult, onPressed: onShow),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
