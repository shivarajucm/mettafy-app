import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../../../engage/presentation/shared/engage_cards.dart';
import '../shared/home_cards.dart';
import '../shared/setup_card.dart';
import '../shared/home_state_picker.dart';
import '../../../engage/presentation/shared/engage_cards.dart'
    show MilestoneCard, ProgrammeTodayCard, WeeklyRecapCard, WelcomePathCard;
import '../shared/daily_moment.dart';
import '../shared/come_back_cards.dart';
import '../../../engage/data/engage_api.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/flags/build_flags.dart';

/// WEB / Home — the phone's daily moment, unfolded so nothing stands alone
/// at full width unless it is designed as a band:
///
/// 1. sky + greeting, with "How are you right now?" beside it
/// 2. bands: "Make Mettafy yours" and the first-week path, steps side by side
/// 3. tiles for what needs attention (a result, a milestone, today's
///    programme day, the weekly recap), topped up with today's thought, the
///    note and your sky so every row is complete
/// 4. daily activity plan (today's moment first) | AI companion
/// 5. your week | pattern taking shape
/// 6. (when nothing needs attention) your sky | thought | note
/// 7. latest check, sleep, next appointment (or support)
///
/// Cards in a row share one height.
class HomeWeb extends ConsumerWidget {
  const HomeWeb({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final lead = ref.watch(homeLeadProvider);
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;
    const gap = 24.0;
    final e = ref.watch(engageHomeProvider).value ?? EngageHome.empty;

    final header = HomeSkyHeader(
      wide: true,
      greeting: homeGreeting(ref),
      onGreetingLongPress: designPreviews
          ? () => showHomeStatePicker(context, ref)
          : null,
      side: const MoodCheckCard(),
    );

    // Full-width bands, each designed wide.
    final bands = <Widget>[
      if (setupCardShows(ref)) const SetupCard(wide: true),
      if (e.welcome case final w?)
        WelcomePathCard(path: w, wide: true)
      else if (lead == HomeLead.newUser)
        const HomeLeadCard(lead: HomeLead.newUser),
    ];

    // Short cards that need attention today, most important first.
    final attention = <Widget>[
      if (lead != HomeLead.returning && lead != HomeLead.newUser)
        HomeLeadCard(lead: lead),
      if (e.milestone case final m?) MilestoneCard(milestone: m),
      if (e.programme case final p?) ProgrammeTodayCard(today: p),
      if (e.recap case final r?) WeeklyRecapCard(recap: r),
    ];

    final fillers = <Widget>[
      const ThoughtCard(),
      if (noteShows(ref)) const TomorrowNoteCard(),
      if (e.sky != null) const YourSkyCard(height: 120),
    ];

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        child: LayoutBuilder(
          builder: (context, box) {
            final narrow = box.maxWidth < 900;

            /// Cards side by side at one height; stacked when narrow.
            Widget row(List<(int, Widget)> cells) {
              if (narrow || cells.length == 1) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < cells.length; i++) ...[
                      if (i > 0) const SizedBox(height: gap),
                      cells[i].$2,
                    ],
                  ],
                );
              }
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < cells.length; i++) ...[
                      if (i > 0) const SizedBox(width: gap),
                      Expanded(flex: cells[i].$1, child: cells[i].$2),
                    ],
                  ],
                ),
              );
            }

            /// Tiles three to a row; never one left alone on a row.
            List<Widget> tiles(List<Widget> ws) {
              final sizes = <int>[];
              var left = ws.length;
              while (left > 0) {
                if (left == 4) {
                  sizes.addAll([2, 2]);
                  break;
                }
                final n = left >= 3 ? 3 : left;
                sizes.add(n);
                left -= n;
              }
              final rows = <Widget>[];
              var at = 0;
              for (final n in sizes) {
                rows.add(row([for (final w in ws.sublist(at, at + n)) (1, w)]));
                at += n;
              }
              return rows;
            }

            final topTiles = attention.isEmpty
                ? <Widget>[]
                : tiles([...attention, ...fillers]);
            final showPattern = patternShows(ref);
            final asksRhythm = rhythmAsks(ref);

            final sections = <Widget>[
              header,
              const LowMoodSupportStrip(),
              ...bands,
              ...topTiles,
              row([
                (
                  7,
                  TodayRoutineCard(
                    web: true,
                    featured: true,
                    // Beside the times question the column is full, so
                    // tomorrow's day closes the plan instead.
                    footer: asksRhythm
                        ? const TomorrowProgrammeCard(gap: 16)
                        : null,
                  ),
                ),
                (
                  5,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Expanded(child: CompanionPromptCard()),
                      const RhythmCard(gap: gap),
                      if (!asksRhythm) const TomorrowProgrammeCard(gap: gap),
                    ],
                  ),
                ),
              ]),
              row([
                (8, WeekHeroCard(wide: true, stacked: narrow)),
                if (showPattern) (4, const PatternCard()),
              ]),
              if (attention.isEmpty)
                row([
                  if (e.sky != null) (6, const YourSkyCard(height: 150)),
                  (3, const ThoughtCard()),
                  if (noteShows(ref)) (3, const TomorrowNoteCard()),
                ]),
              row([
                (1, const AssessmentSummaryCard()),
                (1, const SleepWeekCard()),
                (
                  1,
                  lead == HomeLead.appointment
                      ? const SupportCard()
                      : const UpcomingAppointmentCard(),
                ),
              ]),
            ];

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < sections.length; i++) ...[
                  // The support strip and setup band carry their own space.
                  if (i > 0 &&
                      sections[i] is! LowMoodSupportStrip &&
                      sections[i] is! SetupCard)
                    const SizedBox(height: gap),
                  MfRise(index: i.clamp(0, 6), child: sections[i]),
                ],
                SizedBox(height: pad),
                Center(
                  child: Text(
                    l.homeNotDiagnoseFooter,
                    style: context.type.caption.copyWith(color: c.tx3),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
