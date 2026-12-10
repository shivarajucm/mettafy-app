import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart' show myProfessionalProvider;
import '../../data/assessment_repository.dart';
import '../../data/interpretation.dart';
import '../../domain/assessment_models.dart';
import '../../../safety/data/crisis_line.dart';

/// Pieces shared by the phone and wide layouts of the assessment feature.

// ── Formatting ──────────────────────────────────────────────────────────
String fmtDate(DateTime d) => localDate('d MMM y').format(d);
String fmtLongDate(DateTime d) => localDate('EEEE, d MMMM y').format(d);

/// Whole calendar days from [d] to [now] (default: the device clock).
/// Dates are compared as calendar days at noon, so a daylight-saving shift
/// never turns one day into zero or two.
int _daysAgo(DateTime d, [DateTime? now]) {
  final n = now ?? DateTime.now();
  final today = DateTime.utc(n.year, n.month, n.day, 12);
  final day = DateTime.utc(d.year, d.month, d.day, 12);
  return today.difference(day).inDays;
}

/// "Today", "Yesterday", "3 days ago"… for [d], relative to [now] (default:
/// the device clock; tests pass a fixed one).
String relativeDay(DateTime d, {DateTime? now}) {
  final days = _daysAgo(d, now);
  if (days <= 0) return l10n.assessToday;
  if (days == 1) return l10n.assessYesterday;
  if (days < 7) return l10n.assessDaysAgo(days);
  if (days < 14) return l10n.assessWeeksAgo(1);
  if (days < 60) return l10n.assessWeeksAgo(days ~/ 7);
  return l10n.assessMonthsAgo(days ~/ 30);
}

String questionsMeta(Instrument i) =>
    l10n.assessQuestionsMeta(i.count, i.minutes);

/// A chevron pointing forward in the reading direction.
IconData forwardChevron(BuildContext context) => Symbols.chevron_right;

// ── Status of an area in the catalogue ──────────────────────────────────
(String, MfTone) areaStatus(WidgetRef ref, Instrument i) {
  if (ref.watch(assessSessionsProvider).containsKey(i.id)) {
    return (l10n.assessStatusInProgress, MfTone.primary);
  }
  final last = ref.watch(latestRecordProvider(i.id));
  if (last == null) return (l10n.assessStatusNotStarted, MfTone.neutral);
  final r = relativeDay(last.completedAt);
  return (r, _daysAgo(last.completedAt) <= 0 ? MfTone.primary : MfTone.neutral);
}

// ── Rows inside a list card (.card.col > button.row) ─────────────────────
class AssessListCard extends StatelessWidget {
  const AssessListCard({super.key, required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++)
            DecoratedBox(
              decoration: BoxDecoration(
                border: i == children.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: c.bd)),
              ),
              child: children[i],
            ),
        ],
      ),
    );
  }
}

class AssessRow extends StatelessWidget {
  const AssessRow({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
    this.trailing,
    this.onTap,
    this.minHeight = 64,
    this.semanticLabel,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget? trailing;
  final VoidCallback? onTap;
  final double minHeight;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final row = ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 12, 8),
        child: Row(
          children: [
            if (icon != null) ...[
              MfIcon(icon!, color: c.pri),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title, style: context.type.cardTitle),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 12), trailing!],
            if (onTap != null) ...[
              const SizedBox(width: 12),
              MfIcon(forwardChevron(context), size: 20, color: c.tx2),
            ],
          ],
        ),
      ),
    );
    if (onTap == null) return row;
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      borderRadius: BorderRadius.zero,
      semanticLabel: semanticLabel ?? [title, subtitle].nonNulls.join(', '),
      child: row,
    );
  }
}

// ── Link with a 44 px touch target ──────────────────────────────────────
class AssessLink extends StatelessWidget {
  const AssessLink(this.text, {super.key, this.onTap, this.icon});
  final String text;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: const BoxConstraints(minHeight: 44),
    child: Align(
      alignment: AlignmentDirectional.centerStart,
      widthFactor: 1,
      child: MfLink(text, onTap: onTap, icon: icon),
    ),
  );
}

