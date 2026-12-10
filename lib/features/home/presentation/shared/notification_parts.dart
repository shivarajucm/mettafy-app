import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/design_system/design_system.dart';
import '../../../../shared/widgets/widgets.dart';
import '../../data/home_repository.dart';
import '../../../../core/i18n/i18n.dart';

/// Icon and tone per notification kind. Coral = human care.
(IconData, MfTone) notificationStyle(String kind) => switch (kind) {
  'care' => (Symbols.event_available, MfTone.coral),
  'routine' => (Symbols.self_improvement, MfTone.primary),
  'insight' => (Symbols.insights, MfTone.info),
  'assess' => (Symbols.assignment, MfTone.primary),
  _ => (Symbols.lock, MfTone.neutral),
};

/// One notification row: kind tile, title, body, time and an unread dot.
class NotificationTile extends StatelessWidget {
  const NotificationTile({
    super.key,
    required this.item,
    required this.unread,
    this.onTap,
  });

  final AppNotification item;
  final bool unread;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final (icon, tone) = notificationStyle(item.kind);
    final row = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MfIconTile(icon, tone: tone),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: context.type.cardTitle.copyWith(
                          fontWeight: unread
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      item.when,
                      style: context.type.caption.copyWith(color: c.tx3),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.body,
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsetsDirectional.only(top: 6),
            child: AnimatedOpacity(
              opacity: unread ? 1 : 0,
              duration: context.motion(MfMotion.component),
              child: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: c.pri, shape: BoxShape.circle),
              ),
            ),
          ),
        ],
      ),
    );
    final label = unread
        ? context.l10n.homeNotificationUnreadLabel(
            item.title,
            item.body,
            item.when,
          )
        : context.l10n.homeNotificationLabel(item.title, item.body, item.when);
    if (onTap == null) {
      return Semantics(label: label, excludeSemantics: true, child: row);
    }
    return MfPressable(
      onTap: onTap,
      pressScale: .99,
      semanticLabel: label,
      borderRadius: BorderRadius.circular(MfRadius.option),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.micro,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: s.hovered ? c.sf2 : c.sf2.withValues(alpha: 0),
          borderRadius: BorderRadius.circular(MfRadius.option),
        ),
        child: child,
      ),
      child: row,
    );
  }
}

/// A titled group ("New", "Earlier") of rows separated by hairlines.
class NotificationGroup extends StatelessWidget {
  const NotificationGroup({
    super.key,
    required this.title,
    required this.items,
    required this.isUnread,
    required this.onOpen,
    this.card = false,
  });

  final String title;
  final List<AppNotification> items;
  final bool Function(AppNotification) isUnread;
  final ValueChanged<AppNotification> onOpen;

  /// Web: rows sit inside a card.
  final bool card;

  @override
  Widget build(BuildContext context) {
    final rows = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const MfDivider(indent: 64),
          NotificationTile(
            item: items[i],
            unread: isUnread(items[i]),
            onTap: () => onOpen(items[i]),
          ),
        ],
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfSectionHeader(title),
        const SizedBox(height: 8),
        card
            ? MfCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: rows,
              )
            : rows,
      ],
    );
  }
}

/// Lock-screen privacy promise shown under the list.
class NotificationPrivacyNote extends StatelessWidget {
  const NotificationPrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MfIcon(Symbols.lock, size: 18, color: c.tx3),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            context.l10n.homeNotificationPrivacy,
            style: context.type.caption.copyWith(color: c.tx2),
          ),
        ),
      ],
    );
  }
}

/// Everything the two layouts need from the screen.
class NotificationsView {
  const NotificationsView({
    required this.fresh,
    required this.earlier,
    required this.unreadCount,
    required this.unreadOnly,
    required this.isUnread,
    required this.onOpen,
    required this.onMarkAllRead,
    required this.onFilter,
    required this.onSettings,
    this.loading = false,
    this.error,
    this.onRetry,
  });

  final List<AppNotification> fresh;
  final List<AppNotification> earlier;
  final int unreadCount;
  final bool unreadOnly;
  final bool Function(AppNotification) isUnread;
  final ValueChanged<AppNotification> onOpen;
  final VoidCallback onMarkAllRead;
  final ValueChanged<bool> onFilter;
  final VoidCallback onSettings;

  /// First load in flight: the layouts show skeleton rows.
  final bool loading;

  /// Load failed (safe to show) and how to try again.
  final String? error;
  final VoidCallback? onRetry;

  bool get isEmpty =>
      !loading && error == null && fresh.isEmpty && earlier.isEmpty;
}

/// All / Unread filter chips.
class NotificationFilter extends StatelessWidget {
  const NotificationFilter({super.key, required this.view});
  final NotificationsView view;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      MfChip(
        label: context.l10n.homeFilterAll,
        selected: !view.unreadOnly,
        onTap: () => view.onFilter(false),
      ),
      MfChip(
        label: view.unreadCount == 0
            ? context.l10n.homeFilterUnread
            : context.l10n.homeFilterUnreadCount(view.unreadCount),
        selected: view.unreadOnly,
        onTap: () => view.onFilter(true),
      ),
    ],
  );
}

/// Empty states: nothing at all, or nothing unread.
class NotificationsEmpty extends StatelessWidget {
  const NotificationsEmpty({super.key, required this.view});
  final NotificationsView view;

  @override
  Widget build(BuildContext context) => MfEmptyState(
    icon: Symbols.notifications,
    title: view.unreadOnly
        ? context.l10n.homeAllCaughtUp
        : context.l10n.homeNothingHereYet,
    body: view.unreadOnly
        ? context.l10n.homeAllCaughtUpBody
        : context.l10n.homeNothingHereYetBody,
    action: view.unreadOnly ? context.l10n.homeShowAll : null,
    onAction: view.unreadOnly ? () => view.onFilter(false) : null,
  );
}

/// Loading and error states shared by both layouts.
class NotificationsStatus extends StatelessWidget {
  const NotificationsStatus({super.key, required this.view});
  final NotificationsView view;

  @override
  Widget build(BuildContext context) {
    if (view.error != null) {
      return MfErrorBanner(
        title: context.l10n.homeNotificationsLoadError,
        body: view.error!,
        onRetry: view.onRetry,
      );
    }
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MfSkeletonCard(lines: 2),
        SizedBox(height: 12),
        MfSkeletonCard(lines: 2),
        SizedBox(height: 12),
        MfSkeletonCard(lines: 2),
      ],
    );
  }
}
