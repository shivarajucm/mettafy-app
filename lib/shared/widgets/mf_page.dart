import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../core/design_system/design_system.dart';
import '../../core/i18n/i18n.dart';
import 'mf_button.dart';
import 'mf_pressable.dart';

/// Phone top bar (.pt): back, title, actions. Sits under the status bar.
class MfTopBar extends StatelessWidget {
  const MfTopBar({
    super.key,
    this.title,
    this.titleWidget,
    this.onBack,
    this.showBack = true,
    this.actions = const [],
    this.light = false,
    this.backIcon = Symbols.arrow_back,
    this.backLabel,
  });

  final String? title;
  final Widget? titleWidget;
  final VoidCallback? onBack;
  final bool showBack;
  final List<Widget> actions;

  /// White icons for immersive screens.
  final bool light;
  final IconData backIcon;

  /// Defaults to "Back".
  final String? backLabel;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : null;
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: SizedBox(
        height: 44,
        child: Row(
          children: [
            if (showBack)
              MfIconButton(
                icon: backIcon,
                label: backLabel ?? context.l10n.commonBack,
                color: color,
                variant: light
                    ? MfIconButtonVariant.glass
                    : MfIconButtonVariant.plain,
                onPressed:
                    onBack ??
                    () {
                      if (context.canPop()) {
                        context.pop();
                      } else {
                        context.go('/home');
                      }
                    },
              )
            else
              const SizedBox(width: 8),
            const SizedBox(width: 4),
            Expanded(
              child:
                  titleWidget ??
                  (title == null
                      ? const SizedBox.shrink()
                      : Semantics(
                          header: true,
                          child: Text(
                            title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.type.section.copyWith(color: color),
                          ),
                        )),
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}

/// Standard phone page: safe area, optional top bar, scrolling body with
/// 20 px margins and 16 px rhythm, and an optional sticky footer (.pf).
class MfPhonePage extends StatelessWidget {
  const MfPhonePage({
    super.key,
    this.topBar,
    required this.children,
    this.footer,
    this.padding = const EdgeInsets.fromLTRB(20, 8, 20, 24),
    this.gap = 16,
    this.background,
    this.controller,
    this.crossAxisAlignment = CrossAxisAlignment.stretch,
  });

  final Widget? topBar;
  final List<Widget> children;
  final Widget? footer;
  final EdgeInsetsGeometry padding;
  final double gap;
  final Color? background;
  final ScrollController? controller;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background ?? context.mf.bg,
      child: SafeArea(
        bottom: footer != null,
        child: Column(
          children: [
            ?topBar,
            Expanded(
              child: SingleChildScrollView(
                controller: controller,
                padding: padding,
                child: Column(
                  crossAxisAlignment: crossAxisAlignment,
                  children: [
                    for (var i = 0; i < children.length; i++) ...[
                      if (i > 0) SizedBox(height: gap),
                      children[i],
                    ],
                  ],
                ),
              ),
            ),
            if (footer != null)
              Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                decoration: BoxDecoration(color: background ?? context.mf.bg),
                child: footer,
              ),
          ],
        ),
      ),
    );
  }
}

/// Wide-screen page header: eyebrow / title / subtitle with actions.
class MfPageHeader extends StatelessWidget {
  const MfPageHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.eyebrow,
    this.actions = const [],
    this.breadcrumbs,
    this.onBreadcrumbTap,
  });

  final String title;
  final String? subtitle;
  final String? eyebrow;
  final List<Widget> actions;
  final List<String>? breadcrumbs;
  final void Function(int index)? onBreadcrumbTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Wrap(
      spacing: 16,
      runSpacing: 16,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (breadcrumbs != null) ...[
                MfBreadcrumbs(breadcrumbs!, onTap: onBreadcrumbTap),
                const SizedBox(height: 8),
              ],
              if (eyebrow != null) ...[
                Text(
                  eyebrow!.toUpperCase(),
                  style: context.type.eyebrow.copyWith(color: c.pri),
                ),
                const SizedBox(height: 6),
              ],
              Semantics(
                header: true,
                child: Text(title, style: context.type.h1),
              ),
              if (subtitle != null) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle!,
                  style: context.type.body.copyWith(color: c.tx2),
                ),
              ],
            ],
          ),
        ),
        if (actions.isNotEmpty)
          Wrap(spacing: 8, runSpacing: 8, children: actions),
      ],
    );
  }
}

/// Breadcrumbs: last item bold, chevrons between.
class MfBreadcrumbs extends StatelessWidget {
  const MfBreadcrumbs(this.items, {super.key, this.onTap});
  final List<String> items;
  final void Function(int index)? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.mf;
    return Semantics(
      label: context.l10n.commonBreadcrumb,
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) MfIcon(Symbols.chevron_right, size: 16, color: c.tx2),
            i == items.length - 1
                ? Text(
                    items[i],
                    style: context.type.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  )
                : MfPressable(
                    onTap: onTap == null ? null : () => onTap!(i),
                    pressScale: 1,
                    child: Text(
                      items[i],
                      style: context.type.bodySmall.copyWith(color: c.tx2),
                    ),
                  ),
          ],
        ],
      ),
    );
  }
}