// ── Soft info note (.card.soft.row.g12.p16) ─────────────────────────────
class AssessInfoNote extends StatelessWidget {
  const AssessInfoNote(this.text, {super.key, this.link, this.onLink});
  final String text;
  final String? link;
  final VoidCallback? onLink;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(Symbols.info, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: context.type.bodySmall),
                if (link != null) AssessLink(link!, onTap: onLink),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Screening result, not a diagnosis" line used under every band.
class NotDiagnosisCaption extends StatelessWidget {
  const NotDiagnosisCaption({super.key});
  @override
  Widget build(BuildContext context) => Text(
    context.l10n.assessNotDiagnosisShort,
    style: context.type.caption.copyWith(color: context.mf.tx2),
  );
}

// ── Offline banner (MOB / States / Offline) ─────────────────────────────
class AssessOfflineBanner extends StatelessWidget {
  const AssessOfflineBanner({super.key, this.onRetry});
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Semantics(
      liveRegion: true,
      child: MfBanner(
        icon: Symbols.cloud_off,
        tone: MfTone.warn,
        title: l.assessOfflineTitle,
        body: l.assessOfflineBody,
        action: onRetry == null
            ? null
            : MfButton.ghost(
                label: l.assessRetry,
                size: MfButtonSize.dense,
                onPressed: onRetry,
              ),
      ),
    );
  }
}

/// The offline banner when the server can't be reached, an error banner
/// for other failures; both retry (send waiting saves, reload). Nothing
/// when all is well.
class AssessSyncBanner extends ConsumerWidget {
  const AssessSyncBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(assessStatusProvider);
    final retry = ref.read(assessStatusProvider.notifier).retry;
    if (status.error == null) return const SizedBox.shrink();
    if (status.offline) return AssessOfflineBanner(onRetry: retry);
    return MfErrorBanner(body: status.error!.message, onRetry: retry);
  }
}

/// Stand-in while the first load runs.
class AssessLoadingCard extends StatelessWidget {
  const AssessLoadingCard({super.key, this.lines = 2});
  final int lines;

  @override
  Widget build(BuildContext context) => MfSkeletonCard(lines: lines);
}

