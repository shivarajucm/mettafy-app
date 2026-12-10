import '../../engage/data/engage_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/i18n/i18n.dart';
import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../shared/models/models.dart';
import '../../../shared/widgets/widgets.dart';
import '../../../core/api/api_client.dart';
import '../../home/data/home_repository.dart' show todayMoodProvider;
import '../data/routine_repository.dart';
import '../data/wellness_api.dart';
import '../data/wellness_catalog.dart';
import '../data/wellness_state.dart';
import 'shared/wellness_cards.dart';

/// Route `/session/:id/done` · MOB / Wellness / Completion and Feedback.
///
/// Finishing marks the routine item done. Stopping early is never a
/// failure: the person can still count it. Feedback offers "helpful",
/// "not helpful", "uncomfortable" and "made me feel worse"; the last two
/// stop the activity being suggested and open a route to support.
class SessionDoneScreen extends ConsumerStatefulWidget {
  const SessionDoneScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<SessionDoneScreen> createState() => _SessionDoneScreenState();
}

class _SessionDoneScreenState extends ConsumerState<SessionDoneScreen> {
  late final SessionOutcome? _outcome = () {
    final o = ref.read(lastSessionProvider);
    return o?.activityId == widget.id ? o : null;
  }();

  bool get _completed => _outcome?.completed ?? true;
  bool _counted = false;

  @override
  void initState() {
    super.initState();
    if (_completed) {
      // After the first frame: providers cannot change during build.
      Future.microtask(_count);
    }
  }

  void _count() {
    if (!mounted) return;
    ref.read(todayRoutineProvider.notifier).complete(widget.id);
    if (!_completed) {
      // Stopped early but chose to count it: the minutes count too.
      ref
          .read(sessionTrackerProvider.notifier)
          .countIt(widget.id, _outcome?.elapsed.inSeconds ?? 0);
    }
    // Welcome steps and milestones read practice totals: fetch afresh.
    ref.invalidate(engageHomeProvider);
    setState(() => _counted = true);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final a = ref.watch(activityProvider(widget.id));
    final items = ref.watch(todayRoutineProvider);
    final inRoutine = items.any((r) => r.activity.id == a.id);
    final done = items.where((r) => r.done).length;
    final quiet =
        a.category == ActivityCategory.sleep ||
        a.id == 'body-scan-sleep' ||
        ref.watch(windDownActiveProvider);

    final minutes = _completed
        ? a.minutes
        : ((_outcome?.elapsed.inSeconds ?? 0) / 60).ceil();

    final String title;
    final String body;
    if (_completed || _counted) {
      title = quiet ? l.wellRestWell : l.wellNicelyDone;
      final progress = !inRoutine
          ? l.wellAnyPracticeCounts
          : done >= items.length
          ? l.wellEverythingToday
          : l.wellProgressToday(
              l.wellNumberWord('$done'),
              l.wellNumberWord('${items.length}'),
            );
      body = quiet
          ? l.wellDoneBodyQuiet(a.title, minutes, progress)
          : l.wellDoneBody(a.title, minutes, progress);
    } else {
      title = l.wellStoppingFine;
      body = minutes > 0
          ? l.wellPractisedFor(minutes)
          : l.wellListeningIsPractice;
    }

    Widget rise(int i, Widget w) => quiet ? w : MfRise(index: i, child: w);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        rise(
          0,
          MfIconTile(
            _completed || _counted ? Symbols.task_alt : Symbols.spa,
            size: MfTileSize.large,
            tone: MfTone.primary,
          ),
        ),
        const SizedBox(height: 24),
        rise(
          1,
          Column(
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: context.type.h1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                body,
                textAlign: TextAlign.center,
                style: context.type.body.copyWith(color: c.tx2),
              ),
            ],
          ),
        ),
        if (!_completed && !_counted && inRoutine) ...[
          const SizedBox(height: 16),
          MfButton.soft(
            label: l.wellCountItToday,
            icon: Symbols.check,
            onPressed: _count,
          ),
        ],
        if (_completed || _counted) ...[
          const SizedBox(height: 24),
          rise(2, _FeelNowCard(activityId: a.id)),
        ],
        const SizedBox(height: 16),
        rise(3, _FeedbackCard(activity: a)),
      ],
    );

    final footer = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfButton(
          label: l.wellBackToToday,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () => context.go(Routes.routine),
        ),
        const SizedBox(height: 4),
        MfButton.ghost(
          label: l.wellTalkWithCompanion,
          expand: true,
          onPressed: () => context.go(Routes.companion),
        ),
      ],
    );

    return Scaffold(
      backgroundColor: c.bg,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      const Spacer(),
                      MfIconButton(
                        icon: Symbols.close,
                        label: l.wellClose,
                        onPressed: () => context.go(Routes.routine),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, box) => SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: box.maxHeight - 32,
                        ),
                        child: Center(child: content),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                  child: footer,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// "How do you feel now?" next to the mood given before (today's
/// check-in). The pair is stored on the session so Mettafy can learn which
/// practices help this person; it never changes today's check-in.
class _FeelNowCard extends ConsumerStatefulWidget {
  const _FeelNowCard({required this.activityId});
  final String activityId;

  @override
  ConsumerState<_FeelNowCard> createState() => _FeelNowCardState();
}

