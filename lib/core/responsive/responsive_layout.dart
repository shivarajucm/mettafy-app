import 'package:flutter/widgets.dart';

import 'breakpoints.dart';

/// Chooses the mobile or web (tablet/desktop) layout of a screen.
///
/// Each feature screen keeps its phone layout in `presentation/mobile/` and its
/// wide layout in `presentation/web/`; the entry widget in the feature root
/// only decides which to show. [tablet] falls back to [web].
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.web,
    this.tablet,
  });

  final WidgetBuilder mobile;
  final WidgetBuilder web;
  final WidgetBuilder? tablet;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final width = box.maxWidth.isFinite
            ? box.maxWidth
            : MediaQuery.sizeOf(context).width;
        // Decide from the full window, not from the content area beside the
        // sidebar, so a screen doesn't flip to phone layout inside a shell.
        final s = MfBreakpoints.of(MediaQuery.sizeOf(context).width);
        if (s == MfSize.phone || width < 560) return mobile(context);
        if (s == MfSize.tablet && tablet != null) return tablet!(context);
        return web(context);
      },
    );
  }
}

/// Picks a value per size class.
T responsive<T>(
  BuildContext context, {
  required T phone,
  T? tablet,
  required T desktop,
}) {
  return switch (context.mfSize) {
    MfSize.phone => phone,
    MfSize.tablet => tablet ?? desktop,
    MfSize.desktop => desktop,
  };
}

/// Centers content and caps it at the content max width.
class MfContentWidth extends StatelessWidget {
  const MfContentWidth({super.key, required this.child, this.max});

  final Widget child;
  final double? max;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final cap =
        max ??
        (w >= MfBreakpoints.wide
            ? MfBreakpoints.contentMaxWide
            : MfBreakpoints.contentMax);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: cap),
        child: child,
      ),
    );
  }
}

/// Auto-fitting grid: columns = how many [minItemWidth] cards fit.
class MfAutoGrid extends StatelessWidget {
  const MfAutoGrid({
    super.key,
    required this.children,
    this.minItemWidth = MfBreakpoints.cardMin,
    this.gap = 24,
    this.maxColumns = 4,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double gap;
  final int maxColumns;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        final fit = ((box.maxWidth + gap) / (minItemWidth + gap)).floor().clamp(
          1,
          maxColumns,
        );
        // Balance rows (4 items in 3 columns → 2 × 2, never 3 + 1).
        final rows = children.isEmpty ? 1 : (children.length / fit).ceil();
        final cols = children.isEmpty ? fit : (children.length / rows).ceil();
        final itemW = (box.maxWidth - gap * (cols - 1)) / cols;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final c in children) SizedBox(width: itemW, child: c),
          ],
        );
      },
    );
  }
}
