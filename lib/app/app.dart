import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/accessibility/a11y_prefs.dart';
import '../core/design_system/design_system.dart';
import '../core/i18n/i18n.dart';
import '../core/session/app_session.dart';
import '../features/profile/data/preferences_repository.dart'
    show profilePrefsSyncProvider;
import 'router/app_router.dart';

class MettafyApp extends ConsumerStatefulWidget {
  const MettafyApp({super.key});

  @override
  ConsumerState<MettafyApp> createState() => _MettafyAppState();
}

class _MettafyAppState extends ConsumerState<MettafyApp> {
  @override
  void initState() {
    super.initState();
    _apply(ref.read(languageProvider));
  }

  /// Points the context-free strings (`l10n`) and the type scale at the new
  /// language before anything rebuilds.
  void _apply(AppLanguage l) {
    setCurrentLanguage(l);
    MfType.complexScript = !const {
      'en',
      'es',
      'fr',
      'pt',
      'sw',
      'ru',
    }.contains(l.code);
  }

  /// Many widgets are `const` or read [l10n] without a BuildContext, so they
  /// would not notice a language change by themselves: mark the whole tree
  /// for rebuild (state, scroll positions and the current route are kept).
  void _rebuildAll() {
    void mark(Element e) {
      e.markNeedsBuild();
      e.visitChildren(mark);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) (context as Element).visitChildren(mark);
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(routerProvider);
    // Restores saved accessibility settings on sign-in, resets on sign-out.
    ref.watch(profilePrefsSyncProvider);
    ref.listen<AppLanguage>(languageProvider, (prev, next) {
      if (prev == next) return;
      _apply(next);
      _rebuildAll();
    });
    final language = ref.watch(languageProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      locale: language.locale,
      supportedLocales: [for (final l in AppLanguage.values) l.locale],
      localizationsDelegates: const [
        L10n.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      debugShowCheckedModeBanner: false,
      theme: MfTheme.light(),
      darkTheme: MfTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      themeAnimationDuration: MfMotion.screen,
      themeAnimationCurve: MfMotion.standard,
      routerConfig: router,
      // In-app accessibility settings layer on top of the device's own.
      builder: (context, child) {
        final a11y = ref.watch(a11yPrefsProvider);
        final mq = MediaQuery.of(context);
        final system = mq.textScaler.scale(1);
        return MediaQuery(
          data: mq.copyWith(
            textScaler: TextScaler.linear(
              (system * a11y.textScale).clamp(0.8, 2.4),
            ),
            disableAnimations: mq.disableAnimations || a11y.reduceMotion,
            highContrast: mq.highContrast || a11y.highContrast,
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
