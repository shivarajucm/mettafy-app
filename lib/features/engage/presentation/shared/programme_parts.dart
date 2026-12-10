import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../../billing/presentation/pro_benefits.dart';
import '../../data/engage_api.dart';

/// One programme in the list.
class ProgrammeTile extends StatelessWidget {
  const ProgrammeTile({super.key, required this.p});

  final Programme p;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      onTap: () => context.push(Routes.programme(p.id)),
      semanticLabel: p.title,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (p.why == ProgrammeWhy.check)
                MfBadge(l.engageWhyCheck, tone: MfTone.primary),
              if (p.why == ProgrammeWhy.goal)
                MfBadge(l.engageWhyGoal, tone: MfTone.cyan),
              if (p.locked) const ProBadge(),
              if (p.draft) MfBadge(l.engageDraft, tone: MfTone.warn),
            ],
          ),
          if (p.why != null || p.draft || p.locked) const SizedBox(height: 12),
          Text(p.title, style: context.type.section),
          const SizedBox(height: 4),
          Text(
            l.engageProgrammeMeta(p.days, p.minutesADay),
            style: context.type.caption.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 8),
          Text(p.summary, style: context.type.body.copyWith(color: c.tx2)),
          if (p.locked && !p.active) ...[
            const SizedBox(height: 8),
            Text(
              l.billProgrammeFreePreview,
              style: context.type.caption.copyWith(color: c.pri),
            ),
          ],
          if (p.active) ...[
            const SizedBox(height: 12),
            MfProgressBar(
              value: p.doneCount / p.days,
              label: l.engageProgress(p.doneCount, p.days),
            ),
          ],
        ],
      ),
    );
  }
}

/// The list: intro, then each programme (the one in progress first).
class ProgrammeListBody extends ConsumerWidget {
  const ProgrammeListBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final c = context.mf;
    final async = ref.watch(programmesProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l.engageProgrammesIntro,
          style: context.type.body.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 16),
        ...async.when(
          loading: () => [const MfSkeletonCard(), const SizedBox(height: 16)],
          error: (e, _) => [
            MfEmptyState(
              icon: Symbols.cloud_off,
              title: l.commonLoadFailedTitle,
              body: l.commonLoadFailedBody,
              action: l.commonRetry,
              onAction: () => ref.invalidate(programmesProvider),
            ),
          ],
          data: (items) => items.isEmpty
              ? [
                  MfEmptyState(
                    icon: Symbols.route,
                    title: l.engageNoProgrammes,
                    body: l.engageNoProgrammesBody,
                  ),
                ]
              : [
                  for (final p in items) ...[
                    ProgrammeTile(p: p),
                    const SizedBox(height: 16),
                  ],
                ],
        ),
      ],
    );
  }
}

/// One programme: summary, actions and its days. Days open one after
/// another; a day waits until the person is ready.
class ProgrammeDetailBody extends ConsumerStatefulWidget {
  const ProgrammeDetailBody({super.key, required this.id});

  final String id;

  @override
  ConsumerState<ProgrammeDetailBody> createState() =>
      _ProgrammeDetailBodyState();
}

class _ProgrammeDetailBodyState extends ConsumerState<ProgrammeDetailBody> {
  bool _busy = false;

  void _refresh() {
    ref.invalidate(programmeProvider(widget.id));
    ref.invalidate(programmesProvider);
    ref.invalidate(engageHomeProvider);
  }

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
      _refresh();
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message, icon: Symbols.error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _start(Programme p) async {
    final l = context.l10n;
    final current = (ref.read(programmesProvider).value ?? const [])
        .where((x) => x.active && x.id != p.id)
        .firstOrNull;
    if (current != null) {
      final ok = await showMfConfirm(
        context,
        title: l.engageSwitchTitle(p.title),
        body: l.engageSwitchBody(current.title),
        confirm: l.engageSwitchYes,
      );
      if (ok != true) return;
    }
    await _run(() => ref.read(engageApiProvider).start(p.id));
  }

  Future<void> _leave(Programme p) async {
    final l = context.l10n;
    final ok = await showMfConfirm(
      context,
      title: l.engageLeaveTitle(p.title),
      body: l.engageLeaveBody,
      confirm: l.engageLeaveYes,
      cancel: l.commonCancel,
    );
    if (ok == true) await _run(() => ref.read(engageApiProvider).leave(p.id));
  }

  Future<void> _done(Programme p, int day) async {
    final l = context.l10n;
    await _run(() => ref.read(engageApiProvider).dayDone(p.id, day));
    if (mounted) showMfToast(context, l.engageDayDone(day));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final async = ref.watch(programmeProvider(widget.id));
    return async.when(
      loading: () => const MfSkeletonCard(),
      error: (e, _) => MfEmptyState(
        icon: Symbols.cloud_off,
        title: l.commonLoadFailedTitle,
        body: l.commonLoadFailedBody,
        action: l.commonRetry,
        onAction: _refresh,
      ),
      data: (p) => _body(context, p),
    );
  }

