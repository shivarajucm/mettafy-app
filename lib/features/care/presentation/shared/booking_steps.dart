import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../../../billing/checkout/checkout.dart';
import '../../../billing/data/billing_api.dart';
import '../../../billing/presentation/billing_widgets.dart';
import 'care_widgets.dart';

/// `/care/pro/:id/book` with an optional preselected time or an appointment
/// being moved.
String bookLocation(String proId, {DateTime? at, String? reschedule}) {
  final q = <String, String>{
    if (at != null) 'at': at.toIso8601String(),
    'reschedule': ?reschedule,
  };
  return Uri(
    path: Routes.book(proId),
    queryParameters: q.isEmpty ? null : q,
  ).toString();
}

/// Total steps shown in the progress header.
int bookingTotal(BookingKey k) => k.reschedule == null ? 3 : 2;

int bookingStepNumber(BookingKey k, BookingStep s) => switch (s) {
  BookingStep.time => 1,
  BookingStep.share => 2,
  _ => k.reschedule == null ? 3 : 2,
};

/// Whether the flow is showing a full state (done, payment pending/failed)
/// instead of a step.
bool bookingShowsState(BookingDraft d) =>
    d.step == BookingStep.done ||
    d.payment == PaymentStatus.pending ||
    d.payment == PaymentStatus.failed ||
    // Checking the status of a pending payment.
    (d.payment == PaymentStatus.processing && d.bookedId != null);

/// Footer caption ("Thursday 10 December, 6:30 pm").
String bookingCaption(BookingDraft d) =>
    d.slot == null ? l10n.careChooseTimeToContinue : formatLong(d.slot!);

String bookingActionLabel(
  WidgetRef ref,
  BookingKey k,
  BookingDraft d,
  Professional p,
) => switch (d.step) {
  BookingStep.pay =>
    k.reschedule != null
        ? l10n.careConfirmNewTime
        : l10n.carePayAndConfirm(formatInr(bookingQuote(ref, p, d).youPayInr)),
  _ => l10n.careContinue,
};

/// This member's price for the chosen mode (list fee until the quote loads).
ConsultQuote bookingQuote(WidgetRef ref, Professional p, BookingDraft d) {
  final fee = modeFee(p, d.mode);
  return ref.watch(consultQuoteProvider(fee)).value ?? ConsultQuote.list(fee);
}

/// Opens the right checkout: Razorpay (web) when keys are set, otherwise
/// the demo picker ("Demo payment — no money moves").
Future<void> startBookingPayment(
  BuildContext context,
  WidgetRef ref,
  BookingKey k,
) async {
  final me = await ref
      .read(billingMeProvider.future)
      .catchError((Object _) => BillingMe.free);
  if (!context.mounted) return;
  if (me.razorpay) {
    if (!razorpayCheckoutSupported) {
      showMfToast(context, context.l10n.carePayOnWeb, icon: Symbols.info);
      return;
    }
    final billing = ref.read(billingApiProvider);
    await ref
        .read(bookingProvider(k).notifier)
        .payWithGateway(openRazorpayCheckout, billing.verify);
    refreshBilling(ref);
    return;
  }
  if (me.paymentMode == 'misconfigured') {
    showMfToast(
      context,
      context.l10n.carePaymentsUnavailable,
      icon: Symbols.error,
    );
    return;
  }
  await showDemoBookingPayment(context, ref, k);
}

VoidCallback? bookingAction(
  BuildContext context,
  WidgetRef ref,
  BookingKey k,
  BookingDraft d,
) {
  final n = ref.read(bookingProvider(k).notifier);
  return switch (d.step) {
    BookingStep.time => d.slot == null ? null : () => n.confirmTime(),
    BookingStep.share => () => n.goTo(BookingStep.pay),
    BookingStep.pay =>
      d.payment == PaymentStatus.processing
          ? null
          : k.reschedule != null
          ? n.confirmReschedule
          : () => startBookingPayment(context, ref, k),
    BookingStep.done => null,
  };
}

