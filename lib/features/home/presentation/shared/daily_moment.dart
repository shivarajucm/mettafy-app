import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/session/app_session.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../engage/data/engage_api.dart';
import '../../../wellness/data/routine_repository.dart'
    show todayRoutineProvider;
import '../../../wellness/data/wellness_catalog.dart';
import '../../../wellness/data/wellness_state.dart'
    show suppressedActivitiesProvider;
import '../../../wellness/presentation/shared/wellness_cards.dart'
    show startActivity;
import '../../data/home_repository.dart';
import 'home_cards.dart';

/// Home as a daily moment: the page listens to today's mood. A low mood
/// makes it quieter (support first, no celebrations); a good one builds on
/// it. Nothing here counts days in a row or can be lost.
enum MoodTier { none, low, okay, high }

final moodTierProvider = Provider<MoodTier>(
  (ref) => switch (ref.watch(todayMoodProvider)) {
    null => MoodTier.none,
    Mood.rough || Mood.low => MoodTier.low,
    Mood.okay => MoodTier.okay,
    Mood.good || Mood.great => MoodTier.high,
  },
);

/// One practice picked for today, tuned to the mood, plus the rest of
/// today's plan as other ideas.
@immutable
class HomeMoment {
  const HomeMoment({this.activity, this.why, this.others = const []});

  /// Null when today's plan is done (or still loading).
  final Activity? activity;
  final String? why;
  final List<Activity> others;
}

final homeMomentProvider = Provider<HomeMoment>((ref) {
  ref.watch(languageProvider); // "why" is written in the app language
  final tier = ref.watch(moodTierProvider);
  final open = [
    for (final r in ref.watch(todayRoutineProvider))
      if (!r.done && !r.skipped) r.activity,
  ];
  final hidden = ref.watch(suppressedActivitiesProvider);
  final catalog = [
    for (final a in ref.watch(wellnessCatalogProvider))
      if (!hidden.contains(a.id)) a,
  ]..sort((a, b) => a.minutes.compareTo(b.minutes));

  Activity? find(bool Function(Activity) fits) {
    for (final a in open) {
      if (fits(a)) return a;
    }
    for (final a in catalog) {
      if (fits(a)) return a;
    }
    return null;
  }

  Activity? pick;
  String? why;
  switch (tier) {
    case MoodTier.low:
      pick = find(
        (a) =>
            a.minutes <= 5 &&
            (a.category == ActivityCategory.breathing ||
                a.category == ActivityCategory.stress ||
                a.category == ActivityCategory.meditation),
      );
      if (pick != null) why = l10n.homeMomentWhyLow;
    case MoodTier.high:
      pick = find(
        (a) =>
            a.minutes <= 10 &&
            (a.category == ActivityCategory.reflection ||
                a.category == ActivityCategory.activation),
      );
      if (pick != null) why = l10n.homeMomentWhyHigh;
    case MoodTier.none || MoodTier.okay:
      break;
  }
  pick ??= open.isEmpty ? null : open.first;
  why ??= pick?.reason;
  return HomeMoment(
    activity: pick,
    why: why,
    others: [
      for (final a in open)
        if (a.id != pick?.id) a,
    ].take(3).toList(),
  );
});

// ── Living sky header ─────────────────────────────────────────────────────

enum _DayPart { morning, day, evening, night }

_DayPart _partOf(DateTime t) => switch (t.hour) {
  >= 5 && < 11 => _DayPart.morning,
  >= 11 && < 17 => _DayPart.day,
  >= 17 && < 21 => _DayPart.evening,
  _ => _DayPart.night,
};

/// Colours for the sky over the greeting. Morning and day are light with
/// dark text; evening and night are deep with white text. A low mood mutes
/// the sky and drops the glow.
class _Sky {
  const _Sky(this.colors, this.dark, this.orb, this.moon);
  final List<Color> colors;
  final bool dark;
  final Color orb;
  final bool moon;

