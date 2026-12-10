import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/privacy_repository.dart';
import 'settings_widgets.dart';

/// Settings → Consents: one card per purpose with its own switch, last
/// change and history; a full audit trail below (blueprint §14.1).
class ConsentsPanel extends ConsumerStatefulWidget {
  const ConsentsPanel({super.key});

  @override
  ConsumerState<ConsentsPanel> createState() => _ConsentsPanelState();
}

class _ConsentsPanelState extends ConsumerState<ConsentsPanel> {
  bool _allHistory = false;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final async = ref.watch(consentsProvider);
    final s = async.value;
    if (s == null) {
      return PanelColumn(
        gap: 16,
        children: [
          if (async.hasError)
            MfErrorBanner(
              title: l.profConsentsLoadError,
              body: async.error is ApiException
                  ? (async.error as ApiException).message
                  : l.profCheckConnection,
              onRetry: () => ref.invalidate(consentsProvider),
            )
          else
            for (var i = 0; i < 4; i++) const MfSkeletonCard(),
        ],
      );
    }
    final trail = s.events.reversed.toList();
    final shown = _allHistory ? trail : trail.take(6).toList();

    return PanelColumn(
      gap: 16,
      children: [
        Text(
          l.profConsentsIntro,
          style: context.type.bodySmall.copyWith(color: c.tx2),
        ),
        for (final p in ConsentPurpose.values) _ConsentCard(purpose: p),
        const SizedBox(height: 8),
        SettingsGroup(
          title: l.profAuditTrail,
          description: l.profAuditTrailBody,
          children: [
            for (final e in shown) _TrailRow(event: e),
            if (trail.length > 6)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: MfButton.ghost(
                    label: _allHistory
                        ? l.profShowFewer
                        : l.profShowAllChanges(trail.length),
                    onPressed: () => setState(() => _allHistory = !_allHistory),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _ConsentCard extends ConsumerStatefulWidget {
  const _ConsentCard({required this.purpose});
  final ConsentPurpose purpose;

  @override
  ConsumerState<_ConsentCard> createState() => _ConsentCardState();
}

class _ConsentCardState extends ConsumerState<_ConsentCard> {
  bool _open = false;

  static String _whatChanges(ConsentPurpose p, String pro) => switch (p) {
    ConsentPurpose.account => '',
    ConsentPurpose.personalisation => l10n.profConsentOffPersonalisation,
    ConsentPurpose.clinicalSharing => l10n.profConsentOffClinical(
      '${pro[0].toUpperCase()}${pro.substring(1)}',
    ),
    ConsentPurpose.aiProcessing => l10n.profConsentOffAi,
    ConsentPurpose.audio => l10n.profConsentOffAudio,
    ConsentPurpose.video => l10n.profConsentOffVideo,
    ConsentPurpose.reminders => l10n.profConsentOffReminders,
    ConsentPurpose.improvement => l10n.profConsentOffImprovement,
  };

  Future<void> _set(bool on) async {
    final p = widget.purpose;
    final l = context.l10n;
    if (!on) {
      final ok = await showMfConfirm(
        context,
        title: l.profConsentTurnOffTitle(p.title.toLowerCase()),
        body: _whatChanges(p, ref.read(professionalLabelProvider)),
        confirm: l.profTurnOff,
        cancel: l.profKeepOn,
      );
      if (ok != true) return;
    }
    try {
      await ref.read(consentsProvider.notifier).set(p, on);
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message);
      return;
    }
    if (mounted) {
      showMfToast(
        context,
        on
            ? l.profConsentTurnedOnToast(p.title)
            : l.profConsentTurnedOffToast(p.title),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final p = widget.purpose;
    final s = ref.watch(consentsProvider).value;
    if (s == null) return const SizedBox.shrink();
    final pro = ref.watch(professionalLabelProvider);
    final on = s.isOn(p);
    final last = s.lastOf(p);
    final history = s.historyOf(p);

    return MfCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MfIconTile(
                p.icon,
                size: MfTileSize.small,
                tone: on ? MfTone.primary : MfTone.neutral,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.title, style: context.type.cardTitle),
                    const SizedBox(height: 2),
                    Text(
                      p.describe(pro),
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (p.required)
                MfBadge(l.profRequired, icon: Symbols.lock)
              else
                MfToggle(value: on, label: p.title, onChanged: _set),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              MfIcon(
                on ? Symbols.check_circle : Symbols.do_not_disturb_on,
                size: 16,
                color: on ? c.okt : c.tx2,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  last == null
                      ? (on ? l.profStatusOn : l.profStatusOff)
                      : on
                      ? l.profStatusOnSince(formatStamp(last.at), last.via)
                      : l.profStatusOffSince(formatStamp(last.at), last.via),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ),
              if (history.length > 1)
                MfPressable(
                  onTap: () => setState(() => _open = !_open),
                  semanticLabel: _open
                      ? l.profHideHistoryOf(p.title)
                      : l.profShowHistoryOf(p.title),
                  pressScale: 1,
                  borderRadius: BorderRadius.circular(MfRadius.dense),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      minHeight: 44,
                      minWidth: 44,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          l.profHistory,
                          style: context.type.caption.copyWith(
                            color: c.pri,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        MfIcon(
                          _open ? Symbols.expand_less : Symbols.expand_more,
                          size: 18,
                          color: c.pri,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          if (p.required)
            Text(
              l.profConsentRequiredNote,
              style: context.type.caption.copyWith(color: c.tx2),
            ),
          AnimatedSize(
            duration: context.motion(MfMotion.component),
            curve: MfMotion.standard,
            alignment: Alignment.topCenter,
            child: !_open
                ? const SizedBox(width: double.infinity)
                : Padding(
                    padding: const EdgeInsetsDirectional.only(top: 8),
                    child: Column(
                      children: [
                        for (final e in history)
                          _TrailRow(event: e, compact: true),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _TrailRow extends StatelessWidget {
  const _TrailRow({required this.event, this.compact = false});
  final ConsentEvent event;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    final e = event;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 6 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIcon(
            e.granted ? Symbols.add_circle : Symbols.remove_circle,
            size: 18,
            color: e.granted ? c.okt : c.tx2,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  compact
                      ? (e.granted ? l.profTurnedOn : l.profTurnedOff)
                      : e.granted
                      ? l.profConsentTurnedOn(e.purpose.title)
                      : l.profConsentTurnedOff(e.purpose.title),
                  style: context.type.bodySmall.w5,
                ),
                Text(
                  l.profStampVia(formatStamp(e.at), e.via),
                  style: context.type.caption.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
