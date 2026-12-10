import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/session/app_session.dart';
import '../../shared/widgets/widgets.dart';
import '../router/routes.dart';
import 'nav_destinations.dart';
import 'shell_chrome.dart';

/// Shell for the professional and administrator workspaces.
///
/// Built for desktop and tablet; on a phone it degrades to an app bar and a
/// navigation drawer rather than breaking.
class WorkspaceShell extends ConsumerWidget {
  const WorkspaceShell({
    super.key,
    required this.child,
    required this.location,
    required this.role,
  });

  final Widget child;
  final String location;
  final AppRole role;

  List<NavDestination> get _items =>
      role == AppRole.admin ? adminNav : professionalNav;

  String get _roleLabel =>
      role == AppRole.admin ? l10n.shellRoleAdmin : l10n.shellRoleProfessional;

  String get _profileRoute =>
      role == AppRole.admin ? Routes.adminSettings : Routes.proSettings;

  String get _searchHint => role == AppRole.admin
      ? l10n.shellSearchHintAdmin
      : l10n.shellSearchHintPro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = context.mfSize;
    final footer = <Widget>[_SignOut(collapsed: size == MfSize.tablet)];

    if (size == MfSize.phone) {
      return Scaffold(
        backgroundColor: context.mf.bg,
        appBar: AppBar(
          backgroundColor: context.mf.sf,
          titleSpacing: 0,
          title: Row(
            children: [
              const MfMark(size: 28),
              const SizedBox(width: 8),
              MfBadge(_roleLabel, tone: MfTone.cyan),
            ],
          ),
          shape: Border(bottom: BorderSide(color: context.mf.bd)),
          actions: [
            MfIconButton(
              icon: Symbols.notifications,
              label: context.l10n.shellNotifications,
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        drawer: Drawer(
          backgroundColor: context.mf.sf,
          width: 280,
          shape: const RoundedRectangleBorder(),
          child: MfSidebar(
            items: _items,
            location: location,
            collapsed: false,
            roleLabel: _roleLabel,
            footer: footer,
          ),
        ),
        body: child,
      );
    }

    final collapsed = size == MfSize.tablet;
    return Scaffold(
      backgroundColor: context.mf.bg,
      body: Row(
        children: [
          MfSidebar(
            items: _items,
            location: location,
            collapsed: collapsed,
            roleLabel: _roleLabel,
            footer: footer,
          ),
          Expanded(
            child: Column(
              children: [
                MfDesktopTopBar(
                  searchHint: _searchHint,
                  profileRoute: _profileRoute,
                  notificationsRoute: null,
                  initials: ref.watch(sessionProvider).initials,
                ),
                Expanded(child: child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SignOut extends ConsumerWidget {
  const _SignOut({required this.collapsed});
  final bool collapsed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: collapsed ? 0 : 12),
      child: MfSidebarItem(
        destination: NavDestination(
          Symbols.logout,
          context.l10n.commonSignOut,
          Routes.welcome,
        ),
        active: false,
        collapsed: collapsed,
        onTap: () {
          ref.read(sessionProvider.notifier).signOut();
          context.go(Routes.welcome);
        },
      ),
    );
  }
}
