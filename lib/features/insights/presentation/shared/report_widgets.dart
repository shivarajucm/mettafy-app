import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/billing_widgets.dart';
import '../../data/insights_repository.dart';
import 'insight_cards.dart';

EdgeInsets _pad(bool wide) => EdgeInsets.all(wide ? 24 : 20);

String reportTitle(InsightsRange r) => switch (r) {
  InsightsRange.week => l10n.insReportWeekly,
  InsightsRange.month => l10n.insReportMonthly,
  InsightsRange.quarter => l10n.insReportQuarterly,
};

/// Export: the chosen sections as structured text on the clipboard until
/// the PDF document service exists.
Future<void> exportReport(BuildContext context, WidgetRef ref) async {
  if (ref.read(reportProvider).sections.isEmpty) return;
  try {
    final j = await ref.read(reportProvider.notifier).export();
    await Clipboard.setData(
      ClipboardData(text: const JsonEncoder.withIndent('  ').convert(j)),
    );
    if (context.mounted) {
      showMfToast(
        context,
        context.l10n.insExportCopied,
        icon: Symbols.content_copy,
      );
    }
  } on ApiException catch (e) {
    if (context.mounted) showMfToast(context, e.message, icon: Symbols.error);
  }
}

/// The report itself (MOB / Insights / Weekly Report).
class ReportPreview extends ConsumerWidget {
  const ReportPreview({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final draft = ref.watch(reportProvider);
    final async = ref.watch(reportDataProvider(draft.range));
    final r = async.value;
    if (r == null) {
      if (async.hasError && isUpgradeError(async.error)) {
        return UpgradeCard(
          title: l.insQuarterlyUpgradeTitle,
          message: (async.error! as ApiException).message,
          backLabel: l.insUseMonthlyReport,
          onBack: () =>
              ref.read(reportProvider.notifier).setRange(InsightsRange.month),
        );
      }
      if (async.hasError) {
        return MfErrorBanner(
          title: l.insReportLoadFailed,
          body: async.error is ApiException
              ? (async.error! as ApiException).message
              : l.insCheckConnection,
          onRetry: () => ref.invalidate(reportDataProvider(draft.range)),
        );
      }
      return Semantics(
        label: l.insReportLoading,
        liveRegion: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const MfSkeleton(height: 72, radius: 20),
            SizedBox(height: wide ? 24 : 16),
            const MfSkeleton(height: 140, radius: 20),
          ],
        ),
      );
    }
    final s = r.summary;
    final copy = (
      well: r.wentWell,
      notice: r.notice,
      sTitle: r.suggestionTitle,
      sBody: r.suggestionBody,
    );

