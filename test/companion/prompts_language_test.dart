import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/core/i18n/i18n.dart';
import 'package:mettafy/features/companion/data/companion_repository.dart';

/// Holds the language in memory (the real controller reads the session).
class _Lang extends LanguageController {
  @override
  AppLanguage build() => AppLanguage.kannada;

  @override
  Future<void> set(AppLanguage l) async => state = l;
}

/// Bug: after changing the language in Settings, the companion's quick
/// replies stayed in the old language until a message was sent. Tapping one
/// sent the old language while the reply came back in the new one.
void main() {
  test('quick replies follow a language change straight away', () async {
    final c = ProviderContainer(
      overrides: [languageProvider.overrideWith(_Lang.new)],
    );
    addTearDown(c.dispose);
    final kn = lookupL10n(AppLanguage.kannada.locale);
    final en = lookupL10n(AppLanguage.english.locale);
    expect(kn.compPromptCantSwitchOff, isNot(en.compPromptCantSwitchOff));

    c.listen(suggestedPromptsProvider, (_, _) {});
    expect(c.read(suggestedPromptsProvider).first, kn.compPromptCantSwitchOff);

    // Settings → English, with no chat activity in between.
    await c.read(languageProvider.notifier).set(AppLanguage.english);
    expect(c.read(suggestedPromptsProvider), [
      en.compPromptCantSwitchOff,
      en.compPromptPlanTomorrow,
      en.compPromptFeelingLow,
    ]);
  });
}
