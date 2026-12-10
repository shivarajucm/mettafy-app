import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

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
import '../../../engage/data/engage_api.dart';
import '../../../profile/data/preferences_repository.dart';
import '../../../profile/data/privacy_repository.dart';
import '../../data/home_repository.dart';
import 'check_in_parts.dart' show showCheckInSupport;
import 'daily_moment.dart';

/// Space above a card that is showing (hidden cards leave no gap).
Widget _gapped(double gap, Widget child) => gap == 0
    ? child
    : Padding(
        padding: EdgeInsets.only(top: gap),
        child: child,
      );

/// Reasons to come back that ask nothing in return: a sky that only grows,
/// a pattern taking shape, a thought for today, a note waiting in the
/// morning, and reminders only at times the person picks.

/// Whether [PatternCard] shows (web rows size their columns from this).
bool patternShows(WidgetRef ref) =>
    ref.watch(engageHomeProvider).value?.pattern != null &&
    ref.watch(moodTierProvider) != MoodTier.low;

bool _isEvening() {
  final h = DateTime.now().hour;
  return h >= 17 || h < 4;
}

/// Whether [TomorrowNoteCard] shows: evenings to write, mornings to read.
bool noteShows(WidgetRef ref) {
  final note = ref.watch(engageHomeProvider).value?.note;
  return note != null && (_isEvening() || note.hasRead);
}

// ── Your sky ──────────────────────────────────────────────────────────────

/// Every practice and check-in is a star; the newest one glows. Stars never
/// fade, and each constellation threshold passed joins a few with faint
/// lines.
class YourSkyCard extends ConsumerStatefulWidget {
  const YourSkyCard({super.key, this.gap = 0, this.height = 132});
  final double height;

  /// Space above the card, only when it shows.
  final double gap;

  @override
  ConsumerState<YourSkyCard> createState() => _YourSkyCardState();
}

