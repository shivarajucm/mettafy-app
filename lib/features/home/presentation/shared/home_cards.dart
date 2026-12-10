import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../care/data/care_repository.dart' show careNowProvider;
import '../../../wellness/data/routine_repository.dart';
import '../../../wellness/data/wellness_catalog.dart';
import '../../../wellness/presentation/shared/wellness_states.dart';
import '../../data/home_repository.dart';
import '../../../assessment/data/assessment_repository.dart';
import '../../../assessment/data/interpretation.dart';
import '../../../assessment/presentation/shared/assess_widgets.dart';
import '../../../assessment/presentation/shared/history_parts.dart';
import '../../../engage/data/engage_api.dart';
import '../../../engage/presentation/shared/engage_cards.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../safety/data/crisis_line.dart';
import 'come_back_cards.dart' show FollowUpReplies;
import 'daily_moment.dart'
    show MomentCard, homeMomentProvider, moodReply, moodTierProvider;

/// "Good morning, Asha" / "Good afternoon, …" / "Good evening, …" for the
/// local time; just "Good evening" when no name was given.
String greetingFor(DateTime t, String name) {
  final n = name.trim();
  if (n.isEmpty) {
    return t.hour < 12
        ? l10n.homeGoodMorningPlain
        : t.hour < 17
        ? l10n.homeGoodAfternoonPlain
        : l10n.homeGoodEveningPlain;
  }
  return t.hour < 12
      ? l10n.homeGoodMorning(n)
      : t.hour < 17
      ? l10n.homeGoodAfternoon(n)
      : l10n.homeGoodEvening(n);
}

/// "Welcome, Asha", or just "Welcome" when no name was given.
String welcomeFor(String name) => name.trim().isEmpty
    ? l10n.homeWelcomePlain
    : l10n.homeWelcomeName(name.trim());

/// ── Lead card ──────────────────────────────────────────────────────────────
/// One of seven, chosen by what the person most needs next.
class HomeLeadCard extends ConsumerWidget {
  const HomeLeadCard({super.key, required this.lead, this.wide = false});

  final HomeLead lead;
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (lead) {
      HomeLead.returning => WeekHeroCard(wide: wide),
      HomeLead.newUser => const _NewUserLead(),
      HomeLead.incomplete => const _ResumeCheckCard(),
      HomeLead.completed => const _ResultReadyCard(),
      HomeLead.appointment => const UpcomingAppointmentCard(lead: true),
      HomeLead.inactive => const _NoCatchUpCard(),
      HomeLead.review => const _ReviewSuggestedCard(),
    };
  }
}

/// "Steadier evenings" — brand gradient hero with the week's mood strip.
/// Days without a check-in are a quiet outline, never "missed".
class WeekHeroCard extends ConsumerWidget {
  const WeekHeroCard({super.key, this.wide = false, this.stacked = false});
  final bool wide;