  static _Sky of(_DayPart part, {required bool low, required bool darkTheme}) {
    if (darkTheme && (part == _DayPart.morning || part == _DayPart.day)) {
      return low
          ? const _Sky(
              [Color(0xFF34325A), Color(0xFF4A4778)],
              true,
              Color(0xFFF2D4C2),
              false,
            )
          : const _Sky(
              [Color(0xFF2E2C7A), Color(0xFF4B43B8)],
              true,
              Color(0xFFFFC7A3),
              false,
            );
    }
    return switch ((part, low)) {
      (_DayPart.morning, false) => const _Sky(
        [Color(0xFFFFE3D3), Color(0xFFEEE6FF)],
        false,
        Color(0xFFFFB48F),
        false,
      ),
      (_DayPart.morning, true) => const _Sky(
        [Color(0xFFF9E9E1), Color(0xFFF2EEF6)],
        false,
        Color(0xFFF2C9B3),
        false,
      ),
      (_DayPart.day, false) => const _Sky(
        [Color(0xFFDCEFFB), Color(0xFFE9E4FD)],
        false,
        Color(0xFFFFD59A),
        false,
      ),
      (_DayPart.day, true) => const _Sky(
        [Color(0xFFE6EEF4), Color(0xFFEEEAF6)],
        false,
        Color(0xFFF0DDBD),
        false,
      ),
      (_DayPart.evening, false) => const _Sky(
        [Color(0xFF2E2C7A), Color(0xFF5B4FC4), Color(0xFFA89BEA)],
        true,
        Color(0xFFF5F1FF),
        true,
      ),
      (_DayPart.evening, true) => const _Sky(
        [Color(0xFF46426F), Color(0xFF6E66A8), Color(0xFFB8B0DC)],
        true,
        Color(0xFFE9E6F5),
        true,
      ),
      (_DayPart.night, false) => const _Sky(
        [Color(0xFF1F1D5A), Color(0xFF3F3897), Color(0xFF8C7FD8)],
        true,
        Color(0xFFF5F1FF),
        true,
      ),
      (_DayPart.night, true) => const _Sky(
        [Color(0xFF34325A), Color(0xFF5A5590), Color(0xFFA69FCB)],
        true,
        Color(0xFFE9E6F5),
        true,
      ),
    };
  }
}

/// The line under the greeting: one small, true thing about the person.
String homeSkyLine(WidgetRef ref) {
  final note = ref.watch(engageHomeProvider).value?.note;
  if (note?.hasRead ?? false) return l10n.homeSkyNoteWaiting;
  final items = ref.watch(todayRoutineProvider);
  if (items.isNotEmpty && items.any((r) => r.done)) {
    return l10n.homeSkyCaredToday;
  }
  final w = ref.watch(weekOverviewProvider);
  if (w.practiceMinutes > 0) return l10n.homeSkyPracticeWeek(w.practiceMinutes);
  if (w.checkIns > 0) return l10n.homeSkyCheckInsWeek(w.checkIns);
  return l10n.homeSkyFresh;
}

/// Greeting under a sky that follows the time of day and today's mood.
/// [actions] sit top-right (bell, avatar); [side] sits beside the greeting
/// on wide screens (the web's mood check).
class HomeSkyHeader extends ConsumerWidget {
  const HomeSkyHeader({
    super.key,
    required this.greeting,
    this.actions = const [],
    this.side,
    this.wide = false,
    this.onGreetingLongPress,
  });

