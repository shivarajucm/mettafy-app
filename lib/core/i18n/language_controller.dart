import 'dart:ui' show PlatformDispatcher;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../session/app_session.dart';
import 'app_language.dart';

const _prefsKey = 'mf.language';

/// The language the app shows.
///
/// Signed in: the account's `profile["language"]`, so it follows the person
/// to every device. Signed out (welcome, sign-in, onboarding before the
/// account exists): the choice saved on this device, else the device's own
/// language when we offer it, else English.
class LanguageController extends Notifier<AppLanguage> {
  /// Read once in `main()` before the first frame.
  static AppLanguage? _saved;

  static Future<void> restore() async {
    try {
      final p = await SharedPreferences.getInstance();
      _saved = AppLanguage.fromCode(p.getString(_prefsKey));
    } catch (_) {}
  }

  static AppLanguage get _device {
    for (final l in PlatformDispatcher.instance.locales) {
      final m = AppLanguage.fromCode(l.languageCode);
      if (m != null) return m;
    }
    return AppLanguage.english;
  }

  @override
  AppLanguage build() {
    final fromAccount = ref.watch(
      sessionProvider.select(
        (s) => s.signedIn ? AppLanguage.fromCode(s.profile['language']) : null,
      ),
    );
    return fromAccount ?? _saved ?? _device;
  }

  /// Switches at once; saved on this device and, when signed in, to the
  /// account. Throws if the account save fails (the device choice stays).
  Future<void> set(AppLanguage l) async {
    if (l == state) return;
    state = l;
    _saved = l;
    try {
      final p = await SharedPreferences.getInstance();
      await p.setString(_prefsKey, l.code);
    } catch (_) {}
    if (ref.read(sessionProvider).signedIn) {
      await ref
          .read(sessionProvider.notifier)
          .updateProfile(profile: {'language': l.code});
    }
  }
}

final languageProvider = NotifierProvider<LanguageController, AppLanguage>(
  LanguageController.new,
);