  /// Wide card in a narrow column: strip under the copy.
  final bool stacked;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final w = ref.watch(weekOverviewProvider);
    final t = context.type;
    final l = context.l10n;
    final soft = Colors.white.withValues(alpha: .85);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          (wide ? l.homeOverviewEyebrowWide : l.homeThisWeek).toUpperCase(),
          style: t.eyebrow.copyWith(color: soft),
        ),
        const SizedBox(height: 4),
        Text(
          l.homeHeroTitle,
          style: (wide ? t.h2 : t.h3).copyWith(color: Colors.white),
        ),
        const SizedBox(height: 4),
        Text(
          wide
              ? l.homeHeroBodyWide(w.checkIns, w.days)
              : l.homeHeroBody(w.checkIns, w.days),
          style: (wide ? t.body : t.bodySmall).copyWith(
            color: Colors.white.withValues(alpha: .92),
          ),
        ),
      ],
    );

    Widget stat(String v, String label) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          v,
          style: (wide ? t.metric : t.section)
              .copyWith(color: Colors.white)
              .tabular,
        ),
        Text(
          label,
          style: (wide ? t.bodySmall : t.caption).copyWith(color: soft),
        ),
      ],
    );

    final stats = Wrap(
      spacing: wide ? 32 : 24,
      runSpacing: 12,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        stat('${w.checkIns}', l.homeStatCheckIns),
        stat(l.homeMinutes(w.practiceMinutes), l.homeStatPractice),
        stat(w.averageSleep, l.homeStatAverageSleep),
      ],
    );

    final insights = MfButton(
      label: l.homeSeeInsights,
      variant: MfButtonVariant.glass,
      size: MfButtonSize.dense,
      onPressed: () => context.go(Routes.insights),
    );

    final strip = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l.homeWeekMoodDays, style: t.caption.copyWith(color: soft)),
        const SizedBox(height: 8),
        WeekMoodStrip(week: w, height: wide ? 110 : 84),
      ],
    );

    return MfArtPanel(
      art: MfArt.brand,
      radius: 24,
      padding: EdgeInsets.all(wide ? 28 : 20),
      child: wide
          ? Builder(
              builder: (context) {
                final left = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [copy, const SizedBox(height: 24), stats],
                );
                final right = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    strip,
                    const SizedBox(height: 14),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: insights,
                    ),
                  ],
                );
                if (stacked) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [left, const SizedBox(height: 24), right],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: left),
                    const SizedBox(width: 28),
                    Expanded(flex: 3, child: right),
                  ],
                );
              },
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                copy,
                const SizedBox(height: 16),
                strip,
                const SizedBox(height: 16),
                stats,
                const SizedBox(height: 12),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: insights,
                ),
              ],
            ),
    );
  }
}

/// Seven days, oldest first: a bar for each check-in (taller and brighter
/// for a better mood), a small outline for a day without one.
class WeekMoodStrip extends StatelessWidget {
  const WeekMoodStrip({super.key, required this.week, this.height = 96});
  final WeekOverview week;
  final double height;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final days = week.moodWeek;
    return Container(
      height: height,
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < days.length; i++)
            Expanded(
              child: Semantics(
                label: l.homeWeekDayMood(
                  i < week.labels.length ? week.labels[i] : '',
                  days[i] == null
                      ? l.homeWeekNoCheckIn
                      : Mood.values[(days[i]!.round() - 1).clamp(0, 4)].label,
                ),
                child: ExcludeSemantics(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Builder(
                        builder: (context) {
                          final m = days[i];
                          final room = math.max(height - 40, 14.0);
                          final h = m == null
                              ? 12.0
                              : (room * (.25 + .15 * m)).clamp(14.0, room);
                          return AnimatedContainer(
                            duration: context.motion(MfMotion.chart),
                            curve: MfMotion.enter,
                            width: 14,
                            height: h,
                            decoration: BoxDecoration(
                              color: m == null
                                  ? Colors.transparent
                                  : Colors.white.withValues(
                                      alpha: (.4 + m * .12).clamp(0, 1),
                                    ),
                              border: m == null
                                  ? Border.all(
                                      color: Colors.white.withValues(alpha: .4),
                                      width: 1.5,
                                    )
                                  : null,
                              borderRadius: BorderRadius.circular(7),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 4),
                      Text(
                        i < week.labels.length ? week.labels[i] : '',
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        style: context.type.caption.copyWith(
                          color: Colors.white.withValues(alpha: .85),
                          fontSize: 11,
                        ),
                      ),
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

/// New accounts: the first-week path from the server, or the three fixed
/// first steps while it loads (or without a connection).
class _NewUserLead extends ConsumerWidget {
  const _NewUserLead();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final w = ref.watch(engageHomeProvider).value?.welcome;
    return w == null ? const _FirstStepsCard() : WelcomePathCard(path: w);
  }
}

class _FirstStepsCard extends StatelessWidget {
  const _FirstStepsCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final chevron = Symbols.chevron_right;
    Widget step(String label, String time, bool done, VoidCallback? onTap) =>
        MfPressable(
          onTap: onTap,
          pressScale: .99,
          semanticLabel: label,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44),
            child: Row(
              children: [
                MfCheckbox(value: done),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    label,
                    style: done
                        ? context.type.body.copyWith(color: c.tx2)
                        : context.type.body.w5,
                  ),
                ),
                if (time.isNotEmpty)
                  Text(
                    time,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                if (onTap != null) MfIcon(chevron, size: 20, color: c.tx2),
              ],
            ),
          ),
        );

    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.homeFirstStepsTitle, style: context.type.h3),
          const SizedBox(height: 4),
          Text(
            l.homeFirstStepsBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          step(l.homeFirstStepAccount, '', true, null),
          step(
            l.homeFirstStepCheck,
            l.homeMinutes(5),
            false,
            () => context.go(Routes.instrument('wellbeing')),
          ),
          step(
            l.homeFirstStepBreathing,
            l.homeMinutes(3),
            false,
            () => context.push(Routes.breathingSession('breathing-reset')),
          ),
          const SizedBox(height: 12),
          MfProgressBar(value: 1 / 3, label: l.homeStepsDone(1, 3)),
        ],
      ),
    );
  }
}

