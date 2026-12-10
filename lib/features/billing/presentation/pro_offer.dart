import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/router/routes.dart';
import '../../../core/design_system/design_system.dart';
import '../../../core/i18n/i18n.dart';
import '../../../core/session/app_session.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/billing_api.dart';
import 'pro_prompts.dart' show proDiscountPercentProvider;

/// The Mettafy Pro offer that may pop up on appointment and premium screens.
///
/// Guard rails (product decision, 6 Dec 2026):
///  * free members only, and only once their plan has loaded;
///  * only on care / appointment / insights screens, never Home, crisis,
///    check-ins or the AI companion;
///  * at most [maxPerDay] a calendar day, at least [minGap] apart;
///  * never in the first 24 hours after sign-up;
///  * never within 30 minutes of opening the crisis screen;
///  * "Don't show offers" turns it off for good on this device.
abstract final class ProOfferRules {
  static const maxPerDay = 2;
  static const minGap = Duration(hours: 3);
  static const newAccountQuiet = Duration(hours: 24);
  static const afterCrisisQuiet = Duration(minutes: 30);

  /// Screens where the saving is relevant.
  static bool isTrigger(String location) {
    final path = Uri.parse(location).path;
    return path == Routes.care ||
        path.startsWith('${Routes.care}/') ||
        path == Routes.appointments ||
        (path.startsWith('${Routes.appointments}/') &&
            !path.endsWith('/feedback')) ||
        path == Routes.insights ||
        path.startsWith('${Routes.insights}/');
  }

  /// Pure decision, so it can be tested without a widget tree.
  static bool shouldShow({
    required DateTime now,
    required List<DateTime> shown,
    required bool optedOut,
    DateTime? joinedAt,
    DateTime? lastCrisis,
  }) {
    if (optedOut) return false;
    if (joinedAt != null && now.difference(joinedAt) < newAccountQuiet) {
      return false;
    }
    if (lastCrisis != null && now.difference(lastCrisis) < afterCrisisQuiet) {
      return false;
    }
    final today = shown.where(
      (t) => t.year == now.year && t.month == now.month && t.day == now.day,
    );
    if (today.length >= maxPerDay) return false;
    if (shown.isNotEmpty && now.difference(shown.last) < minGap) return false;
    return true;
  }
}

/// Plan the subscription screen opens with (set by the offer's choice).
class PreferredPlanNotifier extends Notifier<String?> {
  @override
  String? build() => null;
  void set(String? code) => state = code;
}

final preferredPlanProvider = NotifierProvider<PreferredPlanNotifier, String?>(
  PreferredPlanNotifier.new,
);

/// When the person last opened the crisis screen (this app session).
class LastCrisisNotifier extends Notifier<DateTime?> {
  @override
  DateTime? build() => null;
  void mark() => state = DateTime.now();
}

final lastCrisisVisitProvider = NotifierProvider<LastCrisisNotifier, DateTime?>(
  LastCrisisNotifier.new,
);

class _OfferStore {
  _OfferStore(this.userId);
  final String userId;
  String get _shownKey => 'mf.offer.$userId.shown';
  String get _offKey => 'mf.offer.$userId.off';

  Future<(List<DateTime>, bool)> read() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_shownKey);
    final list = <DateTime>[
      if (raw != null)
        for (final s in (jsonDecode(raw) as List)) ?DateTime.tryParse('$s'),
    ];
    return (list, p.getBool(_offKey) ?? false);
  }

  Future<void> recordShown(DateTime at) async {
    final p = await SharedPreferences.getInstance();
    final (list, _) = await read();
    // Keep a short history: only the last few matter.
    final kept = [...list, at].reversed.take(6).toList().reversed;
    await p.setString(
      _shownKey,
      jsonEncode([for (final t in kept) t.toIso8601String()]),
    );
  }

  Future<void> optOut() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_offKey, true);
  }
}

/// Wraps the consumer shell. Watches the location and, on a trigger screen,
/// may show the offer once the screen has settled.
class ProOfferWatcher extends ConsumerStatefulWidget {
  const ProOfferWatcher({
    super.key,
    required this.location,
    required this.child,
  });

  final String location;
  final Widget child;

  @override
  ConsumerState<ProOfferWatcher> createState() => _ProOfferWatcherState();
}

class _ProOfferWatcherState extends ConsumerState<ProOfferWatcher> {
  Timer? _pending;
  bool _open = false;

  @override
  void initState() {
    super.initState();
    _onLocation(widget.location);
  }

  @override
  void didUpdateWidget(ProOfferWatcher old) {
    super.didUpdateWidget(old);
    if (old.location != widget.location) _onLocation(widget.location);
  }

  @override
  void dispose() {
    _pending?.cancel();
    super.dispose();
  }