// ── In-progress check (soft card with resume) ───────────────────────────
class ResumeCheckCard extends StatelessWidget {
  const ResumeCheckCard({
    super.key,
    required this.instrument,
    required this.session,
    this.wide = false,
  });
  final Instrument instrument;
  final AssessmentSession session;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final n = instrument.count;
    final done = session.answeredCount + session.skipped.length;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: EdgeInsets.all(wide ? 24 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: c.sf,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: MfIcon(instrument.icon, color: c.pri),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(instrument.title, style: context.type.section),
                    Text(
                      l.assessQuestionsAboutMeta(n, instrument.minutes),
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfProgressBar(
            value: done / n,
            track: c.sf,
            label: l.assessAnsweredOf(done, n),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  wide
                      ? l.assessAnsweredOfSaved(done, n)
                      : l.assessAnsweredOf(done, n),
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
              const SizedBox(width: 12),
              MfButton(
                label: l.assessResume,
                semanticLabel: l.assessResumeCheck(instrument.title),
                onPressed: () =>
                    context.go(Routes.questionnaire(instrument.id)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Suggested next check ────────────────────────────────────────────────
class SuggestedCheckCard extends StatelessWidget {
  const SuggestedCheckCard({
    super.key,
    required this.suggestion,
    this.wide = false,
  });
  final AssessSuggestion suggestion;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final i = suggestion.instrument;
    return MfCard(
      onTap: () => context.go(Routes.instrument(i.id)),
      semanticLabel: l.assessSuggestedSemantic(i.title, suggestion.reason),
      padding: EdgeInsets.all(wide ? 24 : 16),
      child: Row(
        children: [
          MfIconTile(i.icon),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.assessSuggestedNext,
                  style: context.type.eyebrow.copyWith(color: c.pri),
                ),
                const SizedBox(height: 2),
                Text(
                  l.assessTitleWithMeta(i.title, questionsMeta(i)),
                  style: context.type.cardTitle,
                ),
                const SizedBox(height: 2),
                Text(
                  suggestion.reason,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          MfIcon(forwardChevron(context), size: 20, color: c.tx2),
        ],
      ),
    );
  }
}

// ── "By area" catalogue ─────────────────────────────────────────────────
class AreaCatalogueList extends ConsumerWidget {
  const AreaCatalogueList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(assessCatalogueProvider);
    return AssessListCard(
      children: [
        for (final i in list)
          Builder(
            builder: (context) {
              final (label, tone) = areaStatus(ref, i);
              return AssessRow(
                icon: i.icon,
                title: i.listLabel,
                subtitle: questionsMeta(i),
                trailing: MfBadge(label, tone: tone),
                semanticLabel: context.l10n.assessCatalogueRowSemantic(
                  i.listLabel,
                  questionsMeta(i),
                  label,
                ),
                onTap: () => context.go(Routes.instrument(i.id)),
              );
            },
          ),
      ],
    );
  }
}

String get focusedNote => l10n.assessFocusedNote;

// ── Band with labels (.band + .grid3) ───────────────────────────────────
class ResultBand extends StatelessWidget {
  const ResultBand({super.key, required this.band, this.showLabels = true});
  final ScreeningBand band;
  final bool showLabels;

  @override
  Widget build(BuildContext context) => Semantics(
    label: bandSentence(band),
    excludeSemantics: true,
    child: MfBand(active: band.index, labels: showLabels ? bandLabels : null),
  );
}

/// Per-area bands for the wellbeing check.
class DomainBands extends StatelessWidget {
  const DomainBands({super.key, required this.domains});
  final List<DomainResult> domains;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < domains.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          Semantics(
            label: domains[i].band == null
                ? l.assessDomainNotEnoughSemantic(
                    assessDomainLabel(domains[i].name),
                  )
                : l.assessDomainBandSemantic(
                    assessDomainLabel(domains[i].name),
                    bandLower(domains[i].band!),
                  ),
            excludeSemantics: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        assessDomainLabel(domains[i].name),
                        style: context.type.cardTitle,
                      ),
                    ),
                    Text(
                      domains[i].band == null
                          ? l.assessDomainNotEnough
                          : bandShort(domains[i].band!),
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                domains[i].band == null
                    ? Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: c.sf2,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      )
                    : MfBand(active: domains[i].band!.index),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

// ── Result hero (.card.col.g16.p20) ─────────────────────────────────────
class ResultHeroCard extends StatelessWidget {
  const ResultHeroCard({
    super.key,
    required this.copy,
    required this.result,
    this.wide = false,
  });

  final ResultCopy copy;
  final ScoreResult result;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: EdgeInsets.all(wide ? 24 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(copy.icon, tone: copy.tone),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.assessScreeningResultEyebrow,
                      style: context.type.eyebrow.copyWith(color: c.tx2),
                    ),
                    const SizedBox(height: 4),
                    Semantics(
                      header: true,
                      child: Text(
                        copy.headline,
                        style: wide ? context.type.h2 : context.type.h3,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (copy.showBand && result.band != null) ...[
            const SizedBox(height: 16),
            ResultBand(band: result.band!),
          ],
          if (result.domains.isNotEmpty && result.complete) ...[
            const SizedBox(height: 16),
            DomainBands(domains: result.domains),
          ],
          const SizedBox(height: 16),
          Text(copy.body, style: context.type.body),
        ],
      ),
    );
  }
}

// ── Professional review card ────────────────────────────────────────────
class ReviewCard extends StatelessWidget {
  const ReviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MfIconTile(Symbols.stethoscope, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l.assessReviewCardTitle,
                        style: context.type.section,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l.assessReviewCardBody,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfButton(
            label: l.assessFindProfessional,
            expand: true,
            onPressed: () => context.go(Routes.care),
          ),
          const SizedBox(height: 12),
          Text(
            l.assessReviewCardCrisis(crisisLine),
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AssessLink(
              l.assessGetHelpNow,
              icon: forwardChevron(context),
              onTap: () => context.push(Routes.crisis),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Next steps ──────────────────────────────────────────────────────────
class NextStepsCard extends ConsumerWidget {
  const NextStepsCard({
    super.key,
    required this.instrument,
    required this.steps,
  });
  final Instrument instrument;
  final List<NextStep> steps;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AssessListCard(
      children: [
        for (final s in steps)
          AssessRow(
            icon: s.icon,
            title: s.title,
            subtitle: s.detail,
            minHeight: 60,
            onTap: () => runNextStep(context, ref, instrument, s),
          ),
      ],
    );
  }
}

Future<void> runNextStep(
  BuildContext context,
  WidgetRef ref,
  Instrument instrument,
  NextStep s,
) async {
  switch (s.kind) {
    case NextStepKind.go:
      context.go(s.route!);
    case NextStepKind.push:
      context.push(s.route!);
    case NextStepKind.remind:
      showMfToast(
        context,
        context.l10n.assessRemindToast,
        icon: Symbols.event_repeat,
      );
    case NextStepKind.resume:
      context.go(Routes.questionnaire(instrument.id));
    case NextStepKind.restart:
      final s = ref.read(assessSessionsProvider)[instrument.id];
      final n = s?.answeredCount ?? 0;
      if (n > 0) {
        final ok = await showMfConfirm(
          context,
          title: context.l10n.assessStartAgainTitle,
          body: context.l10n.assessStartAgainBody(n),
          cancel: context.l10n.assessKeepMyAnswers,
          confirm: context.l10n.assessStartAgain,
          destructive: true,
        );
        if (ok != true || !context.mounted) return;
      }
      final sessions = ref.read(assessSessionsProvider.notifier);
      try {
        await sessions.discard(instrument.id);
        // The consent ticks were given for this check: begin it afresh.
        // Without an earlier session, the details screen asks for them.
        if (s != null) {
          await sessions.start(instrument.id, shareConsent: s.shareConsent);
        }
      } on ApiException catch (e) {
        if (context.mounted) showMfToast(context, e.message);
        return;
      }
      if (context.mounted) context.go(Routes.questionnaire(instrument.id));
  }
}

// ── Sharing status on a result ──────────────────────────────────────────
class SharedStatusBanner extends ConsumerWidget {
  const SharedStatusBanner({super.key, required this.record});
  final AssessmentRecord record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return MfBanner(
      icon: Symbols.share,
      tone: MfTone.coral,
      title: l.assessSharedWith(record.sharedWith ?? ''),
      body: l.assessSharedBody,
      action: MfButton.ghost(
        label: l.assessStop,
        semanticLabel: l.assessStopSharing,
        size: MfButtonSize.dense,
        onPressed: () async {
          try {
            await ref
                .read(assessHistoryProvider.notifier)
                .stopSharing(record.id);
            if (context.mounted) {
              showMfToast(context, context.l10n.assessSharingStopped);
            }
          } on ApiException catch (e) {
            if (context.mounted) showMfToast(context, e.message);
          }
        },
      ),
    );
  }
}

// ── Sheets ──────────────────────────────────────────────────────────────
Future<void> showHowWorkedOut(
  BuildContext context,
  Instrument ins,
  AssessmentRecord? record,
) {
  final c = context.mf;
  final l = context.l10n;
  final r = record?.result;
  return showMfSheet<void>(
    context,
    title: l.assessHowWorkedOut,
    scrollable: true,
    builder: (ctx) {
      Widget line(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 130,
              child: Text(k, style: ctx.type.bodySmall.copyWith(color: c.tx2)),
            ),
            Expanded(child: Text(v, style: ctx.type.bodySmall.w5)),
          ],
        ),
      );
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.assessHowWorkedOutBody, style: ctx.type.bodySmall),
          const SizedBox(height: 12),
          line(l.assessHowCheck, l.assessHowCheckValue(ins.title, ins.code)),
          line(l.assessHowInstrumentVersion, ins.version),
          line(
            l.assessHowScoringVersion,
            record?.scoringVersion ?? ins.scoringVersion,
          ),
          line(
            l.assessHowWordingVersion,
            record?.interpretationVersion ?? ins.interpretationVersion,
          ),
          if ((r == null ? null : reportedScoreLine(r)) case final s?)
            line(s.label, s.value),
          if (r?.dailyLife case final d?) line(l.assessHowDailyLife, d.label),
          if (r != null && r.skipped > 0)
            line(l.assessHowSkipped, l.assessQuestionCount(r.skipped)),
          if (record != null)
            line(l.assessHowCompleted, fmtLongDate(record.completedAt)),
          if (ins.attribution.isNotEmpty)
            line(l.assessHowSource, ins.attribution),
          const SizedBox(height: 12),
          Text(
            l.assessHowWorkedOutNote,
            style: ctx.type.caption.copyWith(color: c.tx2),
          ),
        ],
      );
    },
  );
}