class _YourSkyCardState extends ConsumerState<YourSkyCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sky = ref.watch(engageHomeProvider).value?.sky;
    if (sky == null) return const SizedBox.shrink();
    final l = context.l10n;
    final t = context.type;
    final calm =
        context.reduceMotion || ref.watch(moodTierProvider) == MoodTier.low;
    if (calm) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
    final seed = (ref.watch(sessionProvider).userId ?? 'mettafy').hashCode;

    return _gapped(
      widget.gap,
      Container(
        padding: const EdgeInsetsDirectional.fromSTEB(20, 18, 20, 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(MfRadius.card),
          gradient: const LinearGradient(
            begin: Alignment(-.36, -1),
            end: Alignment(.36, 1),
            colors: [Color(0xFF1E1B4B), Color(0xFF312C85), Color(0xFF3730A3)],
            stops: [0, .6, 1],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      l.homeSkyTitle,
                      style: t.section.copyWith(color: Colors.white),
                    ),
                  ),
                ),
                Text(
                  l.homeSkyStay,
                  style: t.caption.copyWith(
                    color: Colors.white.withValues(alpha: .78),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Semantics(
              image: true,
              label: l.homeSkyLabel(sky.moments),
              child: SizedBox(
                height: widget.height,
                width: double.infinity,
                child: AnimatedBuilder(
                  animation: _pulse,
                  builder: (context, _) => CustomPaint(
                    painter: _StarsPainter(
                      count: sky.moments,
                      seed: seed,
                      glow: calm ? .5 : _pulse.value,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              l.homeSkyMoments(sky.moments),
              style: t.cardTitle.copyWith(color: Colors.white),
            ),
            Text(
              l.homeSkyNext(sky.next),
              style: t.caption.copyWith(
                color: Colors.white.withValues(alpha: .8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Thresholds where a constellation forms (matches the server's `next`).
const _constellations = [10, 25, 50, 100, 150, 200, 300, 400, 500];

class _StarsPainter extends CustomPainter {
  _StarsPainter({required this.count, required this.seed, required this.glow});

  final int count;
  final int seed;
  final double glow;

  /// Star i always lands in the same place, so the sky only ever grows.
  static List<(Offset, double, double)> _stars(int n, int seed) {
    final r = math.Random(seed);
    return [
      for (var i = 0; i < n; i++)
        (
          Offset(.02 + r.nextDouble() * .96, .04 + r.nextDouble() * .92),
          1.2 + r.nextDouble() * 1.6,
          .45 + r.nextDouble() * .55,
        ),
    ];
  }

  @override
  void paint(Canvas canvas, Size s) {
    final shown = math.min(count, 160);
    if (shown == 0) return;
    final stars = _stars(shown, seed);
    Offset at(int i) =>
        Offset(stars[i].$1.dx * s.width, stars[i].$1.dy * s.height);

    final line = Paint()
      ..color = Colors.white.withValues(alpha: .16)
      ..strokeWidth = 1;
    var k = 0;
    for (final c in _constellations) {
      if (count < c) break;
      final from = k * 5;
      if (from + 4 >= shown) break;
      for (var i = from; i < from + 4; i++) {
        canvas.drawLine(at(i), at(i + 1), line);
      }
      k++;
    }

    final dot = Paint();
    for (var i = 0; i < shown - 1; i++) {
      dot.color = Colors.white.withValues(alpha: stars[i].$3);
      canvas.drawCircle(at(i), stars[i].$2, dot);
    }
    // The newest star: warm, with a slow glow.
    final p = at(shown - 1);
    canvas.drawCircle(
      p,
      6 + 6 * glow,
      Paint()
        ..color = const Color(0xFFFFE7A8).withValues(alpha: .25 + .3 * glow)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
    );
    canvas.drawCircle(p, 3.4, Paint()..color = const Color(0xFFFFE7A8));
  }

  @override
  bool shouldRepaint(_StarsPainter o) =>
      o.count != count || o.glow != glow || o.seed != seed;
}

// ── Companion follow-up ───────────────────────────────────────────────────

enum _FollowReply { better, still }

/// The answer given to the follow-up this session (by topic).
class _FollowReplies extends Notifier<Map<String, _FollowReply>> {
  @override
  Map<String, _FollowReply> build() {
    ref.watch(sessionProvider.select((s) => s.userId));
    return const {};
  }

  void set(String topic, _FollowReply r) => state = {...state, topic: r};
}

final _followRepliesProvider =
    NotifierProvider<_FollowReplies, Map<String, _FollowReply>>(
      _FollowReplies.new,
    );

/// Three quick answers to the companion's follow-up, and what it says back.
class FollowUpReplies extends ConsumerWidget {
  const FollowUpReplies({super.key, required this.followUp});
  final CompanionFollowUp followUp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final reply = ref.watch(_followRepliesProvider)[followUp.topic];
    void set(_FollowReply r) =>
        ref.read(_followRepliesProvider.notifier).set(followUp.topic, r);
    return Semantics(
      liveRegion: true,
      child: AnimatedSwitcher(
        duration: context.motion(MfMotion.component),
        child: reply == null
            ? Wrap(
                key: const ValueKey('ask'),
                spacing: 8,
                runSpacing: 8,
                children: [
                  MfChip(
                    label: l.homeFollowBetter,
                    onTap: () => set(_FollowReply.better),
                  ),
                  MfChip(
                    label: l.homeFollowStill,
                    onTap: () => set(_FollowReply.still),
                  ),
                  MfChip(
                    label: l.homeFollowTalk,
                    onTap: () => context.go(Routes.companion),
                  ),
                ],
              )
            : Text(
                reply == _FollowReply.better
                    ? l.homeFollowBetterReply
                    : l.homeFollowStillReply,
                key: ValueKey(reply),
                style: context.type.body.copyWith(color: context.mf.deep),
              ),
      ),
    );
  }
}

/// Phone: the companion picking up the last conversation, when there is one.
class CompanionFollowUpCard extends ConsumerWidget {
  const CompanionFollowUpCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final f = ref.watch(engageHomeProvider).value?.companion;
    if (f == null) return const SizedBox.shrink();
    final c = context.mf;
    final l = context.l10n;
    return _gapped(
      gap,
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const MfOrb(size: 36),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.homeFollowEyebrow.toUpperCase(),
                        style: context.type.eyebrow.copyWith(color: c.pri),
                      ),
                      Text(
                        l.homeAiNotClinician,
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(f.text, style: context.type.cardTitle),
            const SizedBox(height: 12),
            FollowUpReplies(followUp: f),
            const SizedBox(height: 8),
            MfButton.ghost(
              label: l.homeContinueConversation,
              trailingIcon: Symbols.arrow_forward,
              onPressed: () => context.go(Routes.companion),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Pattern taking shape ──────────────────────────────────────────────────

class PatternCard extends ConsumerWidget {
  const PatternCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(engageHomeProvider).value?.pattern;
    if (p == null || !patternShows(ref)) return const SizedBox.shrink();
    final c = context.mf;
    final l = context.l10n;
    final t = context.type;
    if (p.ready) {
      return _gapped(
        gap,
        MfCard(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.homePatternReadyTitle, style: t.section),
              const SizedBox(height: 4),
              Text(
                l.homePatternReadyBody,
                style: t.bodySmall.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 12),
              MfButton.soft(
                label: l.homeSeeInsights,
                onPressed: () => context.go(Routes.insights),
              ),
            ],
          ),
        ),
      );
    }
    const heights = [.4, .65, .5, .85, .6, .75];
    return _gapped(
      gap,
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.homePatternEyebrow.toUpperCase(),
              style: t.eyebrow.copyWith(color: c.cyt),
            ),
            const SizedBox(height: 12),
            ExcludeSemantics(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 96,
                  color: c.sf2,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: ImageFiltered(
                          imageFilter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                for (var i = 0; i < heights.length; i++) ...[
                                  if (i > 0) const SizedBox(width: 10),
                                  Expanded(
                                    child: FractionallySizedBox(
                                      heightFactor: heights[i],
                                      alignment: Alignment.bottomCenter,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: i.isOdd ? c.vio : c.lav,
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                      Center(child: MfBadge(l.homePatternBadge)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              l.homePatternBody(p.remaining),
              style: t.bodySmall.copyWith(color: c.tx2),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Today's thought ───────────────────────────────────────────────────────

class ThoughtCard extends StatefulWidget {
  const ThoughtCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  State<ThoughtCard> createState() => _ThoughtCardState();
}

class _ThoughtCardState extends State<ThoughtCard> {
  int _extra = 0;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    final t = context.type;
    final thoughts = [
      (l.homeThought1Head, l.homeThought1Body),
      (l.homeThought2Head, l.homeThought2Body),
      (l.homeThought3Head, l.homeThought3Body),
      (l.homeThought4Head, l.homeThought4Body),
      (l.homeThought5Head, l.homeThought5Body),
      (l.homeThought6Head, l.homeThought6Body),
      (l.homeThought7Head, l.homeThought7Body),
    ];
    final now = DateTime.now();
    final day = now.difference(DateTime(now.year)).inDays;
    final (head, body) = thoughts[(day + _extra) % thoughts.length];
    return _gapped(
      widget.gap,
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.homeThoughtEyebrow.toUpperCase(),
              style: t.eyebrow.copyWith(color: c.cyt),
            ),
            const SizedBox(height: 8),
            Semantics(
              liveRegion: true,
              child: AnimatedSwitcher(
                duration: context.motion(MfMotion.screen),
                child: Column(
                  key: ValueKey(head),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(head, style: t.h3),
                    const SizedBox(height: 4),
                    Text(body, style: t.bodySmall.copyWith(color: c.tx2)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            MfButton.secondary(
              label: l.homeThoughtAnother,
              size: MfButtonSize.dense,
              onPressed: () => setState(() => _extra++),
            ),
          ],
        ),
      ),
    );
  }
}

// ── A note to tomorrow-you ────────────────────────────────────────────────

/// Evenings: write one kind line for the morning. Mornings: it's waiting.
/// The note goes through the same safety screen as check-in notes.
class TomorrowNoteCard extends ConsumerStatefulWidget {
  const TomorrowNoteCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  ConsumerState<TomorrowNoteCard> createState() => _TomorrowNoteCardState();
}

class _TomorrowNoteCardState extends ConsumerState<TomorrowNoteCard> {
  final _text = TextEditingController();
  bool _writing = false;
  bool _saving = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final text = _text.text.trim();
    if (text.isEmpty || _saving) return;
    setState(() => _saving = true);
    try {
      final saved = await ref.read(engageApiProvider).saveNote(text);
      if (!mounted) return;
      _text.clear();
      setState(() => _writing = false);
      ref.invalidate(engageHomeProvider);
      if (saved.needsSupport) {
        await showCheckInSupport(context, [
          for (final r in saved.resources)
            SupportContact(r.name, r.number, r.detail),
        ]);
      }
    } on ApiException {
      if (mounted) {
        showMfToast(
          context,
          context.l10n.homeNoteNotSaved,
          icon: Symbols.error,
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final note = ref.watch(engageHomeProvider).value?.note;
    if (note == null) return const SizedBox.shrink();
    final evening = _isEvening();
    final reading = !evening && note.hasRead;
    if (!evening && !reading) return const SizedBox.shrink();

    final l = context.l10n;
    final c = context.mf;
    final t = context.type;
    final ink = c.warnt;

    final Widget content;
    if (reading) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('“${note.text!.trim()}”', style: t.h3.copyWith(color: ink)),
          if (note.writtenAt case final at?) ...[
            const SizedBox(height: 6),
            Text(
              l.homeNoteWritten(localDate('jm').format(at)),
              style: t.caption.copyWith(color: c.tx2),
            ),
          ],
        ],
      );
    } else if (note.savedForTomorrow && !_writing) {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.homeNoteSaved, style: t.body.copyWith(color: ink)),
          const SizedBox(height: 8),
          MfButton.ghost(
            label: l.homeNoteChange,
            size: MfButtonSize.dense,
            onPressed: () => setState(() => _writing = true),
          ),
        ],
      );
    } else {
      content = Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.homeNotePrompt, style: t.section),
          const SizedBox(height: 10),
          MfTextField(
            controller: _text,
            hint: l.homeTomorrowNoteHint,
            textInputAction: TextInputAction.done,
            inputFormatters: [LengthLimitingTextInputFormatter(280)],
            onSubmitted: (_) => _save(),
          ),
          const SizedBox(height: 10),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton(
              label: l.homeNoteSave,
              size: MfButtonSize.dense,
              loading: _saving,
              onPressed: _save,
            ),
          ),
        ],
      );
    }

    return _gapped(
      widget.gap,
      MfCard(
        color: c.warns,
        borderColor: c.warn.withValues(alpha: .25),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              (reading ? l.homeNoteEyebrowRead : l.homeNoteEyebrowWrite)
                  .toUpperCase(),
              style: t.eyebrow.copyWith(color: ink),
            ),
            const SizedBox(height: 8),
            content,
          ],
        ),
      ),
    );
  }
}

// ── When would you like a gentle check-in? ────────────────────────────────

enum _Rhythm { mornings, evenings, both, notNow }

/// Asked once, only while reminders are off and the person hasn't chosen
/// times in Settings. Picking times turns the `reminders` consent on (the
/// card says what that means); "Not now" just stops asking.
/// Whether [RhythmCard] asks for check-in times: reminders off, no times
/// picked or declined yet, and not on a low day.
bool rhythmAsks(WidgetRef ref) {
  final profile = ref.watch(sessionProvider).profile;
  final consents = ref.watch(consentsProvider).value;
  return !(consents == null ||
      consents.isOn(ConsentPurpose.reminders) ||
      profile['notifications'] != null ||
      ref.watch(moodTierProvider) == MoodTier.low);
}

class RhythmCard extends ConsumerStatefulWidget {
  const RhythmCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  ConsumerState<RhythmCard> createState() => _RhythmCardState();
}

class _RhythmCardState extends ConsumerState<RhythmCard> {
  _Rhythm? _chosen;

  Future<void> _choose(_Rhythm r) async {
    setState(() => _chosen = r);
    final prefs = ref.read(notificationPrefsProvider.notifier);
    if (r == _Rhythm.notNow) {
      prefs.setPauseAll(ref.read(notificationPrefsProvider).pauseAll);
      return;
    }
    prefs
      ..setSlot(ReminderSlot.morning, r != _Rhythm.evenings)
      ..setSlot(ReminderSlot.midday, false)
      ..setSlot(ReminderSlot.evening, r != _Rhythm.mornings)
      ..setSlot(ReminderSlot.windDown, false)
      ..setPauseAll(false);
    try {
      await ref
          .read(consentsProvider.notifier)
          .set(ConsentPurpose.reminders, true);
    } catch (_) {
      if (mounted) setState(() => _chosen = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = context.mf;
    if (_chosen == null) {
      if (!rhythmAsks(ref)) return const SizedBox.shrink();
    }
    return _gapped(
      widget.gap,
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Semantics(
          liveRegion: true,
          child: AnimatedSwitcher(
            duration: context.motion(MfMotion.component),
            child: _chosen != null
                ? Text(
                    _chosen == _Rhythm.notNow
                        ? l.homeRhythmOff
                        : l.homeRhythmSaved,
                    key: const ValueKey('done'),
                    style: context.type.body.copyWith(color: c.deep),
                  )
                : Column(
                    key: const ValueKey('ask'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l.homeRhythmTitle, style: context.type.section),
                      const SizedBox(height: 4),
                      Text(
                        l.homeRhythmBody,
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final (r, label) in [
                            (_Rhythm.mornings, l.homeRhythmMornings),
                            (_Rhythm.evenings, l.homeRhythmEvenings),
                            (_Rhythm.both, l.homeRhythmBoth),
                            (_Rhythm.notNow, l.homeRhythmNotNow),
                          ])
                            MfChip(label: label, onTap: () => _choose(r)),
                        ],
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// "Tomorrow · Day 4 of 7": once today's programme day is done, a quiet look
/// at the next one. It waits; nothing is lost if the person doesn't come.
class TomorrowProgrammeCard extends ConsumerWidget {
  const TomorrowProgrammeCard({super.key, this.gap = 0});

  /// Space above the card, only when it shows.
  final double gap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final next = ref.watch(engageHomeProvider).value?.tomorrow;
    if (next == null) return const SizedBox.shrink();
    final l = context.l10n;
    final c = context.mf;
    final t = context.type;
    final eyebrow = l.homeTomorrowEyebrow(next.label);
    return _gapped(
      gap,
      MfCard(
        variant: MfCardVariant.soft,
        padding: const EdgeInsets.all(16),
        onTap: () => context.push(Routes.programme(next.programme)),
        semanticLabel:
            '$eyebrow. ${next.programmeTitle}: ${next.title}. '
            '${l.homeTomorrowWaits}',
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: c.sf,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: MfIcon(Symbols.wb_twilight, color: c.pri),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow,
                    style: t.caption.copyWith(
                      color: c.deep,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${next.programmeTitle}: ${next.title}',
                    style: t.body.w5,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.homeTomorrowWaits,
                    style: t.bodySmall.copyWith(color: c.tx2),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
          ],
        ),
      ),
    );
  }
}