class _ResumeCheckCard extends StatelessWidget {
  const _ResumeCheckCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.assignment),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.homeResumeCheckTitle,
                      style: context.type.section,
                    ),
                    Text(
                      context.l10n.homeResumeCheckProgress(6, 16, 3),
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfProgressBar(value: 6 / 16, label: context.l10n.homeAnswered(6, 16)),
          const SizedBox(height: 12),
          Text(
            context.l10n.homeResumeCheckSaved,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: context.l10n.homeResume,
            expand: true,
            onPressed: () => context.go(Routes.questionnaire('wellbeing')),
          ),
        ],
      ),
    );
  }
}

class _ResultReadyCard extends StatelessWidget {
  const _ResultReadyCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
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
                child: MfIcon(Symbols.task_alt, color: c.pri),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.homeResultReadyTitle,
                      style: context.type.section,
                    ),
                    Text(
                      context.l10n.homeCompletedToday,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(context.l10n.homeResultReadyBody, style: context.type.bodySmall),
          const SizedBox(height: 8),
          Text(
            context.l10n.homeScreeningNotDiagnosis,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: context.l10n.homeViewResults,
            expand: true,
            onPressed: () => context.go(Routes.result('wellbeing')),
          ),
        ],
      ),
    );
  }
}

class _NoCatchUpCard extends StatelessWidget {
  const _NoCatchUpCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: context.wellGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: c.bd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.homeNoCatchUpTitle, style: context.type.h3),
          const SizedBox(height: 8),
          Text(
            context.l10n.homeNoCatchUpBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MfButton(
                  label: context.l10n.homeOneMinuteReset,
                  icon: Symbols.air,
                  onPressed: () =>
                      context.push(Routes.breathingSession('breathing-reset')),
                ),
              ),
              const SizedBox(width: 8),
              Consumer(
                builder: (context, ref, _) => MfButton.secondary(
                  label: context.l10n.homeLighterPlan,
                  onPressed: () {
                    ref.read(todayRoutineProvider.notifier).lighten();
                    showMfToast(context, context.l10n.homeLighterPlanToast);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReviewSuggestedCard extends StatelessWidget {
  const _ReviewSuggestedCard();

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MfIconTile(Symbols.forum, tone: MfTone.info),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.homeReviewTitle,
                      style: context.type.section,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l10n.homeReviewBody,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MfButton(
                  label: context.l10n.homeFindProfessional,
                  onPressed: () => context.go(Routes.care),
                ),
              ),
              const SizedBox(width: 8),
              Consumer(
                builder: (context, ref, _) => MfButton.ghost(
                  label: context.l10n.homeNotNow,
                  onPressed: () => ref
                      .read(homeLeadProvider.notifier)
                      .set(HomeLead.returning),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// ── Upcoming appointment ──────────────────────────────────────────────────
class UpcomingAppointmentCard extends ConsumerWidget {
  const UpcomingAppointmentCard({super.key, this.lead = false});

  /// As the phone lead card (two equal buttons) vs. the web grid card.
  final bool lead;

  /// "Today", "Tomorrow" or "In 4 days", counted in calendar days.
  static String _when(DateTime start, DateTime now) {
    final d = DateUtils.dateOnly(
      start,
    ).difference(DateUtils.dateOnly(now)).inDays;
    return switch (d) {
      <= 0 => l10n.homeToday,
      1 => l10n.homeTomorrow,
      _ => l10n.homeInDays(d),
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final a = ref.watch(nextAppointmentProvider);
    if (a == null) return _NoAppointmentCard(lead: lead);
    final p = a.professional;
    final l = context.l10n;
    final when = _when(a.start, ref.watch(careNowProvider));
    final day = DateFormat(
      'EEEE, h:mm a',
    ).format(a.start).replaceAll('AM', 'am').replaceAll('PM', 'pm');
    return MfCard(
      padding: EdgeInsets.all(lead ? 20 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.videocam, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      (lead ? when : l.homeAppointmentWhen(when.toLowerCase()))
                          .toUpperCase(),
                      style: context.type.eyebrow.copyWith(color: c.coralt),
                    ),
                    Text(day, style: context.type.section),
                    if (lead)
                      Text(
                        l.homeVideoConsultation(a.minutes),
                        style: context.type.bodySmall.copyWith(color: c.tx2),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              MfAvatar(p.initials, size: 32, coral: true),
              const SizedBox(width: 12),
              Expanded(
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: p.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      TextSpan(
                        text: lead
                            ? ' · ${p.kind.label}'
                            : ' · ${l.homeKindVideo(p.kind.label, a.minutes)}',
                      ),
                    ],
                  ),
                  style: context.type.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MfButton.secondary(
                  label: l.homeDetails,
                  onPressed: () => context.go(Routes.appointment(a.id)),
                ),
              ),
              const SizedBox(width: 8),
              lead
                  ? Expanded(
                      child: MfButton.soft(
                        label: l.homeReschedule,
                        onPressed: () => context.go(
                          '${Routes.book(p.id)}?reschedule=${a.id}',
                        ),
                      ),
                    )
                  : MfButton.ghost(
                      label: l.homeReschedule,
                      onPressed: () =>
                          context.go('${Routes.book(p.id)}?reschedule=${a.id}'),
                    ),
            ],
          ),
          if (lead) ...[
            const SizedBox(height: 12),
            Text(
              l.homeJoinOpens,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          ],
        ],
      ),
    );
  }
}

/// Shown when nothing is booked (e.g. after a cancellation).
class _NoAppointmentCard extends StatelessWidget {
  const _NoAppointmentCard({required this.lead});
  final bool lead;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: EdgeInsets.all(lead ? 20 : 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const MfIconTile(Symbols.event_available, tone: MfTone.coral),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.homeAppointmentsEyebrow.toUpperCase(),
                      style: context.type.eyebrow.copyWith(color: c.coralt),
                    ),
                    Semantics(
                      header: true,
                      child: Text(
                        context.l10n.homeNothingBooked,
                        style: context.type.section,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.homeNothingBookedBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton.secondary(
            label: context.l10n.homeFindProfessional,
            onPressed: () => context.go(Routes.care),
          ),
        ],
      ),
    );
  }
}

