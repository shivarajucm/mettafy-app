import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import 'care_widgets.dart';

/// Status badge shown in the appointment top bar.
Widget appointmentStatusBadge(Appointment a, DateTime now) =>
    switch ((a.status, tabOf(a, now))) {
      (AppointmentStatus.pendingPayment, _) => MfBadge(
        l10n.carePaymentPending,
        tone: MfTone.warn,
      ),
      (AppointmentStatus.cancelled, _) => MfBadge(l10n.careStatusCancelled),
      (_, AppointmentTab.past) => MfBadge(
        l10n.careStatusCompleted,
        tone: MfTone.ok,
      ),
      _ => MfBadge(l10n.careStatusConfirmed, tone: MfTone.coral),
    };

/// Appointment details: join (opens 10 min before), sharing, prepare notes,
/// reschedule and cancel. Shared by the phone page and the wide detail pane.
class AppointmentDetailBody extends ConsumerWidget {
  const AppointmentDetailBody({
    super.key,
    required this.appointment,
    this.previewJoinOpen = false,
  });

  final Appointment appointment;

  /// Design review: `?preview=join` shows the join window as open.
  final bool previewJoinOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = appointment;
    final now = ref.watch(careNowProvider);
    final tab = tabOf(a, now);

    final pricing = ref.watch(careDetailsProvider)[a.id]?.pricing;
    final children = [
      ...switch (tab) {
        AppointmentTab.cancelled => _cancelled(context, a),
        AppointmentTab.past => _past(context, ref, a),
        AppointmentTab.upcoming => _upcoming(context, ref, a, now),
      },
      // What the booking cost, including any Mettafy Pro saving.
      if (pricing != null && tab != AppointmentTab.cancelled)
        FeeBreakdown(fee: pricing.listFeeInr, quote: pricing),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          MfRise(index: i, child: children[i]),
        ],
      ],
    );
  }

  List<Widget> _upcoming(
    BuildContext context,
    WidgetRef ref,
    Appointment a,
    DateTime now,
  ) {
    final c = context.mf;
    final t = context.type;
    final p = a.professional;
    final open = previewJoinOpen || joinOpen(a, now);
    final share =
        ref.watch(sharingProvider)[a.id] ?? const ShareSettings(items: {});
    final note = ref.watch(prepareNotesProvider)[a.id];
    final end = a.start.add(Duration(minutes: a.minutes));
    final opensAt = a.start.subtract(CarePolicy.joinEarly);
    final pending = a.status == AppointmentStatus.pendingPayment;
    final l = context.l10n;

    return [
      if (pending)
        MfBanner(
          icon: Symbols.hourglass_top,
          tone: MfTone.info,
          title: l.carePaymentConfirmingTitle,
          body: l.carePaymentHeldBody,
          action: MfButton.ghost(
            label: l.careCheckStatus,

            onPressed: () async {
              final ok = await ref
                  .read(careAppointmentsProvider.notifier)
                  .confirmPayment(a.id);
              if (!context.mounted) return;
              showMfToast(
                context,
                ok
                    ? context.l10n.carePaymentReceived
                    : context.l10n.carePaymentStillConfirming,
              );
            },
          ),
        ),
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              relativeDay(a.start, now).toUpperCase(),
              style: t.eyebrow.copyWith(color: c.coralt),
            ),
            const SizedBox(height: 4),
            CareHeading(localDate('EEEE d MMMM').format(a.start), style: t.h2),
            const SizedBox(height: 4),
            Text(
              l.careRangeMode(timeRange(a.start, end), a.mode.label),
              style: t.bodyLarge,
            ),
            const SizedBox(height: 16),
            MergeSemantics(
              child: Row(
                children: [
                  MfAvatar(p.initials, coral: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name, style: t.cardTitle),
                        Text(
                          l.careKindLanguages(p.kind.label, p.languageList),
                          style: t.caption.copyWith(color: c.tx2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            MfButton(
              label: pending
                  ? l.careJoinAfterPayment
                  : open
                  ? l.careJoinConsultation
                  : l.careJoinOpensAt(formatTime(opensAt)),
              icon: Symbols.videocam,
              size: MfButtonSize.large,
              expand: true,
              onPressed: open && !pending
                  ? () => context.go(Routes.consultation(a.id))
                  : null,
            ),
            const SizedBox(height: 8),
            MfButton.ghost(
              label: l.careTestCameraMic,
              expand: true,
              onPressed: () =>
                  context.go('${Routes.consultation(a.id)}?state=check'),
            ),
          ],
        ),
      ),
      MfCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CareHeading(l.careBeforeYouJoin),
            const SizedBox(height: 4),
            _ActionRow(
              icon: Symbols.share,
              text: l.careSharingSummary(share.summary),
              trailing: l.careChange,
              onTap: () => showManageSharing(context, a),
            ),
            _ActionRow(
              icon: Symbols.edit_note,
              text: note == null || note.isEmpty
                  ? l.careNoteWhatToTalkAbout
                  : l.careYourNoteValue(note),
              onTap: () => showPrepareNote(context, a),
            ),
            _ActionRow(
              icon: Symbols.checklist,
              text: l.careHowToPrepare,
              onTap: () => _showPrepareTips(context, a),
            ),
          ],
        ),
      ),
      Row(
        children: [
          Expanded(
            child: MfButton.secondary(
              label: l.careReschedule,
              onPressed: () => context.go(
                '${Routes.book(p.id)}?reschedule=${Uri.encodeComponent(a.id)}',
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: DangerTextButton(
              label: l.careCancel,
              semanticLabel: l.careCancelAppointment,
              onPressed: () => showCancelSheet(context, ref, a),
            ),
          ),
        ],
      ),
      Text(
        withinFreeWindow(a, now)
            ? l.careFreeCancelUntil(
                formatLong(a.start.subtract(CarePolicy.freeWindow)),
              )
            : l.careWithinWindowNoRefund(CarePolicy.freeWindowLabel),
        style: t.caption.copyWith(color: c.tx2),
      ),
      Text(l.careLockScreenNote, style: t.caption.copyWith(color: c.tx3)),
    ];
  }

  List<Widget> _past(BuildContext context, WidgetRef ref, Appointment a) {
    final c = context.mf;
    final t = context.type;
    final p = a.professional;
    final given = ref.watch(feedbackProvider).containsKey(a.id);
    final share =
        ref.watch(sharingProvider)[a.id] ?? const ShareSettings(items: {});
    final l = context.l10n;
    return [
      MfCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.careStatusCompleted.toUpperCase(),
              style: t.eyebrow.copyWith(color: c.okt),
            ),
            const SizedBox(height: 4),
            CareHeading(localDate('EEEE d MMMM').format(a.start), style: t.h2),
            Text(
              l.careTimeModeMinutes(
                formatTime(a.start),
                a.mode.label,
                a.minutes,
              ),
              style: t.bodyLarge,
            ),
            const SizedBox(height: 16),
            MergeSemantics(
              child: Row(
                children: [
                  MfAvatar(p.initials, coral: true),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l.careNameKind(p.name, p.kind.label),
                      style: t.cardTitle,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            if (!given)
              MfButton(
                label: l.careHowWasIt,
                expand: true,
                onPressed: () => context.go(Routes.feedback(a.id)),
              )
            else
              MfBanner(
                icon: Symbols.check_circle,
                tone: MfTone.ok,
                title: l.careThanksForFeedback,
              ),
            const SizedBox(height: 8),
            MfButton.secondary(
              label: l.careBookFollowUp,
              expand: true,
              onPressed: () => context.go(Routes.book(p.id)),
            ),
          ],
        ),
      ),
      MfCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CareHeading(l.careWhatYouShared),
            const SizedBox(height: 4),
            _ActionRow(
              icon: Symbols.share,
              text: share.items.isEmpty
                  ? l.careNothingIsShared
                  : l.careStillShared(share.summary),
              trailing: share.items.isEmpty ? null : l.careStop,
              onTap: share.items.isEmpty
                  ? null
                  : () {
                      ref.read(sharingProvider.notifier).stopAll(a.id);
                      showMfToast(context, l.careNoLongerSees(p.shortName));
                    },
            ),
            if (p.kind.isClinician)
              _ActionRow(
                icon: Symbols.fact_check,
                text: l.careYourCarePlanFrom(p.shortName),
                onTap: () => context.go(Routes.carePlan),
              ),
          ],
        ),
      ),
    ];
  }

  List<Widget> _cancelled(BuildContext context, Appointment a) {
    final p = a.professional;
    final l = context.l10n;
    return [
      CareStatePanel(
        icon: Symbols.event_busy,
        tone: MfTone.neutral,
        title: l.careCancelledTitle,
        body: l.careCancelledBody(
          formatLong(a.start),
          p.name,
          formatInr(a.feeInr),
          CarePolicy.refundPeriod,
        ),
        primary: l.careBookAnotherTime,
        onPrimary: () => context.go(Routes.book(p.id)),
        secondary: l.careBackToHome,
        onSecondary: () => context.go(Routes.home),
        compact: true,
      ),
    ];
  }

  static void _showPrepareTips(BuildContext context, Appointment a) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final tips = [
      (Symbols.headphones, l.careTipQuietPlace),
      (Symbols.wifi, l.careTipWifi),
      (Symbols.edit_note, l.careTipJotDown),
      (Symbols.medication, l.careTipMedicines),
    ];
    showMfSheet<void>(
      context,
      title: l.careHowToPrepare,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, s) in tips)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MfIcon(i, color: c.coralt),
                  const SizedBox(width: 12),
                  Expanded(child: Text(s, style: t.body)),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Text(
            l.careNothingPreparedOk(a.professional.shortName),
            style: t.bodySmall.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.icon,
    required this.text,
    this.trailing,
    this.onTap,
  });
  final IconData icon;
  final String text;
  final String? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final row = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 48),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            MfIcon(icon, color: c.pri),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.type.bodySmall,
              ),
            ),
            const SizedBox(width: 8),
            if (trailing != null)
              Text(
                trailing!,
                style: context.type.bodySmall.copyWith(color: c.pri).w6,
              )
            else if (onTap != null)
              MfIcon(Symbols.chevron_right, size: 20, color: c.tx2),
          ],
        ),
      ),
    );
    if (onTap == null) return row;
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      semanticLabel: trailing == null
          ? text
          : context.l10n.careActionRowSemantics(text, trailing!),
      borderRadius: BorderRadius.circular(12),
      child: row,
    );
  }
}

