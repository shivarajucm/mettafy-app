import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/care_repository.dart';
import '../shared/booking_steps.dart';
import '../shared/care_widgets.dart';

/// Phone booking flow: one step per screen, sticky footer action.
class BookingMobile extends ConsumerWidget {
  const BookingMobile({super.key, required this.bkey});
  final BookingKey bkey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(bookingProvider(bkey));
    final n = ref.read(bookingProvider(bkey).notifier);
    final p = n.pro;
    final showsState = bookingShowsState(d);
    final done = d.step == BookingStep.done;
    final l = context.l10n;

    final body = showsState
        ? BookingStateView(bkey: bkey)
        : switch (d.step) {
            BookingStep.time => BookingTimeStep(bkey: bkey),
            BookingStep.share => BookingShareStep(bkey: bkey),
            _ => BookingPayStep(bkey: bkey),
          };

    final Widget? topBar = done
        ? null
        : showsState
        ? MfTopBar(
            title: l.careBookingTitle,
            backIcon: d.payment == PaymentStatus.pending
                ? Symbols.close
                : Symbols.arrow_back,
            backLabel: d.payment == PaymentStatus.pending
                ? l.careBookingClosePending
                : l.careBookingBackToReview,
            onBack: d.payment == PaymentStatus.pending
                ? () => context.go(Routes.appointments)
                : () => n.goTo(BookingStep.pay),
          )
        : MfTopBar(
            onBack: d.step == BookingStep.time ? null : n.back,
            titleWidget: Padding(
              padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
              child: BookingProgress(
                step: bookingStepNumber(bkey, d.step),
                total: bookingTotal(bkey),
              ),
            ),
          );

    Widget? footer;
    if (done && bkey.reschedule == null) {
      footer = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MfButton(
            label: l.careViewAppointment,
            size: MfButtonSize.large,
            expand: true,
            onPressed: () => context.go(Routes.appointment(d.bookedId!)),
          ),
          const SizedBox(height: 4),
          MfButton.ghost(
            label: l.careBackToHome,
            expand: true,
            onPressed: () => context.go(Routes.home),
          ),
        ],
      );
    } else if (!showsState) {
      footer = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (d.step == BookingStep.time) ...[
            Semantics(
              liveRegion: true,
              child: Text(
                bookingCaption(d),
                textAlign: TextAlign.center,
                style: context.type.bodySmall.copyWith(color: context.mf.tx2),
              ),
            ),
            const SizedBox(height: 8),
          ],
          MfButton(
            label: bookingActionLabel(ref, bkey, d, p),
            icon: d.step == BookingStep.pay && bkey.reschedule == null
                ? Symbols.lock
                : null,
            size: MfButtonSize.large,
            expand: true,
            loading: d.payment == PaymentStatus.processing,
            onPressed: bookingAction(context, ref, bkey, d),
          ),
        ],
      );
    }

    return PopScope(
      canPop: d.step == BookingStep.time || done,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (d.payment == PaymentStatus.pending) {
          context.go(Routes.appointments);
        } else if (d.payment == PaymentStatus.failed) {
          n.goTo(BookingStep.pay);
        } else {
          n.back();
        }
      },
      child: MfPhonePage(
        topBar: topBar,
        footer: footer,
        padding: EdgeInsetsDirectional.fromSTEB(20, done ? 24 : 8, 20, 24),
        children: [
          AnimatedSwitcher(
            duration: context.motion(MfMotion.screen),
            switchInCurve: MfMotion.enter,
            child: KeyedSubtree(
              key: ValueKey((
                d.step,
                showsState,
                d.payment == PaymentStatus.failed,
              )),
              child: body,
            ),
          ),
        ],
      ),
    );
  }
}
