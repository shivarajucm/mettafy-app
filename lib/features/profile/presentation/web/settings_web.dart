import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../../app/router/routes.dart';
import '../../../../core/design_system/design_system.dart';
import '../../../../core/i18n/i18n.dart';
import '../../../../core/responsive/breakpoints.dart';
import '../../../../core/responsive/responsive_layout.dart';
import '../../../../shared/widgets/widgets.dart';
import '../shared/settings_sections.dart';

/// WEB / Settings — section list beside a detail pane. Sections with their
/// own route (privacy, consents…) change the URL; the rest live on
/// `/settings` and remember the selection.
class SettingsWeb extends ConsumerWidget {
  const SettingsWeb({super.key, this.section});

  /// Set when the page was opened on a section's own route.
  final SettingsSection? section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.mf;
    final l = context.l10n;
    final pad = MfBreakpoints.margin(context.mfSize);
    final SettingsSection current =
        section ?? ref.watch(settingsSectionProvider);

    void select(SettingsSection s) {
      if (s.route != null) {
        context.go(s.route!);
      } else {
        ref.read(settingsSectionProvider.notifier).set(s);
        if (section != null) context.go(Routes.settings);
      }
    }

    final list = MfCard(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final s in SettingsSection.values)
            _NavItem(
              section: s,
              selected: s == current,
              onTap: () => select(s),
            ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: MfDivider(),
          ),
          MfPressable(
            onTap: () => context.push(Routes.crisis),
            semanticLabel: l.profHelpNowAlwaysFree,
            pressScale: .99,
            borderRadius: BorderRadius.circular(MfRadius.dense),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    MfIcon(Symbols.emergency, size: 20, color: c.coralt),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l.profHelpNow,
                        style: context.type.label.copyWith(color: c.coralt),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    final detail = SingleChildScrollView(
      padding: EdgeInsetsDirectional.only(bottom: pad),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 760),
        child: AnimatedSwitcher(
          duration: context.motion(MfMotion.component),
          child: Column(
            key: ValueKey(current),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(current.label, style: context.type.h2),
              ),
              const SizedBox(height: 6),
              Text(
                current.intro,
                style: context.type.body.copyWith(color: c.tx2),
              ),
              const SizedBox(height: 24),
              settingsPanelFor(current),
            ],
          ),
        ),
      ),
    );

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(pad, pad, pad, 0),
      child: MfContentWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MfRise(
              child: MfPageHeader(
                title: l.profSettingsTitle,
                subtitle: l.profSettingsWebSubtitle,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: context.isDesktop ? 280 : 232,
                    child: SingleChildScrollView(
                      padding: EdgeInsetsDirectional.only(bottom: pad),
                      child: MfRise(index: 1, child: list),
                    ),
                  ),
                  SizedBox(width: context.isDesktop ? 32 : 20),
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.topStart,
                      child: detail,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.section,
    required this.selected,
    required this.onTap,
  });
  final SettingsSection section;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return MfPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: section.label,
      pressScale: .99,
      borderRadius: BorderRadius.circular(MfRadius.dense),
      builder: (context, s, child) => AnimatedContainer(
        duration: MfMotion.component,
        curve: MfMotion.standard,
        constraints: const BoxConstraints(minHeight: 44),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? c.soft
              : (s.hovered ? c.sf2 : c.sf2.withValues(alpha: 0)),
          borderRadius: BorderRadius.circular(MfRadius.dense),
        ),
        child: child,
      ),
      child: Row(
        children: [
          MfIcon(
            section.icon,
            size: 20,
            color: selected ? c.pri : c.tx2,
            fill: selected,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              section.label,
              style: context.type.label.copyWith(
                color: selected ? c.pri : c.tx,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