/// "Share with …" heading for a result: the person's own professional
/// ([pro]) when they have one, else "your professional".
class ShareTargetHeading extends StatelessWidget {
  const ShareTargetHeading({super.key, required this.pro, this.header = false});
  final Professional? pro;

  /// Marks the title as a heading (the wide layout's share card).
  final bool header;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final p = pro;
    final title = Text(
      l.assessShareWith(p?.name ?? l.assessYourProfessional),
      style: context.type.cardTitle,
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (p != null)
          MfAvatar(p.initials, size: 44, coral: true)
        else
          const MfIconTile(Symbols.person, tone: MfTone.coral),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              header ? Semantics(header: true, child: title) : title,
              Text(
                l.assessShareBeforeConsultation,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Share with a professional (explicit consent) or download a summary.
Future<void> showShareSheet(
  BuildContext context,
  WidgetRef ref,
  AssessmentRecord record,
) {
  final l = context.l10n;
  // The person's professional when they have one; otherwise the share is
  // addressed to "your professional" and reaches whoever they book.
  final pro = ref.read(myProfessionalProvider);
  final proName = pro?.name ?? l.assessYourProfessional;
  return showMfSheet<void>(
    context,
    title: l.assessShareTitle,
    scrollable: true,
    builder: (ctx) {
      var agreed = false;
      var busy = false;
      return StatefulBuilder(
        builder: (ctx, setState) {
          final c = ctx.mf;
          final shared = record.sharedWith != null;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!shared) ...[
                ShareTargetHeading(pro: pro),
                const SizedBox(height: 12),
                MfPressable(
                  onTap: () => setState(() => agreed = !agreed),
                  selected: agreed,
                  semanticLabel: l.assessShareAgreeSemantic(proName),
                  pressScale: 1,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 52),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsetsDirectional.only(top: 2),
                          child: MfCheckbox(value: agreed),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l.assessShareAgree(proName),
                            style: ctx.type.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                MfButton(
                  label: l.assessShareResult,
                  expand: true,
                  onPressed: agreed && !busy
                      ? () async {
                          setState(() => busy = true);
                          try {
                            // The tick is recorded as sharing consent.
                            await ref
                                .read(assessHistoryProvider.notifier)
                                .share(record.id);
                          } on ApiException catch (e) {
                            if (ctx.mounted) setState(() => busy = false);
                            if (context.mounted) {
                              showMfToast(context, e.message);
                            }
                            return;
                          }
                          if (ctx.mounted) Navigator.pop(ctx);
                          if (context.mounted) {
                            showMfToast(context, l.assessSharedWith(proName));
                          }
                        }
                      : null,
                ),
              ] else
                Text(
                  l.assessShareAlready(record.sharedWith!),
                  style: ctx.type.bodySmall,
                ),
              const SizedBox(height: 8),
              MfButton.secondary(
                label: l.assessDownloadSummary,
                icon: Symbols.download,
                expand: true,
                onPressed: () {
                  Navigator.pop(ctx);
                  showMfToast(context, l.assessSummarySaved);
                },
              ),
              const SizedBox(height: 12),
              Text(
                l.assessShareNote,
                style: ctx.type.caption.copyWith(color: c.tx2),
              ),
            ],
          );
        },
      );
    },
  );
}