  Widget _body(BuildContext context, Programme p) {
    final c = context.mf;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (p.draft) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfBadge(l.engageDraft, tone: MfTone.warn),
          ),
          const SizedBox(height: 12),
        ],
        Text(
          l.engageProgrammeMeta(p.days, p.minutesADay),
          style: context.type.caption.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 8),
        Text(p.summary, style: context.type.body),
        const SizedBox(height: 16),
        if (p.waitingForPro) ...[
          _ProContinueCard(
            onTap: () => showProSheet(context, ProFeature.programmes),
          ),
          const SizedBox(height: 16),
        ] else if (p.locked) ...[
          _ProPreviewNote(
            onTap: () => showProSheet(context, ProFeature.programmes),
          ),
          const SizedBox(height: 16),
        ],
        if (p.active)
          MfProgressBar(
            value: p.doneCount / p.days,
            label: l.engageProgress(p.doneCount, p.days),
          )
        else if (p.finished)
          Text(l.engageFinished, style: context.type.body.w5)
        else
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton(
              label: l.engageStart,
              icon: Symbols.play_arrow,
              loading: _busy,
              onPressed: _busy ? null : () => _start(p),
            ),
          ),
        if (p.finished) ...[
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton.secondary(
              label: l.engageStartAgain,
              onPressed: _busy ? null : () => _start(p),
            ),
          ),
        ],
        const SizedBox(height: 24),
        for (final d in p.dayList) ...[
          _DayCard(
            d: d,
            active: p.active,
            isNext: p.active && d.day == p.nextDay && !d.proLocked,
            busy: _busy,
            onDone: () => _done(p, d.day),
            onPro: () => showProSheet(context, ProFeature.programmes),
          ),
          const SizedBox(height: 12),
        ],
        if (p.active) ...[
          const SizedBox(height: 12),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: MfButton.ghost(
              label: l.engageLeave,
              onPressed: _busy ? null : () => _leave(p),
            ),
          ),
        ],
      ],
    );
  }
}

class _DayCard extends StatelessWidget {
  const _DayCard({
    required this.d,
    required this.active,
    required this.isNext,
    required this.busy,
    required this.onDone,
    required this.onPro,
  });

  final ProgrammeDay d;
  final bool active, isNext, busy;
  final VoidCallback onDone, onPro;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final pro = d.proLocked;
    final locked = pro || (active && !d.open);
    return MfCard(
      variant: isNext ? MfCardVariant.normal : MfCardVariant.outline,
      padding: const EdgeInsets.all(16),
      onTap: pro ? onPro : null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (d.done)
                MfIcon(Symbols.check_circle, color: c.ok, size: 20)
              else if (pro)
                MfIcon(Symbols.workspace_premium, color: c.pri, size: 20)
              else if (locked)
                MfIcon(Symbols.lock, color: c.tx3, size: 20)
              else
                MfIcon(Symbols.radio_button_unchecked, color: c.pri, size: 20),
              const SizedBox(width: 8),
              Text(
                l.engageDay(d.day),
                style: context.type.caption.copyWith(color: c.tx2),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            d.title,
            style: locked
                ? context.type.body.copyWith(color: c.tx2)
                : context.type.body.w5,
          ),
          if (pro)
            Text(
              l.billLockedDay,
              style: context.type.caption.copyWith(color: c.pri),
            )
          else if (locked)
            Text(
              l.engageDayOpens,
              style: context.type.caption.copyWith(color: c.tx3),
            )
          else ...[
            const SizedBox(height: 4),
            Text(d.intro, style: context.type.bodySmall.copyWith(color: c.tx2)),
          ],
          if (isNext) ...[
            const SizedBox(height: 12),
            Text(l.engageReflectOn, style: context.type.caption.w5),
            Text(d.reflect, style: context.type.bodySmall),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                MfButton(
                  label: l.engageOpenPractice,
                  icon: Symbols.play_arrow,
                  onPressed: () => context.push(Routes.activity(d.activity)),
                ),
                MfButton.secondary(
                  label: l.engageMarkDone(d.day),
                  icon: Symbols.check,
                  onPressed: busy ? null : onDone,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Free plan, not finished the preview yet: what is free and what isn't,
/// said once, calmly.
class _ProPreviewNote extends StatelessWidget {
  const _ProPreviewNote({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Row(
      children: [
        MfIcon(Symbols.workspace_premium, size: 18, color: c.pri),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            l.billProgrammeFreePreview,
            style: context.type.bodySmall.copyWith(color: c.tx2),
          ),
        ),
        const SizedBox(width: 8),
        MfLink(l.billSeePro, onTap: onTap),
      ],
    );
  }
}

/// Day 1 done on the free plan: how to carry on. Nothing done is lost.
class _ProContinueCard extends StatelessWidget {
  const _ProContinueCard({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIconTile(Symbols.workspace_premium, tone: MfTone.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.billSheetProgrammeTitle, style: context.type.cardTitle),
                const SizedBox(height: 4),
                Text(
                  l.billSheetProgrammeBody,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
                const SizedBox(height: 12),
                MfButton(
                  label: l.billContinueWithPro,
                  icon: Symbols.workspace_premium,
                  onPressed: onTap,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