/// ── Mood check ────────────────────────────────────────────────────────────
class MoodCheckCard extends ConsumerWidget {
  const MoodCheckCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mood = ref.watch(todayMoodProvider);
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.homeMoodQuestion,
                  style: context.type.section,
                ),
              ),
              AnimatedSwitcher(
                duration: MfMotion.component,
                child: MfPressable(
                  key: ValueKey(mood),
                  onTap: () => context.go(Routes.checkIn),
                  pressScale: 1,
                  child: Text(
                    mood?.label ?? context.l10n.homeTapToCheckIn,
                    style: context.type.bodySmall.copyWith(
                      color: context.mf.pri,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfMoodPicker(
            value: mood,
            onChanged: (m) async {
              showMfToast(
                context,
                context.l10n.homeCheckInSavedMood(m.label),
                action: context.l10n.homeAddDetail,
                onAction: () => context.go(Routes.checkIn),
              );
              try {
                await ref.read(todayMoodProvider.notifier).set(m);
              } on ApiException catch (e) {
                if (context.mounted) {
                  showMfToast(context, e.message, icon: Symbols.error);
                }
              }
            },
          ),
          // Home answers back, and the page below re-tunes to the mood.
          Semantics(
            liveRegion: true,
            child: AnimatedSize(
              duration: context.motion(MfMotion.component),
              alignment: Alignment.topCenter,
              child: switch (moodReply(ref.watch(moodTierProvider))) {
                null => const SizedBox(width: double.infinity),
                final reply => Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(4, 12, 4, 0),
                  child: Text(
                    reply,
                    style: context.type.bodySmall.copyWith(
                      color: context.mf.deep,
                    ),
                  ),
                ),
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// ── Today's routine ───────────────────────────────────────────────────────
class TodayRoutineCard extends ConsumerWidget {
  const TodayRoutineCard({
    super.key,
    this.web = false,
    this.featured = false,
    this.footer,
  });

  /// Shown at the foot of the plan (web: tomorrow's programme day).
  final Widget? footer;

  /// Web variant: "Daily activity plan" with a count badge and replace/skip.
  final bool web;

  /// Opens with today's moment (mood-tuned) above the other rows.
  final bool featured;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final items = ref.watch(todayRoutineProvider);
    final status = ref.watch(routineStatusProvider);
    final done = items.where((r) => r.done).length;
    final momentId = featured
        ? ref.watch(homeMomentProvider).activity?.id
        : null;

    if (items.isEmpty && status.loading) {
      return const MfSkeletonCard();
    }
    if (items.isEmpty && status.error != null) {
      return MfErrorBanner(
        title: context.l10n.homeRoutineLoadError,
        body: status.error!.message,
        onRetry: () => ref.read(todayRoutineProvider.notifier).refresh(),
      );
    }

    return RoutineFailureToaster(
      child: MfCard(
        padding: web
            ? const EdgeInsets.all(24)
            : const EdgeInsetsDirectional.fromSTEB(20, 20, 20, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    web
                        ? context.l10n.homeDailyPlan
                        : context.l10n.homeTodaysRoutine,
                    style: context.type.section,
                  ),
                ),
                if (web)
                  MfBadge(
                    context.l10n.homeDoneCount(done, items.length),
                    tone: MfTone.primary,
                  ),
                if (web) const SizedBox(width: 12),
                if (!web || featured)
                  MfLink(
                    context.l10n.homeSeeAll,
                    onTap: () => context.go(Routes.routine),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            if (featured) ...[
              const SizedBox(height: 8),
              const MomentCard(wide: true, showOthers: false),
              const SizedBox(height: 8),
            ],
            for (var i = 0; i < items.length; i++)
              if (items[i].activity.id != momentId)
                _RoutineRow(item: items[i], index: i, web: web),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  context.l10n.homeNothingPlanned,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            if (web && items.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                items.last.activity.reason ?? '',
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
            ?footer,
          ],
        ),
      ),
    );
  }
}

class _RoutineRow extends ConsumerWidget {
  const _RoutineRow({
    required this.item,
    required this.index,
    required this.web,
  });
  final RoutineItem item;
  final int index;
  final bool web;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final a = item.activity;
    final l = context.l10n;
    final meta = web
        ? l.homeRoutineMetaWeb(item.slot.label, a.minutes, a.category.label)
        : l.homeRoutineMeta(item.slot.label, a.minutes);
    final muted = item.done || item.skipped;
    return Container(
      constraints: const BoxConstraints(minHeight: 64),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: c.bd)),
      ),
      child: Row(
        children: [
          Expanded(
            child: MfPressable(
              onTap: () => context.go(Routes.activity(a.id)),
              pressScale: .99,
              semanticLabel: l.homeRoutineRowLabel(a.title, meta),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    AnimatedOpacity(
                      duration: context.motion(MfMotion.component),
                      opacity: muted ? .55 : 1,
                      child: ActivityThumb(activity: a),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a.title,
                            style: muted
                                ? context.type.cardTitle.copyWith(color: c.tx2)
                                : context.type.cardTitle,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.skipped ? l.homeRoutineSkipped(meta) : meta,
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
          Semantics(
            label: item.done
                ? l.wellMarkNotDone(a.title)
                : l.wellMarkDone(a.title),
            child: MfCheckbox(
              value: item.done,
              onChanged: (_) =>
                  ref.read(todayRoutineProvider.notifier).toggle(index),
            ),
          ),
          if (web)
            MfIconButton(
              icon: Symbols.more_horiz,
              label: l.homeReplaceOrSkip,
              color: c.tx2,
              onPressed: () => showNotTodaySheet(context, ref, index),
            ),
        ],
      ),
    );
  }
}

/// A practice's cover photo as a small rounded square; its gradient and icon
/// when the catalog has no picture for it.
class ActivityThumb extends ConsumerWidget {
  const ActivityThumb({super.key, required this.activity, this.size = 48});
  final Activity activity;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cover =
        ref.watch(catalogActivityProvider(activity.id))?.cover ??
        activity.cover;
    return ExcludeSemantics(
      child: MfArtPanel(
        art: activity.art,
        image: cover,
        height: size,
        radius: size / 4,
        padding: EdgeInsets.zero,
        animate: false,
        legibility: false,
        imageScrim: MfImageScrim.none,
        imageShade: 0,
        child: SizedBox(
          width: size,
          child: cover == null
              ? Center(
                  child: MfIcon(
                    activity.icon,
                    size: size * .45,
                    color: Colors.white,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

/// "Not today?" — swap for something shorter, or skip without losing the week.
Future<void> showNotTodaySheet(BuildContext context, WidgetRef ref, int index) {
  return showMfSheet<void>(
    context,
    title: context.l10n.homeNotTodayTitle,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MfOption(
          label: ctx.l10n.homeSwapShorter,
          mark: MfOptionMark.none,
          leading: MfIcon(Symbols.swap_horiz, color: ctx.mf.pri),
          onTap: () async {
            Navigator.pop(ctx);
            final swapped = await ref
                .read(todayRoutineProvider.notifier)
                .swapShorter(index);
            if (swapped && context.mounted) {
              showMfToast(context, context.l10n.homeSwappedToast);
            }
          },
        ),
        const SizedBox(height: 8),
        MfOption(
          label: ctx.l10n.homeSkipKeepWeek,
          mark: MfOptionMark.none,
          leading: MfIcon(Symbols.skip_next, color: ctx.mf.tx2),
          onTap: () {
            ref.read(todayRoutineProvider.notifier).skip(index);
            Navigator.pop(ctx);
            showMfToast(context, context.l10n.homeSkippedToast);
          },
        ),
      ],
    ),
  );
}

/// ── Suggestion ────────────────────────────────────────────────────────────
/// One suggested practice ([homeSuggestionProvider] on the phone home).
class SuggestionCard extends StatelessWidget {
  const SuggestionCard({super.key, required this.activity});
  final Activity activity;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      onTap: () => context.go(Routes.activity(activity.id)),
      semanticLabel: activity.title,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          ActivityThumb(activity: activity, size: 84),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(activity.title, style: context.type.cardTitle),
                const SizedBox(height: 4),
                Text(
                  activity.meta,
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
                if (activity.reason != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    activity.reason!,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ── Quick actions (phone) ─────────────────────────────────────────────────
/// The companion as a full-width invitation, then human support beneath it.
class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfPressable(
          onTap: () => context.go(Routes.companion),
          semanticLabel: l.homeTalkPrompt,
          borderRadius: BorderRadius.circular(MfRadius.card),
          child: Container(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 16, 14),
            decoration: BoxDecoration(
              gradient: MfGradients.ai,
              borderRadius: BorderRadius.circular(MfRadius.card),
            ),
            child: Row(
              children: [
                const MfOrb(size: 36),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.homeTalkPrompt,
                        style: context.type.cardTitle.copyWith(
                          color: Colors.white,
                        ),
                      ),
                      Text(
                        l.homeAiCompanion,
                        style: context.type.caption.copyWith(
                          color: Colors.white.withValues(alpha: .8),
                        ),
                      ),
                    ],
                  ),
                ),
                const MfIcon(
                  Symbols.arrow_forward,
                  size: 20,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        MfCard(
          onTap: () => context.go(Routes.care),
          semanticLabel: l.homeFindProfessional,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: c.scoral,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: MfIcon(Symbols.person_search, size: 20, color: c.coralt),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.homeFindProfessional, style: context.type.cardTitle),
                    Text(
                      l.homeHumanSupport,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
            ],
          ),
        ),
      ],
    );
  }
}

/// ── Web-only cards ────────────────────────────────────────────────────────
class CompanionPromptCard extends ConsumerWidget {
  const CompanionPromptCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Picks up the person's last (non-private) conversation when there is one.
    final followUp = ref.watch(engageHomeProvider).value?.companion;
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const MfOrb(size: 48),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.homeAiCompanion, style: context.type.section),
                    Text(
                      l.homeAiNotClinician,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (followUp != null) ...[
            Text(
              l.homeFollowEyebrow.toUpperCase(),
              style: context.type.eyebrow.copyWith(color: c.pri),
            ),
            const SizedBox(height: 6),
            Text(followUp.text, style: context.type.cardTitle),
            const SizedBox(height: 12),
            FollowUpReplies(followUp: followUp),
          ] else
            Text(
              l.homeCompanionPrompt,
              style: context.type.body.copyWith(color: c.tx2),
            ),
          const SizedBox(height: 16),
          MfOption(
            label: followUp == null
                ? l.compStartConversation
                : l.homeContinueConversation,
            mark: MfOptionMark.none,
            trailing: MfIcon(Symbols.arrow_forward, size: 20, color: c.tx2),
            onTap: () => context.go(Routes.companion),
          ),
          const SizedBox(height: 8),
          MfOption(
            label: l.homeTalkByVoice,
            mark: MfOptionMark.none,
            leading: MfIcon(Symbols.mic, color: c.pri),
            onTap: () => context.go(Routes.companionVoice),
          ),
        ],
      ),
    );
  }
}

