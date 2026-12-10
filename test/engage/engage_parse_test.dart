import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/engage/data/engage_api.dart';

void main() {
  test('home: every part optional; present parts parse', () {
    expect(EngageHome.fromJson(const {}).welcome, isNull);
    final h = EngageHome.fromJson({
      'welcome': {
        'day': 2,
        'of_days': 7,
        'done': 1,
        'total': 6,
        'title': 'Your first week',
        'note': 'Any order.',
        'next': {'key': 'breathe'},
        'steps': [
          {
            'key': 'checkin',
            'title': 'Check in',
            'detail': '',
            'done': true,
            'route': '/check-in',
          },
          {
            'key': 'breathe',
            'title': 'Try a breathing reset',
            'detail': 'Two minutes.',
            'done': false,
            'route': '/breathe/breathing-reset',
          },
        ],
      },
      'milestone': {
        'key': 'checkins:1',
        'title': 'Your first check-in',
        'body': 'b',
      },
      'recap': {
        'week_start': '2026-11-30',
        'week_end': '2026-12-06',
        'title': 'Your week',
        'lines': ['Check-ins: 4'],
        'note': 'n',
      },
      'companion': {
        'topic': 'Sleep',
        'text': 'Last time you talked about "Sleep".',
      },
      'programme': {
        'programme': 'calm-mind-10',
        'programme_title': 'Ten days to a calmer mind',
        'day': 3,
        'of_days': 10,
        'title': 'Here and now',
        'intro': 'i',
        'label': 'Day 3 of 10',
      },
    });
    expect(h.welcome!.steps.first.done, isTrue);
    expect(h.welcome!.steps.last.route, '/breathe/breathing-reset');
    expect(h.milestone!.key, 'checkins:1');
    expect(h.recap!.end, DateTime(2026, 12, 6));
    expect(h.companion!.topic, 'Sleep');
    expect(h.programme!.day, 3);
  });

  test('programme: enrolment, reasons and draft status', () {
    final p = Programme.fromJson({
      'id': 'stress-reset-5',
      'title': 'Five-day stress reset',
      'summary': 's',
      'days': 5,
      'minutes_a_day': '3–12',
      'review_status': 'draft_pending_clinical_review',
      'recommended_because': 'check',
      'enrolment': {'status': 'active', 'done': 2, 'next_day': 3},
      'day_list': [
        for (var n = 1; n <= 5; n++)
          {
            'day': n,
            'title': 't$n',
            'intro': '',
            'activity': 'breathing-reset',
            'reflect': 'r',
            'done': n < 3,
            'open': n <= 3,
          },
      ],
    });
    expect(p.draft, isTrue);
    expect(p.why, ProgrammeWhy.check);
    expect(p.active, isTrue);
    expect(p.nextDay, 3);
    expect(p.dayList.where((d) => d.open && !d.done).single.day, 3);

    final fresh = Programme.fromJson({
      'id': 'x',
      'days': 7,
      'review_status': 'approved',
      'enrolment': null,
    });
    expect(fresh.draft, isFalse);
    expect(fresh.status, isNull);
    expect(fresh.why, isNull);
  });

  test('reflection with and without a suggestion', () {
    final r = Reflection.fromJson({
      'title': 'Thanks for checking in',
      'lines': ['Your mood is within your usual range today.'],
      'suggestion': {
        'slug': 'mindful-pause',
        'title': 'Mindful pause',
        'reason': 'A short pause.',
      },
    });
    expect(r.suggestionSlug, 'mindful-pause');
    expect(Reflection.fromJson({'title': 't'}).suggestionSlug, isNull);
  });
}