  final String greeting;
  final List<Widget> actions;
  final Widget? side;
  final bool wide;
  final VoidCallback? onGreetingLongPress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final low = ref.watch(moodTierProvider) == MoodTier.low;
    final sky = _Sky.of(
      _partOf(DateTime.now()),
      low: low,
      darkTheme: Theme.of(context).brightness == Brightness.dark,
    );
    final ink = sky.dark ? Colors.white : c.tx;
    final soft = sky.dark ? Colors.white.withValues(alpha: .9) : c.tx2;
    final company = low ? null : ref.watch(engageHomeProvider).value?.company;
    final top = wide ? 0.0 : MediaQuery.paddingOf(context).top;
    final dur = context.motion(const Duration(milliseconds: 1200));

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onLongPress: onGreetingLongPress,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                localDate('EEEE, d MMMM').format(DateTime.now()),
                style: t.caption.copyWith(color: soft),
              ),
              const SizedBox(height: 4),
              Semantics(
                header: true,
                child: Text(
                  greeting,
                  style: (wide ? t.h1 : t.h2).copyWith(color: ink),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: wide ? 380 : 240),
          child: Text(
            homeSkyLine(ref),
            style: (wide ? t.body : t.bodySmall).copyWith(color: soft),
          ),
        ),
        if (company != null) ...[
          const SizedBox(height: 16),
          _CompanyChip(count: company, dark: sky.dark),
        ],
      ],
    );

    return AnimatedContainer(
      duration: dur,
      curve: MfMotion.standard,
      decoration: BoxDecoration(
        borderRadius: wide ? BorderRadius.circular(28) : null,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [...sky.colors, c.bg],
        ),
      ),
      clipBehavior: wide ? Clip.antiAlias : Clip.none,
      child: Stack(
        children: [
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            height: wide ? 80 : 56,
            child: CustomPaint(painter: _HillsPainter(c.bg)),
          ),
          if (!wide)
            PositionedDirectional(
              top: top + 96,
              end: 28,
              child: _Orb(sky: sky, glow: !low, size: 52),
            ),
          if (wide)
            Positioned.fill(
              child: Align(
                alignment: const Alignment(-.08, -.45),
                child: _Orb(sky: sky, glow: !low, size: 72),
              ),
            ),
          Padding(
            padding: wide
                ? const EdgeInsetsDirectional.fromSTEB(36, 32, 32, 64)
                : EdgeInsetsDirectional.fromSTEB(20, top + 8, 12, 52),
            child: wide
                ? LayoutBuilder(
                    // Greeting at the start, the side card at the end, the
                    // orb in the open sky between; stacked when tight.
                    builder: (context, box) {
                      if (side == null || box.maxWidth < 860) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 440),
                              child: copy,
                            ),
                            if (side != null) ...[
                              const SizedBox(height: 24),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 460,
                                ),
                                child: side,
                              ),
                            ],
                          ],
                        );
                      }
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional.topStart,
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 440,
                                ),
                                child: copy,
                              ),
                            ),
                          ),
                          const SizedBox(width: 32),
                          SizedBox(width: 460, child: side),
                        ],
                      );
                    },
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: copy),
                      ...actions,
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  const _Orb({required this.sky, required this.glow, required this.size});
  final _Sky sky;
  final bool glow;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AnimatedContainer(
        duration: context.motion(const Duration(milliseconds: 1200)),
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: sky.orb,
          boxShadow: [
            if (glow)
              BoxShadow(
                color: sky.orb.withValues(alpha: sky.moon ? .45 : .55),
                blurRadius: size * .7,
                spreadRadius: size * .15,
              ),
          ],
        ),
      ),
    );
  }
}

class _HillsPainter extends CustomPainter {
  const _HillsPainter(this.ground);
  final Color ground;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final back = Path()
      ..moveTo(0, h * .45)
      ..cubicTo(w * .18, h * .05, w * .36, h * .2, w * .54, h * .45)
      ..cubicTo(w * .72, h * .7, w * .85, h * .25, w, h * .32)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(back, Paint()..color = Colors.white.withValues(alpha: .3));
    final front = Path()
      ..moveTo(0, h * .72)
      ..cubicTo(w * .23, h * .4, w * .44, h * .55, w * .64, h * .68)
      ..cubicTo(w * .82, h * .8, w * .92, h * .6, w, h * .58)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(front, Paint()..color = ground);
  }

  @override
  bool shouldRepaint(_HillsPainter old) => old.ground != ground;
}

