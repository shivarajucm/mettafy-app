import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import '../../core/responsive/breakpoints.dart';
import '../../core/session/app_session.dart';
import '../../shared/widgets/widgets.dart';
import '../router/routes.dart';
import 'nav_destinations.dart';

/// Phone bottom navigation (.nav): 64 + safe area. The active item gets a
/// filled icon on a 56 × 28 soft pill that slides between items in 200 ms.
class MfBottomNav extends StatelessWidget {
  const MfBottomNav({super.key, required this.items, required this.location});

  final List<NavDestination> items;
  final String location;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final active = items.indexWhere((d) => d.isActive(location));
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Semantics(
      container: true,
      label: context.l10n.shellNavPrimary,
      child: Container(
        decoration: BoxDecoration(
          color: c.sf,
          border: Border(top: BorderSide(color: c.bd)),
        ),
        padding: EdgeInsets.fromLTRB(8, 8, 8, bottom > 0 ? bottom : 12),
        child: LayoutBuilder(
          builder: (context, box) {
            final w = box.maxWidth / items.length;
            return SizedBox(
              height: 52,
              child: Stack(
                children: [
                  if (active >= 0)
                    AnimatedPositionedDirectional(
                      duration: context.motion(MfMotion.component),
                      curve: MfMotion.standard,
                      start: w * active + (w - 56) / 2,
                      top: 3,
                      child: Container(
                        width: 56,
                        height: 28,
                        decoration: BoxDecoration(
                          color: c.soft,
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                    ),
                  Row(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        SizedBox(
                          width: w,
                          child: MfPressable(
                            onTap: () => context.go(items[i].route),
                            selected: i == active,
                            semanticLabel: items[i].label,
                            pressScale: .96,
                            child: SizedBox(
                              height: 52,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 28,
                                    child: Center(
                                      child: MfIcon(
                                        items[i].icon,
                                        fill: i == active,
                                        color: i == active ? c.pri : c.tx2,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    items[i].label,
                                    style: context.type.nav.copyWith(
                                      color: i == active ? c.pri : c.tx2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Sidebar (256) that collapses to the 72 px rail below 1100 px.
class MfSidebar extends StatelessWidget {
  const MfSidebar({
    super.key,
    required this.items,
    required this.location,
    required this.collapsed,
    this.roleLabel,
    this.footer = const [],
  });

  final List<NavDestination> items;
  final String location;
  final bool collapsed;
  final String? roleLabel;
  final List<Widget> footer;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    // Longest matching route wins (so /explore/routine beats /explore).
    NavDestination? best;
    for (final d in items) {
      if (d.isActive(location) &&
          (best == null || d.route.length > best.route.length)) {
        best = d;
      }
    }
    return Semantics(
      container: true,
      label: context.l10n.shellNavMain,
      child: AnimatedContainer(
        duration: context.motion(MfMotion.component),
        curve: MfMotion.standard,
        width: collapsed ? 72 : 256,
        decoration: BoxDecoration(
          color: c.sf,
          border: BorderDirectional(end: BorderSide(color: c.bd)),
        ),
        child: SafeArea(
          left: !context.isRtl,
          right: context.isRtl,
          child: Column(
            crossAxisAlignment: collapsed
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  collapsed ? 0 : 20,
                  20,
                  12,
                  16,
                ),
                child: SizedBox(
                  height: 36,
                  child: Row(
                    mainAxisAlignment: collapsed
                        ? MainAxisAlignment.center
                        : MainAxisAlignment.start,
                    children: [
                      const MfMark(size: 32),
                      if (!collapsed) ...[
                        const SizedBox(width: 8),
                        const ExcludeSemantics(child: MfWordmark()),
                        if (roleLabel != null) ...[
                          const SizedBox(width: 8),
                          Flexible(
                            child: MfBadge(roleLabel!, tone: MfTone.cyan),
                          ),
                        ],
                      ],
                    ],
                  ),
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: collapsed ? 0 : 12),
                  children: [
                    // No gaps between items: each item's hover area
                    // includes its share of the spacing, so moving down
                    // the list never passes through a dead zone.
                    for (final d in items)
                      Center(
                        widthFactor: collapsed ? null : 1,
                        child: MfSidebarItem(
                          destination: d,
                          active: identical(d, best),
                          collapsed: collapsed,
                        ),
                      ),
                  ],
                ),
              ),
              ...footer,
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class MfSidebarItem extends StatelessWidget {
  const MfSidebarItem({
    super.key,
    required this.destination,
    required this.active,
    required this.collapsed,
    this.onTap,
    this.tone,
  });

  final NavDestination destination;
  final bool active;
  final bool collapsed;
  final VoidCallback? onTap;
  final Color? tone;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    final item = MfPressable(
      onTap: onTap ?? () => context.go(destination.route),
      selected: active,
      pressScale: .98,
      semanticLabel: destination.label,
      borderRadius: BorderRadius.circular(10),
      // The 2 px above and below are part of the hit area (see MfSidebar).
      builder: (context, s, child) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        // Hover shows and hides instantly: fading it made two neighbouring
        // items flicker as the pointer moved between them.
        child: Container(
          width: collapsed ? 44 : double.infinity,
          height: collapsed ? 44 : 40,
          padding: EdgeInsets.symmetric(horizontal: collapsed ? 0 : 12),
          decoration: BoxDecoration(
            color: active
                ? c.soft
                : (s.hovered ? c.sf2 : c.sf2.withValues(alpha: 0)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: child,
        ),
      ),
      child: Row(
        mainAxisAlignment: collapsed
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          MfIcon(
            destination.icon,
            size: 20,
            fill: active,
            color: tone ?? (active ? c.pri : c.tx2),
          ),
          if (!collapsed) ...[
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                destination.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.type.body.copyWith(
                  fontSize: 14,
                  height: 20 / 14,
                  fontWeight: FontWeight.w500,
                  color: tone ?? (active ? c.pri : c.tx2),
                ),
              ),
            ),
          ],
        ],
      ),
    );
    return collapsed ? Tooltip(message: destination.label, child: item) : item;
  }
}

/// Desktop / tablet top bar (.top): search, date, notifications, profile.
class MfDesktopTopBar extends ConsumerWidget {
  const MfDesktopTopBar({
    super.key,
    this.searchHint,
    this.profileRoute = Routes.profile,
    this.notificationsRoute = Routes.notifications,
    this.leading,
    this.initials,
  });

  /// Overrides the signed-in person's initials (workspace identities).
  final String? initials;

  /// Defaults to "Search sessions, results, people".
  final String? searchHint;
  final String profileRoute;
  final String? notificationsRoute;
  final Widget? leading;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final session = ref.watch(sessionProvider);
    final wide = context.isDesktop;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: wide ? 32 : 24, vertical: 12),
      decoration: BoxDecoration(
        color: c.sf,
        border: Border(bottom: BorderSide(color: c.bd)),
      ),
      child: SafeArea(
        bottom: false,
        left: context.isRtl,
        right: !context.isRtl,
        child: Row(
          children: [
            if (leading != null) ...[leading!, const SizedBox(width: 12)],
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: SizedBox(
                width: wide ? 380 : 260,
                child: MfSearchField(
                  hint: searchHint ?? l.shellSearchHint,
                  dense: true,
                ),
              ),
            ),
            const Spacer(),
            if (wide)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Text(
                  (currentLanguage == AppLanguage.english
                          ? localDate('EEEE, d MMMM')
                          : DateFormat.MMMMEEEEd())
                      .format(DateTime.now()),
                  style: context.type.bodySmall.copyWith(color: c.tx2),
                ),
              ),
            MfIconButton(
              icon:
                  ref.watch(themeModeProvider) == ThemeMode.dark ||
                      (ref.watch(themeModeProvider) == ThemeMode.system &&
                          context.isDark)
                  ? Symbols.light_mode
                  : Symbols.dark_mode,
              label: l.shellSwitchTheme,
              onPressed: () => ref
                  .read(themeModeProvider.notifier)
                  .toggle(Theme.of(context).brightness),
            ),
            if (notificationsRoute != null)
              MfIconButton(
                icon: Symbols.notifications,
                label: l.shellNotifications,
                badge: true,
                onPressed: () => context.go(notificationsRoute!),
              ),
            const SizedBox(width: 8),
            MfPressable(
              onTap: () => context.go(profileRoute),
              semanticLabel: l.shellYourProfile,
              borderRadius: BorderRadius.circular(999),
              child: MfAvatar(initials ?? session.initials, size: 36),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Need help right now?" — the safety entry that is never hidden behind a
/// subscription. Sits at the foot of every consumer sidebar.
class MfHelpNowItem extends StatelessWidget {
  const MfHelpNowItem({super.key, required this.collapsed});
  final bool collapsed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: collapsed ? 0 : 12),
      child: MfSidebarItem(
        destination: NavDestination(
          Symbols.emergency,
          context.l10n.shellUrgentHelp,
          Routes.crisis,
        ),
        active: false,
        collapsed: collapsed,
        tone: context.mf.errt,
        onTap: () => context.push(Routes.crisis),
      ),
    );
  }
}
