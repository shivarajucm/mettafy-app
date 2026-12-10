import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/engage_api.dart';

/// Optional Home cards from `/engage/home`, shown in this order when they
/// apply: a milestone to celebrate, today's programme day, the weekly recap
/// and (after the first day) the welcome path. Each card puts [gap] above
/// itself, so nothing is left behind when none applies.
class EngageHomeCards extends ConsumerWidget {
  const EngageHomeCards({super.key, this.gap = 16, this.showWelcome = true});

  final double gap;

  /// False where the welcome path already leads Home.
  final bool showWelcome;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final e = ref.watch(engageHomeProvider).value ?? EngageHome.empty;
    final cards = <Widget>[
      if (e.milestone case final m?) MilestoneCard(milestone: m),
      if (e.programme case final p?) ProgrammeTodayCard(today: p),
      if (e.recap case final r?) WeeklyRecapCard(recap: r),
      if (showWelcome && e.welcome != null) WelcomePathCard(path: e.welcome!),
    ];
    if (cards.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final c in cards) ...[SizedBox(height: gap), c],
      ],
    );
  }
}

/// First week: six small steps, any order, any pace.
class WelcomePathCard extends StatelessWidget {
  const WelcomePathCard({super.key, required this.path, this.wide = false});

  final WelcomePath path;

  /// Desktop: the steps sit three to a row, so the card reads as a band.
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(path.title, style: context.type.h3),
                ),
              ),
              MfBadge(l.engageWelcomeDay(path.day, path.ofDays)),
            ],
          ),
          const SizedBox(height: 4),
          Text(path.note, style: context.type.bodySmall.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          if (wide)
            for (var r = 0; r < path.steps.length; r += 3)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (var i = r; i < r + 3; i++) ...[
                        if (i > r) const SizedBox(width: 12),
                        Expanded(
                          child: i < path.steps.length
                              ? MfCard(
                                  variant: MfCardVariant.soft,
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                    12,
                                    10,
                                    8,
                                    10,
                                  ),
                                  child: _step(context, path.steps[i]),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ],
                  ),
                ),
              )
          else
            for (final s in path.steps) _step(context, s),
          const SizedBox(height: 12),
          MfProgressBar(
            value: path.total == 0 ? 0 : path.done / path.total,
            label: l.engageWelcomeProgress(path.done, path.total),
          ),
        ],
      ),
    );
  }

  Widget _step(BuildContext context, WelcomeStep s) {
    final c = context.mf;
    return MfPressable(
      onTap: s.done ? null : () => context.push(s.route),
      pressScale: .99,
      semanticLabel: s.title,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: [
            MfCheckbox(value: s.done),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    s.title,
                    style: s.done
                        ? context.type.body.copyWith(color: c.tx2)
                        : context.type.body.w5,
                  ),
                  if (!s.done)
                    Text(
                      s.detail,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                ],
              ),
            ),
            if (!s.done) MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
          ],
        ),
      ),
    );
  }
}

/// Total effort, celebrated once. Never a streak.
class MilestoneCard extends ConsumerStatefulWidget {
  const MilestoneCard({super.key, required this.milestone});

  final MilestoneNote milestone;

  @override
  ConsumerState<MilestoneCard> createState() => _MilestoneCardState();
}

class _MilestoneCardState extends ConsumerState<MilestoneCard> {
  bool _closing = false;

  Future<void> _close() async {
    setState(() => _closing = true);
    try {
      await ref.read(engageApiProvider).milestoneSeen(widget.milestone.key);
    } catch (_) {
      // Shown again next time; nothing else depends on it.
    }
    ref.invalidate(engageHomeProvider);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final m = widget.milestone;
    return Semantics(
      liveRegion: true,
      child: MfCard(
        variant: MfCardVariant.soft,
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: c.slav, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: MfIcon(Symbols.auto_awesome, color: c.pri),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(m.title, style: context.type.section),
                  const SizedBox(height: 4),
                  Text(m.body, style: context.type.body.copyWith(color: c.tx2)),
                  const SizedBox(height: 12),
                  MfButton.secondary(
                    label: context.l10n.engageMilestoneThanks,
                    size: MfButtonSize.dense,
                    loading: _closing,
                    onPressed: _closing ? null : _close,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The last week in a few plain lines, Sunday to Tuesday.
class WeeklyRecapCard extends StatelessWidget {
  const WeeklyRecapCard({super.key, required this.recap});

  final WeeklyRecap recap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final fmt = localDate('d MMM');
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              MfIcon(Symbols.calendar_month, color: c.pri),
              const SizedBox(width: 8),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(recap.title, style: context.type.section),
                ),
              ),
              Text(
                '${fmt.format(recap.start)} – ${fmt.format(recap.end)}',
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          for (final line in recap.lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(line, style: context.type.body),
            ),
          const SizedBox(height: 4),
          Text(recap.note, style: context.type.caption.copyWith(color: c.tx2)),
          const SizedBox(height: 12),
          MfButton.ghost(
            label: context.l10n.engageRecapSee,
            trailingIcon: Symbols.arrow_forward,
            onPressed: () => context.go(Routes.insights),
          ),
        ],
      ),
    );
  }
}

/// The next day of the person's programme. Quiet once today's day is done.
class ProgrammeTodayCard extends StatelessWidget {
  const ProgrammeTodayCard({super.key, required this.today});

  final ProgrammeToday today;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      onTap: () => context.push(Routes.programme(today.programme)),
      semanticLabel: '${l.engageTodayInProgramme}: ${today.title}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.engageTodayInProgramme,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 4),
          Text(today.programmeTitle, style: context.type.section),
          const SizedBox(height: 12),
          MfProgressBar(
            value: (today.day - 1) / today.ofDays,
            label: today.label,
          ),
          const SizedBox(height: 12),
          Text(today.title, style: context.type.body.w5),
          const SizedBox(height: 2),
          Text(
            today.intro,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 12),
          MfButton(
            label: l.engageContinue,
            icon: Symbols.play_arrow,
            onPressed: () => context.push(Routes.programme(today.programme)),
          ),
        ],
      ),
    );
  }
}

/// Slim link to the programmes, for My Wellness.
class ProgrammesLink extends ConsumerWidget {
  const ProgrammesLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final active = (ref.watch(programmesProvider).value ?? const [])
        .where((p) => p.active)
        .firstOrNull;
    return MfCard(
      onTap: () => context.push(Routes.programmes),
      semanticLabel: l.engageProgrammes,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          MfProgressRing(
            value: active == null ? 0 : active.doneCount / active.days,
            size: 44,
            child: MfIcon(Symbols.route, size: 20, color: c.pri),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  active?.title ?? l.engageProgrammes,
                  style: context.type.cardTitle,
                ),
                Text(
                  active == null
                      ? l.engageProgrammesExploreBody
                      : l.engageProgress(active.doneCount, active.days),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, color: c.tx2),
        ],
      ),
    );
  }
}