class _CompanyChip extends StatelessWidget {
  const _CompanyChip({required this.count, required this.dark});
  final int count;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 12, 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: dark ? .18 : .6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: c.cy, shape: BoxShape.circle),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              context.l10n.homeCompany(count),
              style: context.type.caption.copyWith(
                color: dark ? Colors.white : c.tx,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Mood reply and support ────────────────────────────────────────────────

/// What Home says back after a mood tap.
String? moodReply(MoodTier tier) => switch (tier) {
  MoodTier.none => null,
  MoodTier.low => l10n.homeMoodReplyLow,
  MoodTier.okay => l10n.homeMoodReplyOkay,
  MoodTier.high => l10n.homeMoodReplyHigh,
};

/// On a low day support moves to the top of Home: calm colours, no alarm.
class LowMoodSupportStrip extends ConsumerWidget {
  const LowMoodSupportStrip({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(moodTierProvider) != MoodTier.low) {
      return const SizedBox.shrink();
    }
    final c = context.mf;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: MfCard(
        color: c.scoral,
        borderColor: c.coral.withValues(alpha: .35),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 14, 12, 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.homeSupportStripTitle,
                    style: context.type.cardTitle.copyWith(color: c.coralt),
                  ),
                  Text(
                    l.homeSupportStripBody,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            MfButton.secondary(
              label: l.homeSupportStripAction,
              size: MfButtonSize.dense,
              onPressed: () => context.push(Routes.crisis),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Your moment for today ─────────────────────────────────────────────────

/// One suggestion, tuned to the mood, with its reason and a Begin button.
/// On the phone the rest of today's plan opens under "Other ideas"; on the
/// web the plan's rows follow (see [TodayRoutineCard]).
class MomentCard extends ConsumerStatefulWidget {
  const MomentCard({
    super.key,
    this.wide = false,
    this.stacked = false,
    this.showOthers = true,
  });

  /// Side-by-side picture and text (inside the web's activity plan).
  final bool wide;

  /// Wide card in a narrow column: picture above the text.
  final bool stacked;
  final bool showOthers;

  @override
  ConsumerState<MomentCard> createState() => _MomentCardState();
}

class _MomentCardState extends ConsumerState<MomentCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final m = ref.watch(homeMomentProvider);
    final a = m.activity;

    if (a == null) {
      final empty = Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            MfIconTile(Symbols.task_alt, tone: MfTone.primary),
            const SizedBox(width: 12),
            Expanded(child: Text(l.homeMomentAllDone, style: t.body)),
            MfButton.ghost(
              label: l.homeMomentExplore,
              onPressed: () => context.go(Routes.explore),
            ),
          ],
        ),
      );
      return widget.wide
          ? MfCard(
              variant: MfCardVariant.soft,
              padding: EdgeInsets.zero,
              child: empty,
            )
          : MfCard(padding: EdgeInsets.zero, child: empty);
    }

    final cover = ref.watch(catalogActivityProvider(a.id))?.cover ?? a.cover;
    final art = ExcludeSemantics(
      child: MfArtPanel(
        art: a.art,
        image: cover,
        height: widget.wide ? null : 150,
        padding: const EdgeInsets.all(14),
        animate: false,
        legibility: false,
        imageScrim: MfImageScrim.none,
        child: Align(
          alignment: AlignmentDirectional.topStart,
          child: widget.wide
              ? const SizedBox.shrink()
              : MfBadge(l.homeMomentEyebrow.toUpperCase(), onImage: true),
        ),
      ),
    );

    final body = Padding(
      padding: EdgeInsets.all(widget.wide ? 20 : 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.wide) ...[
            Text(
              l.homeMomentEyebrow.toUpperCase(),
              style: t.eyebrow.copyWith(color: c.pri),
            ),
            const SizedBox(height: 6),
          ],
          AnimatedSwitcher(
            duration: context.motion(MfMotion.screen),
            child: Column(
              key: ValueKey(a.id),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(a.title, style: t.h3),
                const SizedBox(height: 2),
                Text(a.meta, style: t.caption.copyWith(color: c.tx2)),
                if (m.why != null) ...[
                  const SizedBox(height: 10),
                  Text(m.why!, style: t.bodySmall.copyWith(color: c.tx2)),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (widget.showOthers && m.others.isNotEmpty)
                MfButton.ghost(
                  label: _open
                      ? l.homeMomentFewerIdeas
                      : l.homeMomentOtherIdeas,
                  onPressed: () => setState(() => _open = !_open),
                ),
              const Spacer(),
              MfButton(
                label: l.homeMomentBegin,
                icon: Symbols.play_arrow,
                onPressed: () => startActivity(context, a),
              ),
            ],
          ),
          if (widget.showOthers && _open)
            for (final o in m.others)
              MfListRow(
                title: o.title,
                subtitle: o.meta,
                onTap: () => context.go(Routes.activity(o.id)),
              ),
        ],
      ),
    );

    if (widget.wide) {
      return MfCard(
        variant: MfCardVariant.soft,
        padding: EdgeInsets.zero,
        clip: true,
        child: widget.stacked
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 150, child: art),
                  body,
                ],
              )
            : IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(width: 220, child: art),
                    Expanded(child: body),
                  ],
                ),
              ),
      );
    }
    return MfCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [art, body],
      ),
    );
  }
}

/// First name for the greeting.
String homeFirstName(WidgetRef ref) => ref.watch(sessionProvider).firstName;

/// The greeting line: welcome for a new account, else by time of day.
String homeGreeting(WidgetRef ref) {
  final name = homeFirstName(ref);
  return ref.watch(homeLeadProvider) == HomeLead.newUser
      ? welcomeFor(name)
      : greetingFor(DateTime.now(), name);
}