class _FeelNowCardState extends ConsumerState<_FeelNowCard> {
  late final Mood? _before = ref.read(todayMoodProvider);
  Mood? _after;

  Future<void> _pick(Mood m) async {
    setState(() => _after = m);
    final sid = await ref
        .read(sessionTrackerProvider.notifier)
        .idFor(widget.activityId);
    if (sid == null) return;
    try {
      await ref
          .read(wellnessApiProvider)
          .sessionMood(sid, before: _before?.score, after: m.score);
    } on ApiException {
      // Learning what helps is a nicety; the answer still shows.
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final t = context.type;
    final b = _before, a = _after;
    final low = a != null && a.score <= 2;
    final String? title;
    final String? body;
    if (a == null) {
      title = null;
      body = null;
    } else if (low) {
      title = null;
      body = l.wellFeelLow;
    } else if (b == null) {
      title = l.wellNewStar;
      body = l.wellFeelThanks;
    } else if (a.score > b.score) {
      title = l.wellFeelUp(b.label, a.label);
      body = l.wellFeelUpBody;
    } else {
      title = l.wellNewStar;
      body = l.wellFeelSame;
    }
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(header: true, child: Text(l.wellFeelNow, style: t.section)),
          if (b != null) ...[
            const SizedBox(height: 4),
            Text(
              l.wellFeelBefore(b.label),
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
          const SizedBox(height: 12),
          MfMoodPicker(value: a, onChanged: _pick, size: 48),
          Semantics(
            liveRegion: true,
            child: AnimatedSize(
              duration: context.motion(MfMotion.component),
              alignment: Alignment.topCenter,
              child: body == null
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (title != null)
                            Text(
                              title,
                              style: t.cardTitle.copyWith(color: c.deep),
                            ),
                          Text(body, style: t.bodySmall.copyWith(color: c.tx2)),
                          if (low) ...[
                            const SizedBox(height: 8),
                            MfButton.soft(
                              label: l.wellTalkItThrough,
                              size: MfButtonSize.dense,
                              onPressed: () => context.go(Routes.companion),
                            ),
                          ],
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

/// "How did that feel?" and the response to each answer.
class _FeedbackCard extends ConsumerWidget {
  const _FeedbackCard({required this.activity});
  final Activity activity;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final chosen = ref.watch(sessionFeedbackProvider)[activity.id];
    final alts = ref.watch(alternativesProvider(activity.id));
    final l = context.l10n;

    final Widget response = switch (chosen) {
      null => Text(
        l.wellFeedbackPrompt,
        key: const ValueKey('none'),
        style: context.type.caption.copyWith(color: c.tx2),
      ),
      SessionFeedback.helpful => Text(
        l.wellFeedbackHelpfulReply,
        key: const ValueKey('helpful'),
        style: context.type.bodySmall.copyWith(color: c.tx2),
      ),
      SessionFeedback.notHelpful => Text(
        l.wellFeedbackNotHelpfulReply,
        key: const ValueKey('not'),
        style: context.type.bodySmall.copyWith(color: c.tx2),
      ),
      SessionFeedback.uncomfortable => Column(
        key: const ValueKey('unc'),
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.wellFeedbackUncomfortableReply, style: context.type.bodySmall),
          if (alts.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              l.wellGentlerOption,
              style: context.type.label.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 8),
            ActivityRowCard(
              alts.first,
              onTap: () => context.go(Routes.activity(alts.first.id)),
            ),
          ],
        ],
      ),
      SessionFeedback.worse => _WorseResponse(key: const ValueKey('worse')),
    };

    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l.wellHowDidThatFeel, style: context.type.section),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final f in SessionFeedback.values)
                MfChip(
                  label: f.label,
                  selected: chosen == f,
                  onTap: () async {
                    final ok = await ref
                        .read(sessionFeedbackProvider.notifier)
                        .set(activity.id, f);
                    if (!ok && context.mounted) {
                      showMfToast(
                        context,
                        l.wellFeedbackNotSaved,
                        icon: Symbols.error,
                      );
                    }
                  },
                ),
            ],
          ),
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: AnimatedSwitcher(
              duration: context.motion(MfMotion.component),
              child: response,
            ),
          ),
        ],
      ),
    );
  }
}

/// "Made me feel worse": calm, no alarm colours, clear routes to people.
class _WorseResponse extends StatelessWidget {
  const _WorseResponse({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.wellWorseReply, style: context.type.bodySmall),
        const SizedBox(height: 12),
        MfListRow(
          title: l.wellTalkItThrough,
          subtitle: l.wellTalkItThroughSub,
          icon: Symbols.forum,
          iconTone: MfTone.primary,
          onTap: () => context.go(Routes.companion),
        ),
        MfListRow(
          title: l.wellFindProfessional,
          subtitle: l.wellFindProfessionalSub,
          icon: Symbols.person_search,
          iconTone: MfTone.coral,
          onTap: () => context.go(Routes.care),
        ),
        MfListRow(
          title: l.wellNeedHelpNow,
          subtitle: l.wellNeedHelpNowSub,
          icon: Symbols.support,
          iconTone: MfTone.neutral,
          onTap: () => context.push(Routes.crisis),
        ),
        const SizedBox(height: 4),
        Text(
          l.wellMettafyDisclaimer,
          style: context.type.caption.copyWith(color: c.tx3),
        ),
      ],
    );
  }
}