class MoodWeekCard extends ConsumerStatefulWidget {
  const MoodWeekCard({super.key});

  @override
  ConsumerState<MoodWeekCard> createState() => _MoodWeekCardState();
}

class _MoodWeekCardState extends ConsumerState<MoodWeekCard> {
  String _range = 'Week';

  /// A plain description of the pattern, from the numbers only.
  static String _weekLine(WeekOverview w) {
    final pts = [
      for (var i = 0; i < w.moodWeek.length; i++)
        if (w.moodWeek[i] != null) (i, w.moodWeek[i]!),
    ];
    if (pts.length < 3) {
      return l10n.homeMoodWeekFew;
    }
    final low = pts.reduce((a, b) => b.$2 < a.$2 ? b : a);
    final high = pts.reduce((a, b) => b.$2 >= a.$2 ? b : a);
    if (low.$2 == high.$2) return l10n.homeMoodWeekSteady;
    return l10n.homeMoodWeekRange(w.labels[low.$1], w.labels[high.$1]);
  }

  static String _monthLine(MoodMonth m) {
    final v = m.series.whereType<double>().toList();
    if (v.length < 2) {
      return l10n.homeMoodMonthFew;
    }
    final d = v.last - v.first;
    if (d > .3) return l10n.homeMoodMonthUp;
    if (d < -.3) return l10n.homeMoodMonthDown;
    return l10n.homeMoodMonthSteady;
  }

