import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../shared/widgets/widgets.dart';
import '../shared/notification_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// MOB / Notifications — filter chips, "New" and "Earlier" groups.
class NotificationsMobile extends StatelessWidget {
  const NotificationsMobile({super.key, required this.view});
  final NotificationsView view;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return MfPhonePage(
      topBar: MfTopBar(
        title: l.homeNotifications,
        actions: [
          MfIconButton(
            icon: Symbols.done_all,
            label: l.homeMarkAllRead,
            onPressed: view.unreadCount == 0 ? null : view.onMarkAllRead,
          ),
          MfIconButton(
            icon: Symbols.settings,
            label: l.homeNotificationSettings,
            onPressed: view.onSettings,
          ),
        ],
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 96),
      gap: 24,
      children: [
        MfRise(child: NotificationFilter(view: view)),
        if (view.loading || view.error != null)
          MfRise(index: 1, child: NotificationsStatus(view: view)),
        if (view.isEmpty)
          MfRise(index: 1, child: NotificationsEmpty(view: view)),
        if (view.fresh.isNotEmpty)
          MfRise(
            index: 1,
            child: NotificationGroup(
              title: l.homeNotificationsNew,
              items: view.fresh,
              isUnread: view.isUnread,
              onOpen: view.onOpen,
            ),
          ),
        if (view.earlier.isNotEmpty)
          MfRise(
            index: 2,
            child: NotificationGroup(
              title: l.homeNotificationsEarlier,
              items: view.earlier,
              isUnread: view.isUnread,
              onOpen: view.onOpen,
            ),
          ),
        const MfRise(index: 3, child: NotificationPrivacyNote()),
      ],
    );
  }
}
