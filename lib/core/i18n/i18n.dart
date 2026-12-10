import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:intl/number_symbols.dart';
import 'package:intl/number_symbols_data.dart';

import '../../l10n/gen/l10n.dart';
import 'app_language.dart';

export '../../l10n/gen/l10n.dart';
export 'app_language.dart';
export 'language_controller.dart';

/// App strings.
///
/// In widgets prefer `context.l10n.someKey`. Code with no BuildContext
/// (enum labels, model getters, repositories) uses the global [l10n], which
/// follows the language the app is showing; the app rebuilds every widget
/// when the language changes, so both stay in step.
extension L10nContext on BuildContext {
  L10n get l10n => L10n.of(this);
}

L10n _current = lookupL10n(const Locale('en'));
AppLanguage _language = AppLanguage.english;

/// Strings for the current language, usable anywhere.
L10n get l10n => _current;

/// The language the app is showing.
AppLanguage get currentLanguage => _language;

/// Called by the app root only.
/// Also makes `DateFormat` / `NumberFormat` without an explicit locale
/// follow the app language (data loaded in `main()`).
void setCurrentLanguage(AppLanguage language) {
  _language = language;
  _current = lookupL10n(language.locale);
  Intl.defaultLocale = language.code;
}

/// Locale-aware stand-ins for the design's English date patterns. English
/// keeps the exact pattern (the design's look); every other language gets
/// its own order and punctuation for the same fields (CLDR skeletons).
DateFormat localDate(String englishPattern) {
  if (_language == AppLanguage.english) return DateFormat(englishPattern);
  return switch (englishPattern) {
    'd MMM' => DateFormat.MMMd(),
    'd MMM y' || 'd MMM yyyy' => DateFormat.yMMMd(),
    'd MMMM' => DateFormat.MMMMd(),
    'EEEE, d MMMM' || 'EEEE d MMMM' => DateFormat.MMMMEEEEd(),
    'EEEE, d MMMM y' => DateFormat.yMMMMEEEEd(),
    'EEE d MMM' => DateFormat.MMMEd(),
    'MMMM y' || 'MMMM yyyy' => DateFormat.yMMMM(),
    'h:mm a' || 'h:mm' => DateFormat.jm(),
    'EEE d MMM, h:mm a' => DateFormat.MMMEd().add_jm(),
    'd MMM, HH:mm' => DateFormat.MMMd().add_Hm(),
    _ => DateFormat(englishPattern),
  };
}

/// Product decision: numbers are always written with 0–9, in every language.
/// Bengali and Marathi would otherwise format dates and numbers with their
/// own digits (৭, ७) while the translated text uses 0–9. Call once at start.
void useLatinDigits() {
  for (final l in AppLanguage.values) {
    DateFormat.useNativeDigitsByDefaultFor(l.code, false);
    final s = numberFormatSymbols[l.code];
    if (s is NumberSymbols && s.ZERO_DIGIT != '0') {
      numberFormatSymbols[l.code] = NumberSymbols(
        NAME: s.NAME,
        DECIMAL_SEP: s.DECIMAL_SEP,
        GROUP_SEP: s.GROUP_SEP,
        PERCENT: s.PERCENT,
        ZERO_DIGIT: '0',
        PLUS_SIGN: s.PLUS_SIGN,
        MINUS_SIGN: s.MINUS_SIGN,
        EXP_SYMBOL: s.EXP_SYMBOL,
        PERMILL: s.PERMILL,
        INFINITY: s.INFINITY,
        NAN: s.NAN,
        DECIMAL_PATTERN: s.DECIMAL_PATTERN,
        SCIENTIFIC_PATTERN: s.SCIENTIFIC_PATTERN,
        PERCENT_PATTERN: s.PERCENT_PATTERN,
        CURRENCY_PATTERN: s.CURRENCY_PATTERN,
        DEF_CURRENCY_CODE: s.DEF_CURRENCY_CODE,
      );
    }
  }
}
