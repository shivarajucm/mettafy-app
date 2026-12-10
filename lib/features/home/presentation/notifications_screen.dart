import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../app/router/routes.dart';
import '../../../core/api/api_client.dart';
import '../../../core/responsive/responsive_layout.dart';
import '../../../shared/widgets/widgets.dart';
import '../data/home_repository.dart';
import 'mobile/notifications_mobile.dart';
import 'shared/notification_parts.dart';
import 'web/notifications_web.dart';
import '../../../core/i18n/i18n.dart';

/// Route `/notifications` · reads [notificationsProvider]. Opening a row
/// marks it read and follows its link; "Mark all as read" clears the dots.
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  /// Unread when this visit started: they stay under "New" after reading,
  /// so rows don't jump between groups while the person reads.
  Set<String>? _freshIds;
  bool _unreadOnly = false;

  @override
  void initState() {
    super.initState();
    // Always show the latest when the page opens.
    Future.microtask(() {
      if (mounted) ref.invalidate(notificationsProvider);
    });
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } on ApiException catch (e) {
      if (mounted) showMfToast(context, e.message, icon: Symbols.error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(notificationsProvider);
    final n = ref.read(notificationsProvider.notifier);
    final all = async.value ?? const <AppNotification>[];
    if (async.hasValue && !async.isLoading) {
      _freshIds ??= {
        for (final x in all)
          if (x.unread) x.id,
      };
    }
    final freshIds = _freshIds ?? const <String>{};
    bool isUnread(AppNotification x) => x.unread;
    bool isFresh(AppNotification x) => x.unread || freshIds.contains(x.id);
    final shown = _unreadOnly ? all.where(isUnread).toList() : all;

    final view = NotificationsView(
      fresh: shown.where(isFresh).toList(),
      earlier: shown.where((x) => !isFresh(x)).toList(),
      unreadCount: all.where(isUnread).length,
      unreadOnly: _unreadOnly,
      isUnread: isUnread,
      loading: !async.hasValue && async.isLoading,
      error: async.hasError && !async.hasValue
          ? (async.error is ApiException
                ? (async.error! as ApiException).message
                : context.l10n.homeConnectionError)
          : null,
      onRetry: () => ref.invalidate(notificationsProvider),
      onOpen: (x) {
        if (x.unread) _run(() => n.markRead(x.id));
        if (x.route != null) context.go(x.route!);
      },
      onMarkAllRead: () => _run(n.markAllRead),
      onFilter: (v) => setState(() => _unreadOnly = v),
      onSettings: () => context.go(Routes.notificationSettings),
    );

    return ResponsiveLayout(
      mobile: (_) => NotificationsMobile(view: view),
      web: (_) => NotificationsWeb(view: view),
    );
  }
}
