import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/notification_parts.dart';
import '../../../../core/i18n/i18n.dart';

/// WEB / Notifications — page header with actions, groups in cards.
class NotificationsWeb extends StatelessWidget {
  const NotificationsWeb({super.key, required this.view});
  final NotificationsView view;

  @override
  Widget build(BuildContext context) {
    final pad = MfBreakpoints.margin(context.mfSize);
    final l = context.l10n;
    return SingleChildScrollView(
      padding: EdgeInsets.all(pad),
      child: MfContentWidth(
        max: 880,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.homeNotifications,
                subtitle: view.unreadCount == 0
                    ? l.homeAllCaughtUpSentence
                    : l.homeNewSinceLastLooked(view.unreadCount),
                actions: [
                  MfButton.secondary(
                    label: l.homeMarkAllRead,
                    icon: Symbols.done_all,
                    onPressed: view.unreadCount == 0
                        ? null
                        : view.onMarkAllRead,
                  ),
                  MfIconButton(
                    icon: Symbols.settings,
                    label: l.homeNotificationSettings,
                    variant: MfIconButtonVariant.surface,
                    onPressed: view.onSettings,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            MfRise(index: 1, child: NotificationFilter(view: view)),
            const SizedBox(height: 24),
            if (view.loading || view.error != null) ...[
              MfRise(index: 2, child: NotificationsStatus(view: view)),
              const SizedBox(height: 24),
            ],
            if (view.isEmpty)
              MfRise(index: 2, child: NotificationsEmpty(view: view)),
            if (view.fresh.isNotEmpty) ...[
              MfRise(
                index: 2,
                child: NotificationGroup(
                  title: l.homeNotificationsNew,
                  card: true,
                  items: view.fresh,
                  isUnread: view.isUnread,
                  onOpen: view.onOpen,
                ),
              ),
              const SizedBox(height: 24),
            ],
            if (view.earlier.isNotEmpty) ...[
              MfRise(
                index: 3,
                child: NotificationGroup(
                  title: l.homeNotificationsEarlier,
                  card: true,
                  items: view.earlier,
                  isUnread: view.isUnread,
                  onOpen: view.onOpen,
                ),
              ),
              const SizedBox(height: 24),
            ],
            const MfRise(index: 4, child: NotificationPrivacyNote()),
          ],
        ),
      ),
    );
  }
}
