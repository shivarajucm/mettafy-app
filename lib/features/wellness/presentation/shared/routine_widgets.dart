import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/i18n/i18n.dart';
import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/routine_repository.dart';
import '../../data/wellness_catalog.dart';
import 'wellness_cards.dart';

const _swapDuration = Duration(milliseconds: 240);

/// Ring, "2 of 5 done", minutes left, and the minimum-effort day switch.
class RoutineProgressCard extends ConsumerWidget {
  const RoutineProgressCard({super.key, this.padding = 20});
  final double padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final items = ref.watch(todayRoutineProvider);
    final done = items.where((r) => r.done).length;
    final left = ref.watch(routineMinutesLeftProvider);
    final minimum = ref.watch(minimumDayProvider);
    final total = items.length;
    final l = context.l10n;
    final doneLabel = l.wellDoneOf(done, total);
    final allDone = total > 0 && items.every((r) => r.done || r.skipped);

    return MfCard(
      padding: EdgeInsets.all(padding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              MfProgressRing(
                value: total == 0 ? 0 : done / total,
                size: 64,
                label: doneLabel,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(doneLabel, style: context.type.section),
                    Text(
                      allDone
                          ? l.wellAllDoneToday
                          : left > 0
                          ? l.wellMinLeftToday(left)
                          : l.wellNothingElsePlanned,
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const MfDivider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.wellMinimumDay, style: context.type.cardTitle),
                    Text(
                      l.wellMinimumDayDesc,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              MfToggle(
                value: minimum,
                label: l.wellMinimumDay,
                onChanged: (v) {
                  ref.read(todayRoutineProvider.notifier).setMinimumDay(v);
                  showMfToast(
                    context,
                    v ? l.wellMinimumDayOn : l.wellMinimumDayOff,
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// One slot of the phone routine: eyebrow + card row (checkbox, title, more).
class RoutineSlotTile extends ConsumerWidget {
  const RoutineSlotTile({
    super.key,
    required this.item,
    required this.index,
    this.onEditAll,
  });
  final RoutineItem item;
  final int index;
  final VoidCallback? onEditAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            item.slot.label.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: context.motion(_swapDuration),
          switchInCurve: MfMotion.standard,
          switchOutCurve: MfMotion.standard,
          child: KeyedSubtree(
            key: ValueKey(item.activity.id),
            child: MfCard(
              padding: const EdgeInsetsDirectional.only(end: 4),
              child: RoutineItemRow(
                item: item,
                index: index,
                onEditAll: onEditAll,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Checkbox · title and meta (opens detail) · "Replace or skip".
class RoutineItemRow extends ConsumerWidget {
  const RoutineItemRow({
    super.key,
    required this.item,
    required this.index,
    this.showReason = false,
    this.showStart = false,
    this.onEditAll,
  });

  final RoutineItem item;
  final int index;
  final bool showReason;
  final bool showStart;
  final VoidCallback? onEditAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final a = item.activity;
    final l = context.l10n;
    final meta = [
      l.wellMinutesShort(a.minutes),
      a.category.label,
      if (a.chairFriendly)
        l.wellMetaChairOption
      else if (a.formats.length == 1 && a.formats.first == ActivityFormat.audio)
        l.wellMetaAudio,
    ].join(' · ');
    final muted = item.done || item.skipped;

    return Row(
      children: [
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
        Expanded(
          child: MfPressable(
            onTap: () => context.push(Routes.activity(a.id)),
            pressScale: .99,
            semanticLabel: item.skipped
                ? l.wellItemSemanticSkipped(a.title, meta)
                : l.wellItemSemantic(a.title, meta),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: context.motion(_swapDuration),
                    style: context.type.cardTitle.copyWith(
                      color: muted ? c.tx2 : c.tx,
                    ),
                    child: Text(a.title),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.skipped ? l.wellSkippedTomorrowFresh : meta,
                    style: context.type.caption.copyWith(color: c.tx2),
                  ),
                  if (showReason && a.reason != null && !muted) ...[
                    const SizedBox(height: 4),
                    Text(
                      a.reason!,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (item.skipped)
          MfButton.ghost(
            label: l.wellUndo,
            size: MfButtonSize.dense,
            semanticLabel: l.wellUndoSkip(a.title),
            onPressed: () =>
                ref.read(todayRoutineProvider.notifier).unskip(index),
          )
        else if (showStart && !item.done)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 4),
            child: MfButton.soft(
              label: l.wellStart,
              icon: Symbols.play_arrow,
              size: MfButtonSize.dense,
              semanticLabel: l.wellStartNamed(a.title),
              onPressed: () => startActivity(context, a),
            ),
          ),
        MfIconButton(
          icon: Symbols.more_horiz,
          label: l.wellReplaceOrSkip,
          color: c.tx2,
          onPressed: () =>
              showRoutineSwapSheet(context, ref, index, onEditAll: onEditAll),
        ),
      ],
    );
  }
}

String _lowerFirst(String s) =>
    s.isEmpty ? s : '${s[0].toLowerCase()}${s.substring(1)}';

String _swapWhy(Activity alt, Activity current) {
  final m = l10n.wellMinutesShort(alt.minutes);
  if (alt.formats.length == 1 && alt.formats.first == ActivityFormat.audio) {
    return '$m · ${l10n.wellSwapAudioOnly}';
  }
  if (alt.eyesOpen && !current.eyesOpen) {
    return '$m · ${l10n.wellMetaEyesOpen}';
  }
  if (alt.chairFriendly) return '$m · ${l10n.wellMetaChairOption}';
  return '$m · ${l10n.wellSwapSimilar}';
}

/// MOB / Wellness / Replace or Skip — swap for a similar option, or skip
/// without anything to break.
Future<void> showRoutineSwapSheet(
  BuildContext context,
  WidgetRef ref,
  int index, {
  VoidCallback? onEditAll,
}) {
  final items = ref.read(todayRoutineProvider);
  if (index >= items.length) return Future.value();
  final item = items[index];
  final a = item.activity;
  final alts = ref.read(alternativesProvider(a.id)).take(2).toList();
  final c = context.mf;
  final l = context.l10n;

  return showMfSheet<void>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Semantics(header: true, child: Text(a.title, style: ctx.type.section)),
        const SizedBox(height: 4),
        Text(
          l.wellSwapSheetIntro(item.slot.label, a.minutes),
          style: ctx.type.bodySmall.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 12),
        for (final alt in alts) ...[
          MfOption(
            label: l.wellSwapFor(_lowerFirst(alt.title)),
            description: _swapWhy(alt, a),
            mark: MfOptionMark.none,
            leading: MfIconTile(
              alt.formats.length == 1 &&
                      alt.formats.first == ActivityFormat.audio
                  ? Symbols.headphones
                  : Symbols.swap_horiz,
              size: MfTileSize.small,
            ),
            onTap: () {
              ref.read(todayRoutineProvider.notifier).swap(index, alt);
              Navigator.pop(ctx);
              showMfToast(context, l.wellSwappedFor(_lowerFirst(alt.title)));
            },
          ),
          const SizedBox(height: 8),
        ],
        MfOption(
          label: l.wellSkipForToday,
          description: l.wellSkipForTodayDesc,
          mark: MfOptionMark.none,
          leading: const MfIconTile(
            Symbols.skip_next,
            size: MfTileSize.small,
            tone: MfTone.neutral,
          ),
          onTap: () {
            ref.read(todayRoutineProvider.notifier).skip(index);
            Navigator.pop(ctx);
            showMfToast(
              context,
              l.wellSkippedToast,
              action: l.wellUndo,
              onAction: () =>
                  ref.read(todayRoutineProvider.notifier).unskip(index),
            );
          },
        ),
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.wellEditWholeRoutine,
          expand: true,
          onPressed: () {
            Navigator.pop(ctx);
            if (onEditAll != null) {
              onEditAll();
            } else {
              context.go(Routes.routine);
            }
          },
        ),
      ],
    ),
  );
}

/// Edit mode: choose an activity for a slot (or leave it empty).
Future<void> showSlotPicker(
  BuildContext context,
  WidgetRef ref,
  RoutineSlot slot,
) {
  final current = ref
      .read(todayRoutineProvider)
      .where((r) => r.slot == slot)
      .map((r) => r.activity.id)
      .firstOrNull;
  final l = context.l10n;
  return showMfSheet<void>(
    context,
    title: l.wellChooseFor(slot.label.toLowerCase()),
    scrollable: true,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          _slotIntent(slot),
          style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
        ),
        const SizedBox(height: 12),
        Consumer(
          builder: (ctx, ref, _) {
            final async = ref.watch(slotChoicesProvider(slot));
            final choices = async.value;
            if (choices == null) {
              return async.hasError
                  ? MfErrorBanner(
                      title: l.wellLoadOptionsFailed,
                      body: async.error is ApiException
                          ? (async.error! as ApiException).message
                          : l.wellCheckConnection,
                      onRetry: () => ref.invalidate(slotChoicesProvider(slot)),
                    )
                  : const Column(
                      children: [
                        MfSkeletonCard(),
                        SizedBox(height: 8),
                        MfSkeletonCard(),
                      ],
                    );
            }
            if (choices.isEmpty) {
              return MfEmptyState(
                icon: Symbols.event_available,
                title: l.wellNothingSuitsSlot,
                body: l.wellLeavingFreeFine,
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final a in choices) ...[
                  MfOption(
                    label: a.title,
                    description: wellnessMeta(a),
                    selected: a.id == current,
                    mark: MfOptionMark.radio,
                    leading: ActivityThumb(a, size: 40, radius: 12),
                    onTap: () {
                      ref.read(todayRoutineProvider.notifier).setSlot(slot, a);
                      Navigator.pop(ctx);
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              ],
            );
          },
        ),
        if (current != null)
          MfButton.ghost(
            label: l.wellLeaveSlotFree(slot.label.toLowerCase()),
            expand: true,
            onPressed: () {
              ref.read(todayRoutineProvider.notifier).setSlot(slot, null);
              Navigator.pop(ctx);
            },
          ),
      ],
    ),
  );
}

String _slotIntent(RoutineSlot s) => switch (s) {
  RoutineSlot.morning => l10n.wellSlotIntentMorning,
  RoutineSlot.midday => l10n.wellSlotIntentMidday,
  RoutineSlot.afternoon => l10n.wellSlotIntentAfternoon,
  RoutineSlot.evening => l10n.wellSlotIntentEvening,
  RoutineSlot.beforeSleep => l10n.wellSlotIntentBeforeSleep,
};

/// Edit-mode row for a slot: shows what is planned with "Change", or an
/// "Add" button when the slot is free.
class RoutineEditSlot extends ConsumerWidget {
  const RoutineEditSlot({super.key, required this.slot});
  final RoutineSlot slot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final item = ref
        .watch(todayRoutineProvider)
        .where((r) => r.slot == slot)
        .firstOrNull;
    final l = context.l10n;
    final name = slot.label.toLowerCase();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            slot.label.toUpperCase(),
            style: context.type.eyebrow.copyWith(color: c.tx2),
          ),
        ),
        const SizedBox(height: 8),
        if (item == null)
          MfOption(
            label: l.wellAddSomethingFor(name),
            description: l.wellFreeSlotFine,
            mark: MfOptionMark.none,
            leading: const MfIconTile(
              Symbols.add,
              size: MfTileSize.small,
              tone: MfTone.neutral,
            ),
            onTap: () => showSlotPicker(context, ref, slot),
          )
        else
          MfCard(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 4, 8),
            child: Row(
              children: [
                ActivityThumb(item.activity, size: 40, radius: 12),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.activity.title, style: context.type.cardTitle),
                      Text(
                        l.wellEyebrow(
                          l.wellMinutesShort(item.activity.minutes),
                          item.activity.category.label,
                        ),
                        style: context.type.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                MfButton.ghost(
                  label: l.wellChange,
                  size: MfButtonSize.dense,
                  semanticLabel: l.wellChangeSlotActivity(name),
                  onPressed: () => showSlotPicker(context, ref, slot),
                ),
                MfIconButton(
                  icon: Symbols.close,
                  label: l.wellRemoveFromSlot(name),
                  color: c.tx2,
                  onPressed: () {
                    ref.read(todayRoutineProvider.notifier).setSlot(slot, null);
                    showMfToast(context, l.wellSlotNowFree(slot.label));
                  },
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Shown while minimum-effort day is on.
class MinimumDayBanner extends StatelessWidget {
  const MinimumDayBanner({super.key});

  @override
  Widget build(BuildContext context) => MfBanner(
    icon: Symbols.spa,
    tone: MfTone.primary,
    title: context.l10n.wellLighterDay,
    body: context.l10n.wellLighterDayBody,
  );
}

/// Shown when everything is done or skipped.
class AllDoneCard extends StatelessWidget {
  const AllDoneCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: context.wellGradient,
        borderRadius: BorderRadius.circular(MfRadius.card),
        border: Border.all(color: c.bd),
      ),
      child: Row(
        children: [
          const MfIconTile(Symbols.task_alt, tone: MfTone.ok),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l10n.wellTodayDone, style: context.type.section),
                Text(
                  context.l10n.wellRestIsPlan,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Where the plan comes from, and the no-penalty promise.
class HowPlanWorksCard extends StatelessWidget {
  const HowPlanWorksCard({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    Widget line(IconData i, String t) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(i, size: 20, color: c.pri),
          const SizedBox(width: 12),
          Expanded(child: Text(t, style: context.type.bodySmall)),
        ],
      ),
    );
    return MfCard(
      variant: MfCardVariant.soft,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(l.wellHowPlanned, style: context.type.section),
          ),
          line(Symbols.flag, l.wellHowPlannedGoals),
          line(Symbols.schedule, l.wellHowPlannedTime),
          line(Symbols.thumb_up, l.wellHowPlannedRatings),
          line(Symbols.event_available, l.wellHowPlannedNoStreak),
        ],
      ),
    );
  }
}