// ── Step 1 · time ──────────────────────────────────────────────────────────

class BookingTimeStep extends ConsumerWidget {
  const BookingTimeStep({super.key, required this.bkey, this.showTitle = true});
  final BookingKey bkey;
  final bool showTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final n = ref.read(bookingProvider(bkey).notifier);
    final l = context.l10n;
    final existing = bkey.reschedule == null
        ? null
        : ref.watch(appointmentByIdProvider(bkey.reschedule!));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showTitle) ...[
          CareHeading(
            existing != null
                ? l.careMoveAppointmentWith(n.pro.shortName)
                : l.careChooseTimeWith(n.pro.shortName),
            style: context.type.h2,
          ),
          const SizedBox(height: 20),
        ],
        if (existing != null) ...[
          MfBanner(
            icon: Symbols.event,
            tone: MfTone.coral,
            title: l.careCurrently(formatLong(existing.start)),
            body: l.careMovingFreeUntil(CarePolicy.freeWindowLabel),
          ),
          const SizedBox(height: 20),
        ],
        SlotPicker(bkey: bkey),
      ],
    );
  }
}

// ── Step 2 · what to share ─────────────────────────────────────────────────

class BookingShareStep extends ConsumerStatefulWidget {
  const BookingShareStep({
    super.key,
    required this.bkey,
    this.showTitle = true,
  });
  final BookingKey bkey;
  final bool showTitle;

  @override
  ConsumerState<BookingShareStep> createState() => _BookingShareStepState();
}

class _BookingShareStepState extends ConsumerState<BookingShareStep> {
  late final _note = TextEditingController(
    text: ref.read(bookingProvider(widget.bkey)).note,
  );

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final d = ref.watch(bookingProvider(widget.bkey));
    final n = ref.read(bookingProvider(widget.bkey).notifier);
    final p = n.pro;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.showTitle) ...[
          CareHeading(l.careWhatShouldSee(p.shortName), style: context.type.h2),
          const SizedBox(height: 8),
          Text(
            l.careShareStepIntro(p.shortName),
            style: context.type.body.copyWith(color: c.tx2),
          ),
          const SizedBox(height: 20),
        ],
        ShareConsentCard(
          pro: p,
          settings: d.share,
          onToggle: n.toggleShare,
          title: l.careShareBeforeSession,
        ),
        const SizedBox(height: 16),
        MfCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CareHeading(l.careNeverShared),
              const SizedBox(height: 8),
              for (final s in [
                l.careNeverSharedAi,
                l.careNeverSharedJournal,
                l.careNeverSharedOther,
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(
                    children: [
                      MfIcon(Symbols.lock, size: 18, color: c.tx2),
                      const SizedBox(width: 8),
                      Expanded(child: Text(s, style: context.type.bodySmall)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        MfTextField(
          label: l.careNoteLabel,
          hint: l.careNoteHint,
          helper: l.careNoteHelper,
          controller: _note,
          maxLines: 4,
          minLines: 2,
          onChanged: n.setNote,
        ),
      ],
    );
  }
}

// ── Step 3 · review and pay ────────────────────────────────────────────────

class BookingPayStep extends ConsumerWidget {
  const BookingPayStep({super.key, required this.bkey, this.showTitle = true});
  final BookingKey bkey;
  final bool showTitle;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final d = ref.watch(bookingProvider(bkey));
    final n = ref.read(bookingProvider(bkey).notifier);
    final p = n.pro;
    final slot = d.slot!;
    final resched = bkey.reschedule != null;
    final existing = resched
        ? ref.watch(appointmentByIdProvider(bkey.reschedule!))
        : null;
    final l = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showTitle) ...[
          CareHeading(
            resched ? l.careCheckNewTime : l.careReviewAndPay,
            style: t.h2,
          ),
          const SizedBox(height: 16),
        ],
        ProSummaryCard(
          pro: p,
          detail: l.careSlotModeMinutes(
            formatLong(slot),
            d.mode.label,
            modeMinutes(p, d.mode),
          ),
        ),
        if (existing != null) ...[
          const SizedBox(height: 12),
          Text(
            l.careMovingFrom(formatLong(existing.start)),
            style: t.bodySmall.copyWith(color: c.tx2),
          ),
        ],
        const SizedBox(height: 16),
        MfCard(
          child: Row(
            children: [
              MfIcon(Symbols.share, color: c.pri),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.careSharingWith(p.shortName), style: t.cardTitle),
                    Text(
                      d.share.summary,
                      style: t.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              if (!resched)
                MfButton.ghost(
                  label: l.careChange,

                  onPressed: () => n.goTo(BookingStep.share),
                ),
            ],
          ),
        ),
        if (!resched) ...[
          const SizedBox(height: 16),
          Builder(
            builder: (context) {
              final q = bookingQuote(ref, p, d);
              final me = ref.watch(billingMeProvider).value;
              // Pro ends before this session: the discount still applies,
              // because payment happens now (the server prices again if
              // payment comes after Pro ends).
              final endsFirst = q.pro && me != null && me.endsBefore(slot);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FeeBreakdown(fee: q.listFeeInr, quote: q),
                  if (endsFirst) ...[
                    const SizedBox(height: 6),
                    Text(
                      l.careProEndsBeforeSession(
                        localDate('d MMM').format(me.periodEnd!),
                      ),
                      style: t.caption.copyWith(color: c.tx2),
                    ),
                  ],
                  if (!q.pro && q.saveWithProInr > 0) ...[
                    const SizedBox(height: 4),
                    SaveWithProLink(amountInr: q.saveWithProInr),
                  ],
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          const RazorpayNotice(),
        ],
        const SizedBox(height: 16),
        Text(
          l.careFreeCancelBefore(CarePolicy.freeWindowLabel),
          style: t.caption.copyWith(color: c.tx2),
        ),
      ],
    );
  }
}

