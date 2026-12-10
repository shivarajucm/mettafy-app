import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/companion_repository.dart';
import 'companion_sheets.dart';
import 'companion_widgets.dart';

/// Page frame for the guided companion views. Phone: top bar, scrolling body,
/// sticky footer. Wide: the same content centred at reading width.
class CompanionFlowPage extends StatelessWidget {
  const CompanionFlowPage({
    super.key,
    required this.topBar,
    required this.body,
    this.footer,
    this.gap = 16,
    this.maxWidth = 640,
  });

  final Widget topBar;
  final List<Widget> body;
  final Widget? footer;
  final double gap;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    if (!context.isWide) {
      return MfPhonePage(
        topBar: topBar,
        gap: gap,
        footer: footer,
        children: body,
      );
    }
    final pad = MfBreakpoints.margin(context.mfSize);
    return Material(
      color: context.mf.bg,
      child: SingleChildScrollView(
        padding: EdgeInsets.all(pad),
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                topBar,
                const SizedBox(height: 8),
                for (var i = 0; i < body.length; i++) ...[
                  if (i > 0) SizedBox(height: gap),
                  body[i],
                ],
                if (footer != null) ...[const SizedBox(height: 24), footer!],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void _go(WidgetRef ref, CompanionView v) =>
    ref.read(companionViewProvider.notifier).go(v);

// ── Introduction ───────────────────────────────────────────────────────────

class CompanionIntroView extends ConsumerWidget {
  const CompanionIntroView({super.key});

  /// "Start talking" records the `ai_processing` consent, then opens the
  /// chat. If saving fails, the chat shows why and offers to try again.
  Future<void> _start(WidgetRef ref) async {
    ref.read(companionIntroSeenProvider.notifier).set(true);
    _go(ref, CompanionView.chat);
    await ref.read(companionChatProvider.notifier).allowAiProcessing();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    return CompanionFlowPage(
      gap: 20,
      topBar: MfTopBar(
        backIcon: Symbols.close,
        backLabel: l.compClose,
        onBack: () => context.go(Routes.home),
      ),
      body: [
        MfRise(
          child: Column(
            children: [
              const SizedBox(height: 8),
              MfOrb(size: 132, label: l.compOrbIntroLabel),
              const SizedBox(height: 20),
              Semantics(
                header: true,
                child: Text(
                  l.compIntroTitle,
                  textAlign: TextAlign.center,
                  style: context.type.h1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l.compIntroBody,
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        MfRise(
          index: 1,
          child: DisclosureCard(
            icon: Symbols.smart_toy,
            tone: MfTone.info,
            lead: l.compDiscAiLead,
            body: l.compDiscAiBody,
          ),
        ),
        MfRise(
          index: 2,
          child: DisclosureCard(
            icon: Symbols.lock,
            lead: l.compDiscPrivateLead,
            body: l.compDiscPrivateBody,
          ),
        ),
        MfRise(
          index: 3,
          child: DisclosureCard(
            icon: Symbols.support,
            tone: MfTone.coral,
            lead: l.compDiscUrgentLead,
            body: l.compDiscUrgentBody,
          ),
        ),
      ],
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          MfButton(
            label: l.compStartTalking,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => _start(ref),
          ),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.compUseVoice,
            icon: Symbols.mic,
            expand: true,
            onPressed: () {
              _start(ref);
              context.go(Routes.companionVoice);
            },
          ),
          const SizedBox(height: 8),
          Text(
            l.compIntroConsent,
            textAlign: TextAlign.center,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

// ── Suggested topics ───────────────────────────────────────────────────────

class CompanionTopicsView extends ConsumerWidget {
  const CompanionTopicsView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    Widget guide(IconData icon, String title, String meta, CompanionView v) =>
        MfCard(
          onTap: () => _go(ref, v),
          semanticLabel: '$title, $meta',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(icon, size: MfTileSize.small),
              const SizedBox(height: 8),
              Text(title, style: context.type.cardTitle),
              Text(meta, style: context.type.caption.copyWith(color: c.tx2)),
            ],
          ),
        );

    return CompanionFlowPage(
      topBar: MfTopBar(
        title: l.compStartConversation,
        onBack: () => _go(ref, CompanionView.chat),
      ),
      body: [
        Semantics(
          header: true,
          child: Text(l.compWhatsOnMind, style: context.type.h2),
        ),
        Column(
          children: [
            for (final t in companionTopics) ...[
              MfOption(
                label: t.label,
                icon: t.icon,
                mark: MfOptionMark.chevron,
                onTap: () {
                  final n = ref.read(companionChatProvider.notifier)
                    ..reduceMotion = context.reduceMotion;
                  n.startNew(opener: t.opener);
                  _go(ref, CompanionView.chat);
                },
              ),
              const SizedBox(height: 8),
            ],
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            l.compFollowGuide.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: guide(
                Symbols.edit_note,
                l.compGuidedReflection,
                l.compReflectMeta,
                CompanionView.reflect,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: guide(
                Symbols.mood,
                l.compMoodCheckIn,
                l.compOneMin,
                CompanionView.mood,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Mood check-in ──────────────────────────────────────────────────────────

class CompanionMoodView extends ConsumerWidget {
  const CompanionMoodView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(companionMoodProvider);
    final n = ref.read(companionMoodProvider.notifier);
    final l = context.l10n;
    return CompanionFlowPage(
      gap: 24,
      topBar: MfTopBar(
        title: l.compMoodCheckIn,
        onBack: () => _go(ref, CompanionView.topics),
      ),
      body: [
        Semantics(
          header: true,
          child: Text(l.compMoodQuestion, style: context.type.h2),
        ),
        MfMoodPicker(value: s.mood, onChanged: n.setMood),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(l.compMoodWordsQuestion, style: context.type.section),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final w in moodWords)
                  MfChip(
                    label: w,
                    selected: s.words.contains(w),
                    onTap: () => n.toggle(w),
                  ),
              ],
            ),
          ],
        ),
        MfTextField(
          label: l.compMoodNoteLabel,
          hint: l.compMoodNoteHint,
          helper: l.compMoodNoteHelper,
          initialValue: s.note,
          onChanged: n.setNote,
        ),
      ],
      footer: MfButton(
        label: l.compSaveCheckIn,
        size: MfButtonSize.large,
        expand: true,
        onPressed: s.mood == null
            ? null
            : () {
                final chat = ref.read(companionChatProvider.notifier)
                  ..reduceMotion = context.reduceMotion;
                chat.send(
                  s.words.isEmpty
                      ? l.compMoodMessage(s.mood!.label)
                      : l.compMoodMessageWords(
                          s.mood!.label,
                          s.words.join(', ').toLowerCase(),
                        ),
                );
                _go(ref, CompanionView.chat);
                showMfToast(context, l.compCheckInSaved);
              },
      ),
    );
  }
}

// ── Guided reflection ──────────────────────────────────────────────────────

class CompanionReflectView extends ConsumerStatefulWidget {
  const CompanionReflectView({super.key});

  @override
  ConsumerState<CompanionReflectView> createState() =>
      _CompanionReflectViewState();
}

class _CompanionReflectViewState extends ConsumerState<CompanionReflectView> {
  late final TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    final s = ref.read(reflectionProvider);
    _ctrl = TextEditingController(text: s.answers[s.index] ?? '');
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _next() {
    final n = ref.read(reflectionProvider.notifier)..answer(_ctrl.text);
    if (!n.next()) {
      _go(ref, CompanionView.summary);
      return;
    }
    final s = ref.read(reflectionProvider);
    _ctrl.text = s.answers[s.index] ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final s = ref.watch(reflectionProvider);
    final l = context.l10n;
    final prompts = reflectionPrompts;
    final total = prompts.length;
    final last = s.index == total - 1;

    return CompanionFlowPage(
      gap: 20,
      topBar: MfTopBar(
        onBack: () => _go(ref, CompanionView.chat),
        titleWidget: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                l.compReflectProgress(s.index + 1, total),
                style: context.type.caption.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 6),
              MfProgressBar(
                value: (s.index + 1) / total,
                label: l.compReflectProgressLabel(s.index + 1, total),
              ),
            ],
          ),
        ),
        actions: [
          MfButton.ghost(
            label: l.compFinish,
            onPressed: () {
              ref.read(reflectionProvider.notifier).answer(_ctrl.text);
              _go(ref, CompanionView.summary);
            },
          ),
        ],
      ),
      body: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfOrb(size: 40, label: l.compCompanion),
            const SizedBox(width: 12),
            Expanded(
              child: Semantics(
                header: true,
                liveRegion: true,
                child: Text(prompts[s.index], style: context.type.h2),
              ),
            ),
          ],
        ),
        Text(
          l.compReflectNote,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        MfTextField(
          controller: _ctrl,
          hint: l.compReflectHint,
          maxLines: 8,
          minLines: 6,
        ),
        Row(
          children: [
            Expanded(
              child: MfButton.secondary(
                label: l.compSayItInstead,
                icon: Symbols.mic,
                onPressed: () => context.go(Routes.companionVoice),
              ),
            ),
            const SizedBox(width: 8),
            MfButton.ghost(
              label: l.compSkipThis,
              onPressed: () {
                _ctrl.clear();
                _next();
              },
            ),
          ],
        ),
      ],
      footer: MfButton(
        label: last ? l.compFinishReflection : l.compNextPrompt,
        size: MfButtonSize.large,
        expand: true,
        onPressed: _next,
      ),
    );
  }
}

// ── Summary, activity, referral ────────────────────────────────────────────

class CompanionSummaryView extends ConsumerStatefulWidget {
  const CompanionSummaryView({super.key});

  @override
  ConsumerState<CompanionSummaryView> createState() =>
      _CompanionSummaryViewState();
}

class _CompanionSummaryViewState extends ConsumerState<CompanionSummaryView> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      final chat = ref.read(companionChatProvider);
      if (chat.summary == null && !chat.summarising) {
        ref.read(companionChatProvider.notifier).endAndSummarise();
      }
    });
  }