    Widget point(IconData icon, MfTone tone, String title, String body) =>
        MergeSemantics(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(icon, tone: tone, size: MfTileSize.small),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: context.type.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      body,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatRow(
          gap: wide ? 16 : 8,
          tiles: [
            StatTile(value: s.checkIns, label: l.insStatCheckins, dense: true),
            StatTile(value: s.practice, label: l.insStatPractice, dense: true),
            StatTile(value: s.sleep, label: l.insStatAvgSleep, dense: true),
          ],
        ),
        SizedBox(height: wide ? 24 : 16),
        MfCard(
          padding: _pad(wide),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              point(Symbols.thumb_up, MfTone.primary, l.insWentWell, copy.well),
              const SizedBox(height: 12),
              const MfDivider(),
              const SizedBox(height: 12),
              point(
                Symbols.visibility,
                MfTone.neutral,
                l.insWorthNoticing,
                copy.notice,
              ),
            ],
          ),
        ),
        if (!draft.suggestionDismissed) ...[
          SizedBox(height: wide ? 24 : 16),
          MfCard(
            padding: _pad(wide),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  draft.range == InsightsRange.week
                      ? l.insSuggestionNextWeek
                      : l.insSuggestion,
                  style: context.type.eyebrow.copyWith(color: c.pri),
                ),
                const SizedBox(height: 8),
                Text(copy.sTitle, style: context.type.cardTitle),
                const SizedBox(height: 4),
                Text(
                  copy.sBody,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: MfButton(
                        label: r.suggestionRoute == Routes.routine
                            ? l.insUpdateRoutine
                            : l.insTryIt,
                        onPressed: () => context.go(r.suggestionRoute),
                      ),
                    ),
                    const SizedBox(width: 8),
                    MfButton.ghost(
                      label: l.insNotNow,
                      onPressed: () =>
                          ref.read(reportProvider.notifier).dismissSuggestion(),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        Text(
          l.insReportFootnote,
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}

/// Choose sections and recipient, preview, consent, share or export.
class ReportShareCard extends ConsumerWidget {
  const ReportShareCard({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final draft = ref.watch(reportProvider);
    final n = ref.read(reportProvider.notifier);
    final people = ref.watch(reportRecipientsProvider);
    final who = draft.recipient;
    final shared = draft.status == ReportStatus.shared;

    Widget label(String s) => Padding(
      padding: const EdgeInsetsDirectional.only(top: 20, bottom: 8),
      child: Semantics(
        header: true,
        child: Text(s.toUpperCase(), style: t.eyebrow.copyWith(color: c.tx2)),
      ),
    );

    return MfCard(
      padding: _pad(wide),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l.insShareWithPro, style: t.section),
          ),
          const SizedBox(height: 4),
          Text(l.insShareIntro, style: t.bodySmall.copyWith(color: c.tx2)),
          if (shared) ...[
            const SizedBox(height: 16),
            MfBanner(
              icon: Symbols.check_circle,
              tone: MfTone.ok,
              title: who == null
                  ? l.insSharedWithGeneric
                  : l.insSharedWith(who.name),
              body: l.insSharedBody(draft.sections.length, draft.range.period),
              action: MfButton.ghost(
                label: l.insWithdraw,
                size: MfButtonSize.dense,
                onPressed: () async {
                  final err = await n.withdraw();
                  if (!context.mounted) return;
                  showMfToast(context, err ?? l.insWithdrawn);
                },
              ),
            ),
          ],
          IgnorePointer(
            ignoring: shared,
            child: AnimatedOpacity(
              opacity: shared ? .5 : 1,
              duration: context.motion(MfMotion.component),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  label(l.insWhatToInclude),
                  for (final s in ReportSection.values) ...[
                    MfOption(
                      label: s.label,
                      description: s.description,
                      selected: draft.sections.contains(s),
                      mark: MfOptionMark.check,
                      onTap: () => n.toggle(s),
                    ),
                    const SizedBox(height: 8),
                  ],
                  label(l.insSendTo),
                  for (final p in people) ...[
                    MfOption(
                      leading: MfAvatar(p.initials, coral: true),
                      label: p.name,
                      description: l.insCareTeamMember(p.kind.label),
                      selected: who?.id == p.id,
                      mark: MfOptionMark.radio,
                      onTap: () => n.setRecipient(p),
                    ),
                    const SizedBox(height: 8),
                  ],
                  MfOption(
                    icon: Symbols.download,
                    label: l.insNobodyDownload,
                    description: l.insKeepCopy,
                    selected: who == null,
                    mark: MfOptionMark.radio,
                    onTap: () => n.setRecipient(null),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: MfButton.ghost(
                      label: l.insPreviewWhatTheySee,
                      icon: Symbols.visibility,
                      onPressed: draft.sections.isEmpty
                          ? null
                          : () => showMfSheet<void>(
                              context,
                              title: l.insPreview,
                              scrollable: true,
                              builder: (_) => const ProfessionalPreview(),
                            ),
                    ),
                  ),
                  if (who != null) ...[
                    const SizedBox(height: 8),
                    _ConsentRow(
                      value: draft.consent,
                      name: who.name,
                      enabled: draft.sections.isNotEmpty,
                      onChanged: n.setConsent,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (draft.sections.isEmpty)
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 12),
              child: Text(
                l.insChooseOneSection,
                style: t.caption.copyWith(color: c.tx2),
              ),
            ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (who != null && !shared)
                MfButton(
                  label: l.insShareSummary,
                  icon: Symbols.ios_share,
                  loading: draft.status == ReportStatus.sharing,
                  onPressed: draft.canShare
                      ? () async {
                          final err = await n.share();
                          if (context.mounted) {
                            showMfToast(
                              context,
                              err ?? l.insSharedWith(who.name),
                              icon: err == null
                                  ? Symbols.check_circle
                                  : Symbols.error,
                            );
                          }
                        }
                      : null,
                ),
              MfButton.secondary(
                label: l.insExportPdf,
                icon: Symbols.download,
                onPressed: draft.sections.isEmpty
                    ? null
                    : () => exportReport(context, ref),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ConsentRow extends StatelessWidget {
  const _ConsentRow({
    required this.value,
    required this.name,
    required this.enabled,
    required this.onChanged,
  });

  final bool value;
  final String name;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfPressable(
      onTap: enabled ? () => onChanged(!value) : null,
      selected: value,
      pressScale: 1,
      semanticLabel: l.insConsentSemantics(
        l.insConsentAgree(name),
        value ? l.insChecked : l.insNotChecked,
      ),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        constraints: const BoxConstraints(minHeight: 48),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: c.sf2,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: MfCheckbox(value: value)),
            const SizedBox(width: 12),
            Expanded(
              child: ExcludeSemantics(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: '${l.insConsentAgree(name)} ',
                        style: context.type.bodySmall.w6,
                      ),
                      TextSpan(
                        text: l.insConsentDetail,
                        style: context.type.bodySmall.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// What the professional receives: only the chosen sections.
class ProfessionalPreview extends ConsumerWidget {
  const ProfessionalPreview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final draft = ref.watch(reportProvider);
    final r = ref.watch(reportDataProvider(draft.range)).value;
    final name = ref.watch(sessionProvider).firstName;

    String line(ReportSection x) => switch (x) {
      ReportSection.notes => l.insPreviewNotes,
      ReportSection.screenings => l.insPreviewScreenings,
      _ => r?.previews[x.key] ?? '…',
    };

    final left = ReportSection.values
        .where((x) => !draft.sections.contains(x))
        .map((x) => x.label.toLowerCase())
        .join(', ');

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: c.sf,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: c.bd),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l.insPreviewHeader(name, reportTitle(draft.range)),
                style: t.cardTitle,
              ),
              Text(
                r?.periodLabel ?? draft.range.period,
                style: t.caption.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 12),
              const MfDivider(),
              for (final x in ReportSection.values)
                if (draft.sections.contains(x))
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 12),
                    child: MergeSemantics(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(x.label, style: t.label.w6),
                          const SizedBox(height: 2),
                          Text(
                            line(x),
                            style: t.bodySmall.copyWith(color: c.tx2),
                          ),
                        ],
                      ),
                    ),
                  ),
              const SizedBox(height: 16),
              Text(
                l.insPreviewFootnote(name),
                style: t.caption.copyWith(color: c.tx3),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          left.isEmpty ? l.insNotIncludedNothing : l.insNotIncluded(left),
          style: t.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}
