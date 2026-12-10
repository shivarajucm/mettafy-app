import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mettafy/core/design_system/design_system.dart';
import 'package:mettafy/features/companion/data/companion_repository.dart';
import 'package:mettafy/shared/models/models.dart';

/// Companion suggestions are resolved against the published catalogue; a
/// slug the catalogue does not have shows no card (never a made-up one).
void main() {
  const breathing = Activity(
    id: 'breathing-reset',
    title: 'Breathing reset',
    category: ActivityCategory.breathing,
    minutes: 3,
    art: MfArt.breath,
    icon: Symbols.air,
  );

  test('finds a catalogue practice by its slug', () {
    final find = activityLookupIn(const [breathing]);
    expect(find('breathing-reset'), same(breathing));
  });

  test('unknown slugs, no slug, or no catalogue resolve to nothing', () {
    expect(activityLookupIn(const [breathing])('body-scan-sleep'), isNull);
    expect(activityLookupIn(const [breathing])(null), isNull);
    expect(activityLookupIn(const [])('breathing-reset'), isNull);
  });

  test('a turn from the API carries the catalogue practice and its reason', () {
    final turn = CompanionTurn.fromJson({
      'reply': {'text': 'Try this.'},
      'suggestion': {'slug': 'breathing-reset', 'reason': 'Short and calming.'},
    }, activities: activityLookupIn(const [breathing]));
    expect(turn.activity, same(breathing));
    expect(turn.reason, 'Short and calming.');

    final none = CompanionTurn.fromJson({
      'reply': {'text': 'Try this.'},
      'suggestion': {'slug': 'not-in-catalogue'},
    }, activities: activityLookupIn(const [breathing]));
    expect(none.activity, isNull);
  });
}
