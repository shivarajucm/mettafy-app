import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/wellness_catalog.dart';
import '../../data/wellness_state.dart';
import 'wellness_cards.dart';
import 'wellness_states.dart';
import '../../data/wellness_api.dart';

/// Rise entrance, except during wind-down when nothing should move.
class QuietRise extends ConsumerWidget {
  const QuietRise({super.key, required this.child, this.index = 0});
  final Widget child;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      ref.watch(windDownActiveProvider)
      ? child
      : MfRise(index: index, child: child);
}

/// Dims the page 20 % over 2 s once wind-down starts (instant under
/// reduced motion). Purely visual; never blocks touches.
class WindDownDimmer extends ConsumerWidget {
  const WindDownDimmer({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final on = ref.watch(windDownActiveProvider);
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedContainer(
              duration: context.reduceMotion
                  ? Duration.zero
                  : const Duration(seconds: 2),
              curve: MfMotion.standard,
              color: MfColors.midnight.withValues(alpha: on ? .2 : 0),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Tonight" hero (.art.g-sleep). Static art: the sleep room stays still.
class WindDownHero extends ConsumerWidget {
  const WindDownHero({super.key, this.wide = false});
  final bool wide;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final plan = ref.watch(windDownPlanProvider);
    final on = ref.watch(windDownActiveProvider);
    final soft = Colors.white.withValues(alpha: .88);
    final l = context.l10n;
    return MfArtPanel(
      art: MfArt.sleep,
      image: bannerImage(ref, 'hero-sleep'),
      imageShade: .1,
      imageScrim: MfImageScrim.left,
      radius: 24,
      animate: false,
      padding: EdgeInsets.all(wide ? 32 : 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            (on ? l.wellTonightWindDownOn : l.wellTonight).toUpperCase(),
            style: context.type.eyebrow.copyWith(color: soft),
          ),
          const SizedBox(height: 8),
          Semantics(
            header: true,
            liveRegion: true,
            child: Text(
              on ? l.wellTakeItSlowly : l.wellWindDownStartsAt(plan.start),
              style: (wide ? context.type.h2 : context.type.h3).copyWith(
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            on
                ? l.wellWindDownOnBody
                : l.wellWindDownPlanBody(plan.minutes, plan.lightsOut),
            style: context.type.bodySmall.copyWith(color: soft),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (on) ...[
                MfButton(
                  label: l.wellBeginBodyScan,
                  icon: Symbols.play_arrow,
                  variant: MfButtonVariant.onImage,
                  onPressed: () => context.push(Routes.player(bodyScanId)),
                ),
                MfButton(
                  label: l.wellEndWindDown,
                  variant: MfButtonVariant.glass,
                  onPressed: () =>
                      ref.read(windDownActiveProvider.notifier).set(false),
                ),
              ] else
                MfButton(
                  label: l.wellStartWindDownNow,
                  variant: MfButtonVariant.onImage,
                  onPressed: () =>
                      ref.read(windDownActiveProvider.notifier).set(true),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Three small steps; tapping a row ticks it.
class WindDownChecklistCard extends ConsumerWidget {
  const WindDownChecklistCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final plan = ref.watch(windDownPlanProvider);
    final steps = plan.steps;
    final checks = plan.checks;
    return MfCard(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(
              context.l10n.wellWindDownChecklist,
              style: context.type.section,
            ),
          ),
          const SizedBox(height: 8),
          for (var i = 0; i < steps.length; i++)
            Semantics(
              checked: checks[i],
              child: MfPressable(
                onTap: () => ref.read(windDownProvider.notifier).toggleCheck(i),
                pressScale: 1,
                semanticLabel: steps[i],
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 44),
                  child: Row(
                    children: [
                      MfCheckbox(value: checks[i]),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          steps[i],
                          style: context.type.body.copyWith(
                            color: checks[i] ? c.tx2 : c.tx,
                          ),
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

/// "How did you sleep?" with the week's bars from the person's check-ins.
class SleepCheckCard extends ConsumerWidget {
  const SleepCheckCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final rating = ref.watch(sleepRatingProvider);
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    context.l10n.wellHowDidYouSleep,
                    style: context.type.section,
                  ),
                ),
              ),
              Text(
                context.l10n.wellLastNight,
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              for (var i = 0; i < sleepRatings.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: MfChip(
                    label: sleepRatingLabel(sleepRatings[i]),
                    selected: rating == sleepRatings[i],
                    onTap: () => ref
                        .read(sleepRatingProvider.notifier)
                        .set(sleepRatings[i]),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          _SleepWeek(animate: !ref.watch(windDownActiveProvider)),
        ],
      ),
    );
  }
}

/// Hours slept on each of the last seven nights, from the person's own
/// ratings (labelled by the morning after).
class _SleepWeek extends ConsumerWidget {
  const _SleepWeek({required this.animate});
  final bool animate;

  static String _hm(double h) {
    final mins = (h * 60).round();
    return l10n.wellHoursMinutes(
      mins ~/ 60,
      (mins % 60).toString().padLeft(2, '0'),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final async = ref.watch(sleepNightsProvider);
    final nights = async.value;
    if (nights == null) {
      if (async.hasError) {
        return MfErrorBanner(
          title: context.l10n.wellLoadSleepWeekFailed,
          onRetry: () => ref.invalidate(sleepNightsProvider),
        );
      }
      return const MfSkeleton(height: 72);
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final hours = <DateTime, double>{
      for (final n in nights)
        if (n.hours != null) n.night: n.hours!,
    };
    final mornings = [
      for (var i = 6; i >= 0; i--) today.subtract(Duration(days: i)),
    ];
    final values = [
      for (final d in mornings)
        hours[d.subtract(const Duration(days: 1))] ?? 0.0,
    ];
    final known = values.where((v) => v > 0).toList();
    if (known.isEmpty) {
      return Text(
        context.l10n.wellRateFewNights,
        style: context.type.caption.copyWith(color: c.tx2),
      );
    }
    final avg = known.reduce((a, b) => a + b) / known.length;
    final lo = known.reduce((a, b) => a < b ? a : b);
    final hi = known.reduce((a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfBarChart(
          // Nothing moves while wind-down is on.
          animate: animate,
          values: values,
          labels: [for (final d in mornings) DateFormat('E').format(d)],
          highlight: 6,
          height: 72,
          max: (hi + 0.6).clamp(8.2, 16.0),
          semanticLabel: context.l10n.wellSleepWeekSemantic(_hm(lo), _hm(hi)),
        ),
        const SizedBox(height: 12),
        Text(
          context.l10n.wellSleepAverage(_hm(avg)),
          style: context.type.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}

/// A short list of practices with a section title.
class PracticeListCard extends StatelessWidget {
  const PracticeListCard({
    super.key,
    required this.title,
    required this.items,
    this.subtitle,
  });

  final String title;
  final String? subtitle;
  final List<Activity> items;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfCard(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: context.type.section),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(
              subtitle!,
              style: context.type.bodySmall.copyWith(color: c.tx2),
            ),
          ],
          const SizedBox(height: 4),
          if (items.isEmpty) ...[
            const SizedBox(height: 8),
            const CatalogLoadState(),
            const SizedBox(height: 12),
          ],
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const MfDivider(),
            MfListRow(
              title: items[i].title,
              subtitle: wellnessMeta(items[i]),
              leading: ActivityThumb(items[i], size: 40, radius: 12),
              onTap: () => context.push(Routes.activity(items[i].id)),
            ),
          ],
        ],
      ),
    );
  }
}

/// Reading card (.card.hov): "Why a steady bedtime helps".
class SteadyBedtimeCard extends ConsumerWidget {
  const SteadyBedtimeCard({super.key});

  static const _id = 'steady-bedtime';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(catalogActivityProvider(_id));
    final l = context.l10n;
    final title = a?.title ?? l.wellSteadyBedtimeFallback;
    final minutes = a?.minutes ?? 3;
    return MfCard(
      onTap: () => context.push(Routes.activity(_id)),
      semanticLabel: l.wellItemSemantic(title, l.wellMinRead(minutes)),
      child: Row(
        children: [
          const MfIconTile(Symbols.menu_book),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.type.cardTitle),
                Text(
                  l.wellMinRead(minutes),
                  style: context.type.caption.copyWith(color: context.mf.tx2),
                ),
              ],
            ),
          ),
          MfIcon(Symbols.chevron_right, color: context.mf.tx2),
        ],
      ),
    );
  }
}

/// Sleep support never promises a cure; persistent problems deserve care.
class SleepCareNote extends StatelessWidget {
  const SleepCareNote({super.key});

  @override
  Widget build(BuildContext context) => MfBanner(
    icon: Symbols.info,
    tone: MfTone.neutral,
    title: context.l10n.wellPoorSleepTitle,
    body: context.l10n.wellPoorSleepBody,
    action: MfButton.ghost(
      label: context.l10n.wellFindHelp,
      size: MfButtonSize.dense,
      onPressed: () => context.go(Routes.care),
    ),
  );
}

/// Sleep settings: when wind-down starts.
Future<void> showSleepSettingsSheet(BuildContext context) {
  const options = [('21:45', '22:15'), ('22:15', '22:45'), ('22:45', '23:15')];
  return showMfSheet<void>(
    context,
    title: context.l10n.wellWindDownTime,
    builder: (ctx) => Consumer(
      builder: (ctx, ref, _) {
        final plan = ref.watch(windDownPlanProvider);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              ctx.l10n.wellWindDownReminder,
              style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
            ),
            const SizedBox(height: 12),
            for (final (start, lightsOut) in options) ...[
              Builder(
                builder: (_) {
                  final o = plan.copyWith(
                    startHm: start,
                    lightsOutHm: lightsOut,
                  );
                  return MfOption(
                    label: ctx.l10n.wellStartAt(o.start),
                    description: ctx.l10n.wellLightsOutAt(o.lightsOut),
                    mark: MfOptionMark.radio,
                    selected: plan.startHm == start,
                    onTap: () {
                      ref
                          .read(windDownProvider.notifier)
                          .setTimes(start, lightsOut);
                      Navigator.pop(ctx);
                    },
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ],
        );
      },
    ),
  );
}