/// "Why am I being asked this?"
Future<void> showWhyAsked(BuildContext context, Instrument ins, int index) {
  final q = ins.questions[index];
  final l = context.l10n;
  return showMfSheet<void>(
    context,
    title: l.assessWhyTitle,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (q.topic != null) ...[
          Text(
            l.assessWhyTopic(q.topic!.toLowerCase()),
            style: ctx.type.bodySmall.w6,
          ),
          const SizedBox(height: 8),
        ],
        Text(q.why ?? ins.why, style: ctx.type.bodySmall),
        const SizedBox(height: 12),
        Text(
          l.assessWhyPrivacy,
          style: ctx.type.caption.copyWith(color: ctx.mf.tx2),
        ),
        const SizedBox(height: 16),
        MfButton.secondary(
          label: l.assessGotIt,
          expand: true,
          onPressed: () => Navigator.pop(ctx),
        ),
      ],
    ),
  );
}

// ── Full-page states ────────────────────────────────────────────────────
/// MOB / States / Permission Denied — focused screenings.
class LockedCheckBody extends StatelessWidget {
  const LockedCheckBody({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const MfIconTile(
          Symbols.lock,
          size: MfTileSize.large,
          tone: MfTone.neutral,
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          child: Text(
            context.l10n.assessLockedTitle,
            style: context.type.h2,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 310),
          child: Text(
            context.l10n.assessLockedBody,
            style: context.type.body.copyWith(color: c.tx2),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class LockedCheckActions extends StatelessWidget {
  const LockedCheckActions({super.key});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      MfButton(
        label: context.l10n.assessFindProfessional,
        size: MfButtonSize.large,
        expand: true,
        onPressed: () => context.go(Routes.care),
      ),
      const SizedBox(height: 8),
      MfButton.ghost(
        label: context.l10n.assessBackToAssessments,
        expand: true,
        onPressed: () => context.go(Routes.assess),
      ),
    ],
  );
}

class CheckNotFound extends StatelessWidget {
  const CheckNotFound({super.key});

  @override
  Widget build(BuildContext context) => Material(
    color: context.mf.bg,
    child: SafeArea(
      child: Column(
        children: [
          MfTopBar(onBack: () => context.go(Routes.assess)),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: MfEmptyState(
                    icon: Symbols.assignment,
                    title: context.l10n.assessNotFoundTitle,
                    body: context.l10n.assessNotFoundBody,
                    action: context.l10n.assessBackToAssessments,
                    onAction: () => context.go(Routes.assess),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Earlier results for the same check (results are compared only with your
/// own earlier results from the same check).
class EarlierResultLine extends ConsumerWidget {
  const EarlierResultLine({super.key, required this.record});
  final AssessmentRecord record;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final earlier =
        ref
            .watch(assessHistoryProvider)
            .where(
              (r) =>
                  r.instrumentId == record.instrumentId &&
                  r.completedAt.isBefore(record.completedAt),
            )
            .toList()
          ..sort((a, b) => b.completedAt.compareTo(a.completedAt));
    final prev = earlier.isEmpty ? null : earlier.first;
    final l = context.l10n;
    final g = record.guidance;
    final change = g?.change;
    final String line;
    if (change != null) {
      final on = fmtDate(change.previousOn);
      line = switch (change.direction) {
        ChangeDirection.better => l.assessChangeBetter(on),
        ChangeDirection.worse => l.assessChangeWorse(on),
        ChangeDirection.same => l.assessChangeSame(on),
      };
    } else if (prev?.result.band == null) {
      line = l.assessFirstResult;
    } else {
      line = l.assessLastTime(
        fmtDate(prev!.completedAt),
        bandLower(prev.result.band!),
      );
    }
    final recheck = g?.recheckOn;
    final style = context.type.bodySmall.copyWith(color: c.tx2);
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(line, style: style),
              if (recheck != null) ...[
                const SizedBox(height: 4),
                Text(l.assessRecheckOn(fmtDate(recheck)), style: style),
              ],
            ],
          ),
        ),
        AssessLink(
          context.l10n.assessHistoryLink,
          icon: forwardChevron(context),
          onTap: () => context.go(Routes.assessHistory),
        ),
      ],
    );
  }
}

/// Your results for one check over time: a single calm line of the score
/// in its published form (no legend: one series). Shown from the second
/// result on; the history list is the table view. Only results reported in
/// the same unit are drawn together.
class ResultTrendCard extends ConsumerWidget {
  const ResultTrendCard({super.key, required this.record, this.gapBefore = 0});
  final AssessmentRecord record;

  /// Space above the card, only when it shows.
  final double gapBefore;

  static const maxPoints = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rep = record.result.reported;
    if (rep == null) return const SizedBox.shrink();
    final points =
        ref
            .watch(assessHistoryProvider)
            .where(
              (r) =>
                  r.instrumentId == record.instrumentId &&
                  r.result.reported?.unit == rep.unit &&
                  !r.completedAt.isAfter(record.completedAt),
            )
            .toList()
          ..sort((a, b) => a.completedAt.compareTo(b.completedAt));
    if (points.length < 2) return const SizedBox.shrink();
    final shown = points.length > maxPoints
        ? points.sublist(points.length - maxPoints)
        : points;
    final ins = ref.watch(instrumentProvider(record.instrumentId));
    final c = context.mf;
    final l = context.l10n;
    String value(ReportedScore r) => switch (r.unit) {
      ScoreUnit.mean => fmtScoreNumber(r.value, fixed: true),
      ScoreUnit.percent => '${fmtScoreNumber(r.value)}%',
      _ => fmtScoreNumber(r.value),
    };
    final first = fmtDate(shown.first.completedAt);
    final last = fmtDate(shown.last.completedAt);
    final card = MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l.assessTrendTitle, style: context.type.section),
          ),
          const SizedBox(height: 4),
          Text(
            (ins?.higherIsBetter ?? false)
                ? l.assessTrendHigherBetter
                : l.assessTrendHigherHarder,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 16),
          MfLineChart(
            series: [
              for (final r in shown) r.result.reported!.value.toDouble(),
            ],
            min: rep.min.toDouble(),
            max: rep.max.toDouble(),
            gridLines: 2,
            height: 120,
            labels: [first, last],
            semanticLabel: l.assessTrendSemantic(
              shown.length,
              first,
              last,
              value(shown.last.result.reported!),
            ),
          ),
        ],
      ),
    );
    return gapBefore == 0
        ? card
        : Padding(
            padding: EdgeInsetsDirectional.only(top: gapBefore),
            child: card,
          );
  }
}