/// Ghost-style button in the error text colour ("Cancel appointment").
class DangerTextButton extends StatelessWidget {
  const DangerTextButton({
    super.key,
    required this.label,
    this.onPressed,
    this.semanticLabel,
  });
  final String label;
  final String? semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onPressed,
      semanticLabel: semanticLabel ?? label,
      borderRadius: BorderRadius.circular(MfRadius.control),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        constraints: const BoxConstraints(minHeight: 48),
        alignment: Alignment.center,
        padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: s.hovered ? c.errs : c.errs.withValues(alpha: 0),
          borderRadius: BorderRadius.circular(MfRadius.control),
        ),
        child: child,
      ),
      child: Text(label, style: context.type.button.copyWith(color: c.errt)),
    );
  }
}

// ── Sheets ─────────────────────────────────────────────────────────────────

Future<void> showManageSharing(BuildContext context, Appointment a) =>
    showMfSheet<void>(
      context,
      scrollable: true,
      builder: (ctx) => Consumer(
        builder: (ctx, ref, _) {
          final s =
              ref.watch(sharingProvider)[a.id] ??
              const ShareSettings(items: {});
          final n = ref.read(sharingProvider.notifier);
          final p = a.professional;
          final l = ctx.l10n;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CareHeading(l.careWhatCanSee(p.shortName), style: ctx.type.h3),
              const SizedBox(height: 4),
              Text(
                l.careManageSharingBody(p.shortName),
                style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
              ),
              const SizedBox(height: 8),
              for (final i in ShareItem.values)
                MfToggleRow(
                  title: i.label,
                  description: i.description,
                  value: s.has(i),
                  onChanged: (_) => n.toggle(a.id, i),
                ),
              const SizedBox(height: 12),
              MfButton(
                label: l.careDone,
                size: MfButtonSize.large,
                expand: true,
                onPressed: () => Navigator.of(ctx).pop(),
              ),
              if (s.items.isNotEmpty) ...[
                const SizedBox(height: 8),
                DangerTextButton(
                  label: l.careStopSharingEverything,
                  onPressed: () => n.stopAll(a.id),
                ),
              ],
            ],
          );
        },
      ),
    );

