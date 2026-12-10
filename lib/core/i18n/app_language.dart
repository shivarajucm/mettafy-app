import 'package:flutter/widgets.dart';

/// Languages the consumer app is offered in. Names are written in their own
/// script. The code is stored as `profile["language"]` and sent to the API
/// as `Accept-Language`, so the companion replies in the same language.
///
/// India: the ten most spoken first languages (Census 2011), then English.
/// Global: seven widely spoken languages.
enum AppLanguage {
  english('en', 'English', 'English'),
  hindi('hi', 'हिन्दी', 'Hindi'),
  bengali('bn', 'বাংলা', 'Bengali'),
  marathi('mr', 'मराठी', 'Marathi'),
  telugu('te', 'తెలుగు', 'Telugu'),
  tamil('ta', 'தமிழ்', 'Tamil'),
  gujarati('gu', 'ગુજરાતી', 'Gujarati'),
  urdu('ur', 'اردو', 'Urdu', rtl: true),
  kannada('kn', 'ಕನ್ನಡ', 'Kannada'),
  odia('or', 'ଓଡ଼ିଆ', 'Odia'),
  malayalam('ml', 'മലയാളം', 'Malayalam'),
  chinese('zh', '简体中文', 'Chinese (Simplified)'),
  spanish('es', 'Español', 'Spanish'),
  arabic('ar', 'العربية', 'Arabic', rtl: true),
  french('fr', 'Français', 'French'),
  portuguese('pt', 'Português', 'Portuguese'),
  russian('ru', 'Русский', 'Russian'),
  swahili('sw', 'Kiswahili', 'Swahili');

  const AppLanguage(
    this.code,
    this.native,
    this.englishName, {
    this.rtl = false,
  });

  /// ISO 639-1 code.
  final String code;

  /// The name in the language itself.
  final String native;
  final String englishName;

  /// Written right to left (the whole layout mirrors).
  final bool rtl;

  Locale get locale => Locale(code);

  static AppLanguage? fromCode(Object? code) {
    if (code is! String || code.isEmpty) return null;
    final c = code.split(RegExp('[-_]')).first.toLowerCase();
    for (final l in values) {
      if (l.code == c) return l;
    }
    return null;
  }

  static final indian = values.sublist(0, 11);
  static final global = values.sublist(11);
}
