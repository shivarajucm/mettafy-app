import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mettafy/core/design_system/design_system.dart';
import 'package:mettafy/core/i18n/i18n.dart';
import 'package:mettafy/features/engage/data/engage_api.dart';
import 'package:mettafy/features/home/presentation/shared/daily_moment.dart';
import 'package:mettafy/features/wellness/data/routine_repository.dart';
import 'package:mettafy/features/wellness/data/wellness_catalog.dart';
import 'package:mettafy/features/wellness/data/wellness_state.dart';
import 'package:mettafy/shared/models/models.dart';

Activity _a(String id, ActivityCategory cat, int minutes, {String? reason}) =>
    Activity(
      id: id,
      title: id,
      category: cat,
      minutes: minutes,
      art: MfArt.brand,
      icon: Symbols.spa,
      reason: reason,
    );

final _walk = _a('walk', ActivityCategory.activation, 10, reason: 'Planned');
final _yoga = _a('yoga', ActivityCategory.yoga, 15, reason: 'Planned');
final _breath = _a('breath', ActivityCategory.breathing, 3);
final _gratitude = _a('gratitude', ActivityCategory.reflection, 4);

class _Routine extends TodayRoutineNotifier {
  _Routine(this.items);
  final List<RoutineItem> items;
  @override
  List<RoutineItem> build() => items;
}

ProviderContainer _container(MoodTier tier, List<RoutineItem> routine) {
  final c = ProviderContainer(
    overrides: [
      moodTierProvider.overrideWithValue(tier),
      todayRoutineProvider.overrideWith(() => _Routine(routine)),
      wellnessCatalogProvider.overrideWithValue([
        _walk,
        _yoga,
        _breath,
        _gratitude,
      ]),
      suppressedActivitiesProvider.overrideWithValue(const {}),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

RoutineItem _item(Activity a, {bool done = false}) =>
    RoutineItem(activity: a, slot: RoutineSlot.morning, done: done);

void main() {
  group("today's moment follows the mood", () {
    final plan = [_item(_yoga), _item(_walk)];

    test('no mood yet: the next open item of the plan, with its reason', () {
      final m = _container(MoodTier.none, plan).read(homeMomentProvider);
      expect(m.activity?.id, 'yoga');
      expect(m.why, 'Planned');
      expect(m.others.map((a) => a.id), ['walk']);
    });

    test('low mood: something short and gentle, with a kind reason', () {
      final m = _container(MoodTier.low, plan).read(homeMomentProvider);
      expect(m.activity?.id, 'breath');
      expect(m.why, l10n.homeMomentWhyLow);
    });

    test('good mood: prefers the plan before the catalogue', () {
      final m = _container(MoodTier.high, plan).read(homeMomentProvider);
      expect(m.activity?.id, 'walk');
      expect(m.why, l10n.homeMomentWhyHigh);
    });

    test('plan done and no mood: nothing to start', () {
      final m = _container(MoodTier.none, [
        _item(_yoga, done: true),
      ]).read(homeMomentProvider);
      expect(m.activity, isNull);
    });
  });

  test('home extras: sky, pattern, note and company parse', () {
    final h = EngageHome.fromJson({
      'sky': {'moments': 42, 'next': 50},
      'pattern': {'days': 9, 'needed': 14, 'ready': false},
      'note': {
        'read': {'text': 'Go slow.', 'written_at': '2026-12-09T22:12:00Z'},
        'saved_for_tomorrow': true,
      },
      'company': {'count': 1240},
      'tomorrow': {
        'programme': 'calm-mind-10',
        'programme_title': 'Calm mind',
        'day': 4,
        'of_days': 10,
        'title': 'The senses walk',
        'intro': '5-4-3-2-1.',
        'label': 'Day 4 of 10',
      },
    });
    expect(h.sky?.moments, 42);
    expect(h.sky?.next, 50);
    expect(h.pattern?.remaining, 5);
    expect(h.note?.hasRead, isTrue);
    expect(h.note?.savedForTomorrow, isTrue);
    expect(h.company, 1240);
    expect(h.tomorrow?.day, 4);
    expect(h.tomorrow?.label, 'Day 4 of 10');
    expect(h.programme, isNull);

    final empty = EngageHome.fromJson({
      'pattern': null,
      'note': {'read': null, 'saved_for_tomorrow': false},
      'company': null,
    });
    expect(empty.pattern, isNull);
    expect(empty.note?.hasRead, isFalse);
    expect(empty.company, isNull);
    expect(empty.tomorrow, isNull);
  });

  test('the new Home wording never uses streaks, guilt or loss', () {
    final banned = RegExp(
      r"streak|miss(ed|ing)?\b|\blos(e|t|ing)\b|don't forget|behind|fail|in a row",
      caseSensitive: false,
    );
    final prefixes = RegExp(
      r'^(homeSky|homeMoment|homeFollow|homePattern|homeThought|homeNote|'
      r'homeTomorrowNote|homeRhythm|homeCompany|homeWeek|homeMoodReply|'
      r'homeSupportStrip|homeTomorrow|wellFeel|wellNewStar)',
    );
    for (final area in ['home', 'wellness']) {
      final j =
          jsonDecode(File('lib/l10n/src/$area/en.arb').readAsStringSync())
              as Map<String, dynamic>;
      for (final e in j.entries) {
        if (!prefixes.hasMatch(e.key)) continue;
        expect(banned.hasMatch(e.value as String), isFalse, reason: e.key);
      }
    }
  });
}