  void _back() {
    ref.read(companionChatProvider.notifier).closeSummary();
    _go(ref, CompanionView.chat);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final chat = ref.watch(companionChatProvider);
    final n = ref.read(companionChatProvider.notifier);
    final s = chat.summary;
    final ready = s != null && !s.isEmpty && !chat.summarising;
    final kept = s?.kept ?? !chat.privateMode;

    final body = <Widget>[
      if (!kept)
        MfBanner(
          icon: Symbols.visibility_off,
          tone: MfTone.neutral,
          title: l.compPrivateConversation,
          body: l.compSummaryPrivateBody,
        ),
      if (chat.summarising || (s == null && chat.summaryError == null)) ...[
        const MfSkeletonCard(lines: 3),
        Text(l.compSummaryWriting, style: t.bodySmall.copyWith(color: c.tx2)),
      ] else if (chat.summaryError != null)
        MfErrorBanner(
          title: l.compSummaryErrorTitle,
          body: chat.summaryError!,
          onRetry: n.endAndSummarise,
        )
      else if (s!.isEmpty)
        MfEmptyState(
          icon: Symbols.summarize,
          title: l.compNothingToSummarise,
          body: l.compNothingToSummariseBody,
          action: l.compBackToConversation,
          onAction: _back,
        )
      else ...[
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.compThisConversation.toUpperCase(),
                style: t.eyebrow.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 8),
              for (final b in s.bullets)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          top: 9,
                          end: 10,
                        ),
                        child: Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: c.cyt,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                      Expanded(child: Text(b, style: t.body)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        if (s.activity != null)
          ActivitySuggestionCard(
            activity: s.activity!,
            eyebrow: l.compRecommendedNext,
            subtitle: s.reason == null
                ? l.compActivityLine(s.activity!.title, s.activity!.minutes)
                : l.compActivityLineReason(
                    s.activity!.title,
                    s.activity!.minutes,
                    s.reason!,
                  ),
            maxWidthFactor: 1,
          ),
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MfIconTile(Symbols.diversity_3, tone: MfTone.coral),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(l.compTalkPersonTitle, style: t.section),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          l.compTalkPersonBody,
                          style: t.bodySmall.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              MfButton.secondary(
                label: l.compSeeProfessionals,
                expand: true,
                onPressed: () => context.go(Routes.care),
              ),
            ],
          ),
        ),
      ],
      const NeedHelpCard(),
      Text(
        ready
            ? (s.aiGenerated
                  ? l.compSummaryLabelAi(s.label)
                  : l.compSummaryLabelTemplate(s.label))
            : l.compSummariesDisclaimer,
        style: t.caption.copyWith(color: c.tx2),
      ),
    ];

    return CompanionFlowPage(
      topBar: MfTopBar(
        title: l.compSessionSummary,
        onBack: _back,
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: MfBadge(
              ready && !s.aiGenerated
                  ? l.compAutomaticSummary
                  : l.compAiSummary,
              tone: MfTone.cyan,
            ),
          ),
        ],
      ),
      body: body,
      footer: !ready
          ? null
          : Row(
              children: [
                Expanded(
                  child: MfButton.secondary(
                    label: kept ? l.compSaveToInsights : l.compDone,
                    onPressed: () async {
                      try {
                        await n.saveSummary();
                      } on ApiException catch (e) {
                        if (context.mounted) showMfToast(context, e.message);
                        return;
                      }
                      if (kept && context.mounted) {
                        showMfToast(context, l.compSavedToInsights);
                      }
                      _go(ref, CompanionView.chat);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                DangerGhostButton(
                  label: l.compDelete,
                  onPressed: () async {
                    final ok = await confirmDeleteConversation(context);
                    if (ok != true) return;
                    try {
                      await n.clear();
                    } on ApiException catch (e) {
                      if (context.mounted) showMfToast(context, e.message);
                      return;
                    }
                    _go(ref, CompanionView.chat);
                    if (context.mounted) {
                      showMfToast(context, l.compConversationDeleted);
                    }
                  },
                ),
              ],
            ),
    );
  }
}

/// Ghost button with error-text label ("Delete").
class DangerGhostButton extends StatelessWidget {
  const DangerGhostButton({
    super.key,
    required this.label,
    required this.onPressed,
  });
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onPressed,
      semanticLabel: label,
      child: Container(
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MfIcon(Symbols.delete, size: 20, color: c.errt),
            const SizedBox(width: 8),
            Text(label, style: context.type.button.copyWith(color: c.errt)),
          ],
        ),
      ),
    );
  }
}

/// Handles quick replies that open a guide rather than send text.
bool handleCompanionPrompt(WidgetRef ref, String prompt) {
  final v = ref.read(companionViewProvider.notifier);
  if (prompt == l10n.compPromptGuideMe) {
    v.go(CompanionView.reflect);
    return true;
  }
  if (prompt == l10n.compPromptSomethingElse) {
    v.go(CompanionView.topics);
    return true;
  }
  return false;
}