  void _onLocation(String location) {
    _pending?.cancel();
    if (Uri.parse(location).path == Routes.crisis) {
      // Mark after this frame: providers can't change during build.
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.read(lastCrisisVisitProvider.notifier).mark(),
      );
      return;
    }
    if (_open || !ProOfferRules.isTrigger(location)) return;
    // Let the screen settle first; leaving it cancels the offer.
    _pending = Timer(const Duration(milliseconds: 1400), _maybeShow);
  }

  Future<void> _maybeShow() async {
    final session = ref.read(sessionProvider);
    final me = ref.read(billingMeProvider).value;
    final uid = session.userId;
    if (!mounted || uid == null || me == null || me.pro) return;
    final store = _OfferStore(uid);
    final (shown, off) = await store.read();
    final now = DateTime.now();
    final ok = ProOfferRules.shouldShow(
      now: now,
      shown: shown,
      optedOut: off,
      joinedAt: session.joinedAt,
      lastCrisis: ref.read(lastCrisisVisitProvider),
    );
    if (!ok || !mounted || !ProOfferRules.isTrigger(widget.location)) return;
    await store.recordShown(now);
    if (!mounted) return;
    _open = true;
    final choice = await showMfSheet<_OfferChoice>(
      context,
      builder: (_) => const _ProOffer(),
    );
    _open = false;
    if (!mounted) return;
    switch (choice) {
      case _OfferChoice(plan: final code?):
        ref.read(preferredPlanProvider.notifier).set(code);
        unawaited(context.push(Routes.subscription));
      case _OfferChoice(stop: true):
        await store.optOut();
        if (mounted) {
          showMfToast(
            context,
            context.l10n.billOfferOptedOut,
            icon: Symbols.check_circle,
          );
        }
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _OfferChoice {
  const _OfferChoice({this.plan, this.stop = false});
  final String? plan;
  final bool stop;
}

class _ProOffer extends ConsumerStatefulWidget {
  const _ProOffer();

  @override
  ConsumerState<_ProOffer> createState() => _ProOfferState();
}

class _ProOfferState extends ConsumerState<_ProOffer> {
  String _plan = 'yearly';

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final t = context.type;
    final l = context.l10n;
    final pct = ref.watch(proDiscountPercentProvider).value ?? 15;
    final plans = ref.watch(plansProvider).value?.plans ?? const <ProPlan>[];
    ProPlan? by(String code) => plans.where((p) => p.code == code).firstOrNull;
    final monthly = by('monthly');
    final yearly = by('yearly');
    final inr = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );

    Widget option(ProPlan? p, String label, String detail, {String? badge}) {
      if (p == null) return const SizedBox.shrink();
      final on = _plan == p.code;
      return MfPressable(
        onTap: () => setState(() => _plan = p.code),
        selected: on,
        semanticLabel: '$label, $detail',
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: on ? c.soft : c.sf,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: on ? c.pri : c.bd, width: on ? 2 : 1),
          ),
          child: Row(
            children: [
              MfIcon(
                on
                    ? Symbols.radio_button_checked
                    : Symbols.radio_button_unchecked,
                color: on ? c.pri : c.tx3,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label, style: t.body.w6),
                    Text(detail, style: t.caption.copyWith(color: c.tx2)),
                  ],
                ),
              ),
              if (badge != null) MfBadge(badge, tone: MfTone.ok),
            ],
          ),
        ),
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: c.soft,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: MfIcon(Symbols.workspace_premium, color: c.pri),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(l.billOfferTitle(pct), style: t.h3)),
          ],
        ),
        const SizedBox(height: 8),
        Text(l.billOfferBody(pct), style: t.bodySmall.copyWith(color: c.tx2)),
        const SizedBox(height: 16),
        option(
          monthly,
          l.billMonthly,
          monthly == null ? '' : l.billPriceMonth(inr.format(monthly.priceInr)),
        ),
        const SizedBox(height: 10),
        option(
          yearly,
          l.billAnnual,
          yearly == null
              ? ''
              : yearly.monthlyEquivalentInr == null
              ? l.billPriceYear(inr.format(yearly.priceInr))
              : l.billPriceYearMonthly(
                  inr.format(yearly.priceInr),
                  inr.format(yearly.monthlyEquivalentInr),
                ),
          badge: (yearly?.savingPercent ?? 0) > 0
              ? l.billSavePercent(yearly!.savingPercent)
              : null,
        ),
        const SizedBox(height: 18),
        MfButton(
          label: l.billGetPro,
          icon: Symbols.workspace_premium,
          onPressed: () => Navigator.pop(context, _OfferChoice(plan: _plan)),
        ),
        const SizedBox(height: 8),
        MfButton.ghost(
          label: l.billNotNow,
          onPressed: () => Navigator.pop(context, const _OfferChoice()),
        ),
        const SizedBox(height: 4),
        Center(
          child: MfLink(
            l.billDontShowOffers,
            onTap: () => Navigator.pop(context, const _OfferChoice(stop: true)),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l.billCrisisFreeAnyPlan,
          textAlign: TextAlign.center,
          style: t.caption.copyWith(color: c.tx3),
        ),
      ],
    );
  }
}