/// How this booking is paid: Razorpay's own checkout (card entry happens
/// on Razorpay, never in Mettafy), or the demo gateway when no keys are set.
class RazorpayNotice extends ConsumerWidget {
  const RazorpayNotice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final me = ref.watch(billingMeProvider).value;
    final demo = me?.demo ?? false;
    final webOnly = (me?.razorpay ?? false) && !razorpayCheckoutSupported;
    final l = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CareHeading(l.carePayWith, style: context.type.label),
        const SizedBox(height: 8),
        MfCard(
          variant: MfCardVariant.outline,
          child: Row(
            children: [
              MfIconTile(
                demo ? Symbols.science : Symbols.lock,
                tone: demo ? MfTone.info : MfTone.neutral,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      demo ? demoPaymentLabel : l.careRazorpayCheckout,
                      style: context.type.cardTitle,
                    ),
                    Text(
                      demo
                          ? l.carePayDemoNote
                          : webOnly
                          ? l.carePayWebOnlyNote
                          : l.carePayRazorpayNote,
                      style: context.type.caption.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Demo gateway for a booking: the person picks the "bank's" answer.
Future<void> showDemoBookingPayment(
  BuildContext context,
  WidgetRef ref,
  BookingKey k,
) async {
  final n = ref.read(bookingProvider(k).notifier);
  final d = ref.read(bookingProvider(k));
  final fee = modeFee(n.pro, d.mode);
  final q = ref.read(consultQuoteProvider(fee)).value ?? ConsultQuote.list(fee);
  final outcome = await showDemoPaymentSheet(
    context,
    amountInr: q.youPayInr,
    footnote: l10n.careSlotHeldWhilePay(CarePolicy.holdMinutes),
  );
  if (outcome == null) return;
  await n.pay(switch (outcome) {
    'pending' => PaymentStatus.pending,
    'failed' => PaymentStatus.failed,
    _ => PaymentStatus.success,
  });
  refreshBilling(ref);
}

// ── States: confirmation, rescheduled, payment pending / failed ───────────

class BookingStateView extends ConsumerWidget {
  const BookingStateView({super.key, required this.bkey});
  final BookingKey bkey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(bookingProvider(bkey));
    final n = ref.read(bookingProvider(bkey).notifier);
    final p = n.pro;
    final busy = d.payment == PaymentStatus.processing;
    final l = context.l10n;

    void addToCalendar() => showMfToast(
      context,
      l.careAddedToCalendar,
      icon: Symbols.calendar_add_on,
    );

    if (d.payment == PaymentStatus.failed) {
      return CareStatePanel(
        icon: Symbols.credit_card_off,
        tone: MfTone.err,
        title: l.carePaymentFailedTitle,
        body: l.carePaymentFailedBody(p.shortName, CarePolicy.holdMinutes),
        primary: l.careTryAnotherMethod,
        onPrimary: () => startBookingPayment(context, ref, bkey),
        secondary: l.careTryAgain,
        onSecondary: () => startBookingPayment(context, ref, bkey),
      );
    }

    if (d.payment == PaymentStatus.pending ||
        (busy && d.bookedId != null && d.step != BookingStep.done)) {
      return CareStatePanel(
        icon: Symbols.hourglass_top,
        tone: MfTone.info,
        title: l.carePaymentConfirmingTitle,
        body: l.carePaymentConfirmingBody,
        primary: l.careCheckStatus,
        busy: busy,
        onPrimary: n.checkStatus,
        secondary: l.careNeedHelpWithPayment,
        onSecondary: () => showMfSheet<void>(
          context,
          title: l.careHelpWithPayment,
          builder: (ctx) =>
              Text(ctx.l10n.careHelpWithPaymentBody, style: ctx.type.body),
        ),
      );
    }

    // Reschedule confirmed.
    if (bkey.reschedule != null) {
      final s = d.slot!;
      return CareStatePanel(
        icon: Symbols.event_repeat,
        tone: MfTone.coral,
        title: l.careMovedTo(DateFormat('EEEE').format(s), formatTime(s)),
        body: l.careMovedBody(formatLong(s), p.shortName),
        primary: l.careViewAppointment,
        onPrimary: () => context.go(Routes.appointment(d.bookedId!)),
        secondary: l.careAddToCalendar,
        onSecondary: addToCalendar,
      );
    }

    // Booked.
    final c = context.mf;
    final t = context.type;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 32),
        Center(
          child: MfRise(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: c.soft, shape: BoxShape.circle),
              alignment: Alignment.center,
              child: MfIcon(Symbols.check, size: 40, color: c.pri),
            ),
          ),
        ),
        const SizedBox(height: 24),
        MfRise(
          index: 1,
          child: Semantics(
            liveRegion: true,
            child: Column(
              children: [
                CareHeading(
                  l.careYouAreBooked,
                  style: t.h1,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  l.careBookedBody,
                  textAlign: TextAlign.center,
                  style: t.body.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        MfRise(
          index: 2,
          child: MfCard(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                              l.careKindModeMinutes(
                                p.kind.label,
                                d.mode.label,
                                modeMinutes(p, d.mode),
                              ),
                              style: t.bodySmall.copyWith(color: c.tx2),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: MfDivider(),
                ),
                Row(
                  children: [
                    MfIcon(Symbols.event, color: c.pri),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(formatLong(d.slot!), style: t.body.w5),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    MfIcon(Symbols.share, color: c.pri),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l.careSharingSummary(d.share.summary),
                        style: t.bodySmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                MfButton.secondary(
                  label: l.careAddToCalendar,
                  icon: Symbols.calendar_add_on,
                  expand: true,
                  onPressed: addToCalendar,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