  @override
  Widget build(BuildContext context) {
    final month = _range == 'Month';
    final w = ref.watch(weekOverviewProvider);
    final m = month ? ref.watch(moodMonthProvider).value : null;
    final series = month
        ? (m?.series ?? const <double?>[null, null, null, null, null])
        : w.moodWeek;
    final labels = month ? (m?.labels ?? const ['', '', '', '', '']) : w.labels;
    final line = month ? (m == null ? '' : _monthLine(m)) : _weekLine(w);
    final l = context.l10n;
    final title = month ? l.homeMoodThisMonth : l.homeMoodThisWeek;
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: context.type.section)),
              SizedBox(
                width: 150,
                child: MfSegmented<String>(
                  items: const ['Week', 'Month'],
                  value: _range,
                  labelOf: (s) =>
                      s == 'Month' ? l.homeRangeMonth : l.homeRangeWeek,
                  onChanged: (v) => setState(() => _range = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfLineChart(
            key: ValueKey('$_range${series.join()}'),
            series: series,
            labels: labels,
            min: 1,
            max: 5,
            height: 120,
            semanticLabel: l.homeChartLabel(title, line),
          ),
          const SizedBox(height: 12),
          Text(
            line,
            style: context.type.bodySmall.copyWith(color: context.mf.tx2),
          ),
        ],
      ),
    );
  }
}

