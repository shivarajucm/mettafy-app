import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../tokens/mf_colors.dart';
import '../tokens/mf_layout.dart';
import '../tokens/mf_motion.dart';
import '../tokens/mf_typography.dart';

/// Builds Material 3 [ThemeData] from Mettafy tokens. Stock Material widgets
/// (dialogs, date pickers, scrollbars, snackbars) inherit the same palette,
/// while Mettafy widgets read tokens directly through `context.mf`.
abstract final class MfTheme {
  static ThemeData light() => _build(MfColors.light, Brightness.light);
  static ThemeData dark() => _build(MfColors.dark, Brightness.dark);

  static ThemeData _build(MfColors c, Brightness b) {
    final type = MfType.of(c.tx);
    final scheme = ColorScheme(
      brightness: b,
      primary: c.pri,
      onPrimary: c.onpri,
      primaryContainer: c.soft,
      onPrimaryContainer: c.pri,
      secondary: c.vio,
      onSecondary: c.onpri,
      secondaryContainer: c.slav,
      onSecondaryContainer: c.pri,
      tertiary: c.cy,
      onTertiary: c.inv,
      tertiaryContainer: c.scy,
      onTertiaryContainer: c.cyt,
      error: c.err,
      onError: c.inv,
      errorContainer: c.errs,
      onErrorContainer: c.errt,
      surface: c.sf,
      onSurface: c.tx,
      onSurfaceVariant: c.tx2,
      surfaceContainerLowest: c.sf,
      surfaceContainerLow: c.sf,
      surfaceContainer: c.sf2,
      surfaceContainerHigh: c.el,
      surfaceContainerHighest: c.sf2,
      outline: c.bd2,
      outlineVariant: c.bd,
      shadow: const Color(0xFF171A2B),
      scrim: c.scrim,
      inverseSurface: c.tx,
      onInverseSurface: c.bg,
      inversePrimary: c.lav,
    );

    final overlay = b == Brightness.dark
        ? SystemUiOverlayStyle.light.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: c.sf,
          )
        : SystemUiOverlayStyle.dark.copyWith(
            statusBarColor: Colors.transparent,
            systemNavigationBarColor: c.sf,
          );

    return ThemeData(
      useMaterial3: true,
      brightness: b,
      colorScheme: scheme,
      scaffoldBackgroundColor: c.bg,
      canvasColor: c.bg,
      textTheme: type.toTextTheme(),
      extensions: [c, type],
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: c.sf2,
      focusColor: c.fc.withValues(alpha: .18),
      dividerTheme: DividerThemeData(color: c.bd, thickness: 1, space: 1),
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        foregroundColor: c.tx,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: overlay,
        titleTextStyle: type.section,
      ),
      iconTheme: IconThemeData(color: c.tx, size: 24, weight: 300),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: c.tx,
          borderRadius: BorderRadius.circular(8),
        ),
        textStyle: type.caption.copyWith(
          color: c.bg,
          fontWeight: FontWeight.w500,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        waitDuration: const Duration(milliseconds: 400),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: c.tx,
        contentTextStyle: type.body.copyWith(
          color: c.bg,
          fontWeight: FontWeight.w500,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MfRadius.control),
        ),
        elevation: 0,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.el,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(MfRadius.modal),
        ),
        titleTextStyle: type.h3,
        contentTextStyle: type.body.copyWith(color: c.tx2),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.el,
        surfaceTintColor: Colors.transparent,
        modalBarrierColor: c.scrim,
        showDragHandle: false,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(MfRadius.sheet),
          ),
        ),
      ),
      scrollbarTheme: ScrollbarThemeData(
        thumbColor: WidgetStatePropertyAll(c.bd2),
        radius: const Radius.circular(8),
        thickness: const WidgetStatePropertyAll(6),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.pri,
        linearTrackColor: c.sf2,
        circularTrackColor: c.sf2,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: c.pri,
        selectionColor: c.pri.withValues(alpha: .22),
        selectionHandleColor: c.pri,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _MfPageTransitions(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: _MfPageTransitions(),
          TargetPlatform.windows: _MfPageTransitions(),
          TargetPlatform.linux: _MfPageTransitions(),
          TargetPlatform.fuchsia: _MfPageTransitions(),
        },
      ),
    );
  }
}

/// Screen transition: 280 ms, content fades in while rising 12 px.
/// Reduced motion collapses this to a 100 ms cross-fade.
class _MfPageTransitions extends PageTransitionsBuilder {
  const _MfPageTransitions();

  @override
  Duration get transitionDuration => MfMotion.screen;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final fade = CurvedAnimation(parent: animation, curve: MfMotion.enter);
    if (reduce) return FadeTransition(opacity: animation, child: child);
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(
        position: Tween(
          begin: const Offset(0, .02),
          end: Offset.zero,
        ).animate(fade),
        child: child,
      ),
    );
  }
}