Future<void> showPrepareNote(BuildContext context, Appointment a) {
  return showMfSheet<void>(
    context,
    scrollable: true,
    builder: (ctx) => _PrepareNoteEditor(appointment: a),
  );
}

class _PrepareNoteEditor extends ConsumerStatefulWidget {
  const _PrepareNoteEditor({required this.appointment});
  final Appointment appointment;

  @override
  ConsumerState<_PrepareNoteEditor> createState() => _PrepareNoteEditorState();
}

class _PrepareNoteEditorState extends ConsumerState<_PrepareNoteEditor> {
  late final _ctl = TextEditingController(
    text: ref.read(prepareNotesProvider)[widget.appointment.id] ?? '',
  );

  static List<String> get _starters => [
    l10n.careStarterSleep,
    l10n.careStarterWorry,
    l10n.careStarterMedication,
    l10n.careStarterScreening,
  ];

  @override
  void dispose() {
    _ctl.dispose();
    super.dispose();
  }

  void _add(String s) {
    final cur = _ctl.text.trim();
    _ctl.text = cur.isEmpty ? s : '$cur\n$s';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CareHeading(l.careWhatToTalkAbout, style: context.type.h3),
        const SizedBox(height: 4),
        Text(
          l.careNotePrivate,
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
        const SizedBox(height: 12),
        MfTextField(
          label: l.careYourNote,
          hint: l.careNoteFewWords,
          controller: _ctl,
          maxLines: 5,
          minLines: 3,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in _starters)
              MfChip(
                label: s,
                small: true,
                icon: Symbols.add,
                onTap: () => _add(s),
              ),
          ],
        ),
        const SizedBox(height: 20),
        MfButton(
          label: l.careSaveNote,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () {
            ref
                .read(prepareNotesProvider.notifier)
                .set(widget.appointment.id, _ctl.text.trim());
            showMfToast(context, l.careNoteSaved);
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}

Future<void> showCancelSheet(
  BuildContext context,
  WidgetRef ref,
  Appointment a,
) {
  final now = ref.read(careNowProvider);
  final free = withinFreeWindow(a, now);
  final p = a.professional;
  final l = context.l10n;
  return showMfSheet<void>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CareHeading(l.careCancelThisTitle, style: ctx.type.h3),
        const SizedBox(height: 4),
        Text(
          free
              ? l.careCancelRefundBody(formatInr(a.feeInr))
              : l.careCancelNoRefundBody(CarePolicy.freeWindowLabel),
          style: ctx.type.bodySmall.copyWith(color: ctx.mf.tx2),
        ),
        const SizedBox(height: 16),
        MfButton(
          label: l.careKeepAppointment,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () => Navigator.of(ctx).pop(),
        ),
        const SizedBox(height: 8),
        MfButton.secondary(
          label: l.careRescheduleInstead,
          size: MfButtonSize.large,
          expand: true,
          onPressed: () {
            Navigator.of(ctx).pop();
            context.go(
              '${Routes.book(p.id)}?reschedule=${Uri.encodeComponent(a.id)}',
            );
          },
        ),
        const SizedBox(height: 4),
        DangerTextButton(
          label: l.careCancelAppointment,
          onPressed: () async {
            Navigator.of(ctx).pop();
            final refund = await ref
                .read(careAppointmentsProvider.notifier)
                .cancel(a.id);
            if (!context.mounted) return;
            showMfToast(
              context,
              refund == null
                  ? l.careCancelFailed
                  : l.careCancelDone(p.shortName),
              icon: Symbols.event_busy,
            );
          },
        ),
      ],
    ),
  );
}