/// The person's latest screening result and any check still in progress,
/// from their own data. Nothing taken yet → an invitation, never a made-up
/// result.
class AssessmentSummaryCard extends ConsumerWidget {
  const AssessmentSummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final records = ref.watch(assessHistoryProvider);
    final latest = records.isEmpty
        ? null
        : records.reduce(
            (a, b) => b.completedAt.isAfter(a.completedAt) ? b : a,
          );
    final latestIns = latest == null
        ? null
        : ref.watch(instrumentProvider(latest.instrumentId));
    final sessions = ref.watch(assessSessionsProvider).values.toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    final open = sessions.isEmpty ? null : sessions.first;
    final openIns = open == null
        ? null
        : ref.watch(instrumentProvider(open.instrumentId));

    final hasResult = latest != null && latestIns != null;
    final hasOpen = open != null && openIns != null;
    return MfCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.homeAssessmentSummary, style: context.type.section),
          const SizedBox(height: 12),
          if (hasResult) ...[
            MfPressable(
              onTap: () => openRecord(context, latest),
              semanticLabel: l.assessHistoryRowSemantic(
                latestIns.title,
                fmtDate(latest.completedAt),
                historyBadge(latestIns, latest.result),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const MfIconTile(Symbols.check_circle, tone: MfTone.neutral),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(latestIns.title, style: context.type.cardTitle),
                        Text(
                          recordMeta(latestIns, latest),
                          style: context.type.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  MfBadge(historyBadge(latestIns, latest.result)),
                ],
              ),
            ),
            if (latest.result.band != null) ...[
              const SizedBox(height: 12),
              ResultBand(band: latest.result.band!, showLabels: false),
            ],
          ],
          if (hasResult && hasOpen) ...[
            const SizedBox(height: 12),
            const MfDivider(),
            const SizedBox(height: 12),
          ],
          if (hasOpen)
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(openIns.title, style: context.type.cardTitle),
                      const SizedBox(height: 6),
                      MfProgressBar(
                        value: openIns.count == 0
                            ? 0
                            : (open.answeredCount / openIns.count).clamp(0, 1),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.homeAnswered(open.answeredCount, openIns.count),
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                MfButton.soft(
                  label: l.homeResume,
                  onPressed: () =>
                      context.go(Routes.questionnaire(open.instrumentId)),
                ),
              ],
            ),
          if (!hasResult && !hasOpen) ...[
            Text(l.assessNoResultsTitle, style: context.type.cardTitle),
            const SizedBox(height: 4),
            Text(
              l.assessNoResultsBody,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: MfButton.soft(
                label: l.assessStartCheck,
                onPressed: () => context.go(Routes.assess),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class SleepWeekCard extends ConsumerWidget {
  const SleepWeekCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final w = ref.watch(weekOverviewProvider);
    var top = 0;
    for (var i = 1; i < w.sleepWeek.length; i++) {
      if (w.sleepWeek[i] > w.sleepWeek[top]) top = i;
    }
    return MfCard(
      onTap: () => context.go(Routes.insightDetail('sleep')),
      semanticLabel: l.homeSleepThisWeek,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(l.homeSleep, style: context.type.section)),
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${w.averageSleep} ',
                      style: context.type.cardTitle.tabular,
                    ),
                    TextSpan(
                      text: l.homeAverage,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          MfBarChart(
            values: w.sleepWeek,
            highlight: w.hasSleep ? top : null,
            max: 8.2,
            semanticLabel: l.homeSleepChartLabel(w.averageSleep),
          ),
          const SizedBox(height: 12),
          Text(
            w.hasSleep ? l.homeSleepLongest(w.labels[top]) : l.homeSleepEmpty,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class SupportCard extends StatelessWidget {
  const SupportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.homeSupportTitle, style: context.type.section),
          const SizedBox(height: 8),
          Text(
            l.homeSupportBody,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton.secondary(
            label: l.homeFindProfessional,
            icon: Symbols.person_search,
            onPressed: () => context.go(Routes.care),
          ),
          const SizedBox(height: 12),
          const MfDivider(),
          const SizedBox(height: 12),
          MfPressable(
            onTap: () => context.push(Routes.crisis),
            pressScale: 1,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${l.homeNeedHelpNow} ',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(
                    text: l.homeContactEmergency(crisisLine),
                    style: TextStyle(color: c.tx2),
                  ),
                ],
              ),
              style: context.type.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
