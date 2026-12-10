import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/preferences_repository.dart';
import 'settings_widgets.dart';

/// Settings → Notifications: pause all, reminders by routine slot, other
/// topics and quiet hours.
class NotificationsPanel extends ConsumerWidget {
  const NotificationsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final p = ref.watch(notificationPrefsProvider);
    final n = ref.read(notificationPrefsProvider.notifier);

    Future<TimeOfDay?> pick(TimeOfDay initial, String help) =>
        showTimePicker(context: context, initialTime: initial, helpText: help);

    Widget dimmed(Widget child) => AnimatedOpacity(
      duration: context.motion(MfMotion.component),
      opacity: p.pauseAll ? .48 : 1,
      child: IgnorePointer(ignoring: p.pauseAll, child: child),
    );

    return PanelColumn(
      children: [
        MfCard(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: MfToggleRow(
            title: l.profPauseAll,
            description: p.pauseAll ? l.profPauseAllOn : l.profPauseAllOff,
            icon: Symbols.notifications_paused,
            value: p.pauseAll,
            onChanged: n.setPauseAll,
          ),
        ),
        dimmed(
          SettingsGroup(
            title: l.profRoutineReminders,
            description: l.profRoutineRemindersBody,
            children: [
              for (final s in ReminderSlot.values)
                _SlotRow(
                  slot: s,
                  on: p.slots[s] ?? false,
                  time: p.times[s] ?? s.defaultTime,
                  onChanged: (v) => n.setSlot(s, v),
                  onPickTime: () async {
                    final t = await pick(
                      p.times[s] ?? s.defaultTime,
                      l.profSlotReminder(s.label),
                    );
                    if (t != null) n.setTime(s, t);
                  },
                ),
            ],
          ),
        ),
        dimmed(
          SettingsGroup(
            title: l.profOtherNotifications,
            children: [
              for (final t in NotifyTopic.values)
                MfToggleRow(
                  title: t.label,
                  description: t.detail,
                  value: p.topics[t] ?? false,
                  onChanged: (v) => n.setTopic(t, v),
                ),
            ],
          ),
        ),
        dimmed(
          SettingsGroup(
            title: l.profQuietHours,
            children: [
              MfToggleRow(
                title: l.profQuietHours,
                description: l.profQuietHoursBody,
                icon: Symbols.bedtime,
                value: p.quietHours,
                onChanged: n.setQuietHours,
              ),
              if (p.quietHours)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: MfPickerField(
                          label: l.profQuietFrom,
                          value: formatTime(p.quietStart),
                          icon: Symbols.schedule,
                          onTap: () async {
                            final t = await pick(
                              p.quietStart,
                              l.profQuietStart,
                            );
                            if (t != null) n.setQuietStart(t);
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: MfPickerField(
                          label: l.profQuietUntil,
                          value: formatTime(p.quietEnd),
                          icon: Symbols.schedule,
                          onTap: () async {
                            final t = await pick(p.quietEnd, l.profQuietEnd);
                            if (t != null) n.setQuietEnd(t);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        PrefsSaveNote(ref.watch(notificationSaveProvider)),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MfIcon(Symbols.lock, size: 20, color: c.pri),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l.profLockScreenNote,
                style: context.type.bodySmall.copyWith(color: c.tx2),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SlotRow extends StatelessWidget {
  const _SlotRow({
    required this.slot,
    required this.on,
    required this.time,
    required this.onChanged,
    required this.onPickTime,
  });

  final ReminderSlot slot;
  final bool on;
  final TimeOfDay time;
  final ValueChanged<bool> onChanged;
  final VoidCallback onPickTime;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          MfIconTile(slot.icon, size: MfTileSize.small, tone: MfTone.neutral),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(slot.label, style: context.type.cardTitle),
                const SizedBox(height: 2),
                Text(
                  slot.detail,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          MfPressable(
            onTap: on ? onPickTime : null,
            semanticLabel: l.profSlotTimeLabel(slot.label, formatTime(time)),
            borderRadius: BorderRadius.circular(MfRadius.dense),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44, minWidth: 44),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Center(
                  widthFactor: 1,
                  child: Text(
                    formatTime(time),
                    style: context.type.label
                        .copyWith(color: on ? c.pri : c.tx3)
                        .tabular,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 4),
          MfToggle(
            value: on,
            label: l.profSlotReminder(slot.label),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
