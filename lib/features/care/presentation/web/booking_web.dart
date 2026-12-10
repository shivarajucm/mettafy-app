import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/models/models.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../shared/booking_steps.dart';
import '../shared/care_widgets.dart';

/// Tablet and desktop booking: the step on the left, a running summary on
/// the right.
class BookingWeb extends ConsumerWidget {
  const BookingWeb({super.key, required this.bkey});
  final BookingKey bkey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(bookingProvider(bkey));
    final n = ref.read(bookingProvider(bkey).notifier);
    final p = n.pro;
    final pad = MfBreakpoints.margin(context.mfSize);
    final showsState = bookingShowsState(d);
    final done = d.step == BookingStep.done;
    final resched = bkey.reschedule != null;
    final l = context.l10n;
    final back = Symbols.arrow_back;

    final crumbs = MfBreadcrumbs(
      [
        l.careFindAProfessional,
        p.name,
        resched ? l.careReschedule : l.careBook,
      ],
      onTap: (i) => i == 0
          ? context.go(Routes.care)
          : context.go(Routes.professional(p.id)),
    );

    Widget content;
    if (showsState) {
      content = Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: MfCard(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BookingStateView(bkey: bkey),
                if (done && !resched) ...[
                  const SizedBox(height: 24),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      MfButton.ghost(
                        label: l.careBackToHome,
                        onPressed: () => context.go(Routes.home),
                      ),
                      MfButton(
                        label: l.careViewAppointment,
                        onPressed: () =>
                            context.go(Routes.appointment(d.bookedId!)),
                      ),
                    ],
                  ),
                ],
                if (d.payment == PaymentStatus.failed) ...[
                  const SizedBox(height: 8),
                  Center(
                    child: MfButton.ghost(
                      label: l.careBookingBackToReview,
                      icon: back,
                      onPressed: () => n.goTo(BookingStep.pay),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      );
    } else {
      final step = switch (d.step) {
        BookingStep.time => BookingTimeStep(bkey: bkey, showTitle: false),
        BookingStep.share => BookingShareStep(bkey: bkey, showTitle: false),
        _ => BookingPayStep(bkey: bkey, showTitle: false),
      };
      final title = switch (d.step) {
        BookingStep.time =>
          resched
              ? l.careMoveAppointmentWith(p.shortName)
              : l.careChooseTimeWith(p.shortName),
        BookingStep.share => l.careWhatShouldSee(p.shortName),
        _ => resched ? l.careCheckNewTime : l.careReviewAndPay,
      };
      final stepCard = MfCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 240,
              child: BookingProgress(
                step: bookingStepNumber(bkey, d.step),
                total: bookingTotal(bkey),
              ),
            ),
            const SizedBox(height: 16),
            CareHeading(title, style: context.type.h2),
            const SizedBox(height: 20),
            AnimatedSwitcher(
              duration: context.motion(MfMotion.screen),
              child: KeyedSubtree(key: ValueKey(d.step), child: step),
            ),
            const SizedBox(height: 24),
            const MfDivider(),
            const SizedBox(height: 16),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 12,
              children: [
                if (d.step == BookingStep.time)
                  MfButton.ghost(
                    label: l.careBackToProfile,
                    icon: back,
                    onPressed: () => context.go(Routes.professional(p.id)),
                  )
                else
                  MfButton.secondary(
                    label: l.careBack,
                    icon: back,
                    onPressed: n.back,
                  ),
                MfButton(
                  label: bookingActionLabel(ref, bkey, d, p),
                  icon: d.step == BookingStep.pay && !resched
                      ? Symbols.lock
                      : null,
                  loading: d.payment == PaymentStatus.processing,
                  onPressed: bookingAction(context, ref, bkey, d),
                ),
              ],
            ),
          ],
        ),
      );
      content = LayoutBuilder(
        builder: (context, box) {
          final summary = _BookingSummary(bkey: bkey);
          if (box.maxWidth < 820) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [stepCard, const SizedBox(height: 24), summary],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: stepCard),
              const SizedBox(width: 24),
              SizedBox(width: 340, child: summary),
            ],
          );
        },
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 1080,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(child: crumbs),
            const SizedBox(height: 24),
            MfRise(index: 1, child: content),
          ],
        ),
      ),
    );
  }
}

class _BookingSummary extends ConsumerWidget {
  const _BookingSummary({required this.bkey});
  final BookingKey bkey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final t = context.type;
    final d = ref.watch(bookingProvider(bkey));
    final p = ref.read(bookingProvider(bkey).notifier).pro;
    final l = context.l10n;

    Widget kv(IconData i, String k, String v) => MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfIcon(i, size: 20, color: c.pri),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(k, style: t.caption.copyWith(color: c.tx2)),
                  Text(v, style: t.bodySmall.w5),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    return MfCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CareHeading(l.careYourBooking),
          const SizedBox(height: 12),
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
                        p.kind.label,
                        style: t.caption.copyWith(color: c.tx2),
                      ),
                    ],
                  ),
                ),
                if (p.verified) const VerifiedMark(),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(p.kind.cardScope, style: t.caption.copyWith(color: c.tx2)),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: MfDivider(),
          ),
          kv(
            Symbols.event,
            l.careSummaryWhen,
            d.slot == null ? l.careNotChosenYet : formatLong(d.slot!),
          ),
          kv(
            modeIcon(d.mode),
            l.careSummaryConsultation,
            l.careModeMinutes(d.mode.label, modeMinutes(p, d.mode)),
          ),
          kv(Symbols.share, l.careSummarySharing, d.share.summary),
          if (bkey.reschedule == null)
            kv(
              Symbols.payments,
              l.careYouPay,
              formatInr(bookingQuote(ref, p, d).youPayInr),
            ),
          const SizedBox(height: 8),
          Text(
            l.careFreeCancelBefore(CarePolicy.freeWindowLabel),
            style: t.caption.copyWith(color: c.tx2),
          ),
        ],
      ),
    );
  }
}
