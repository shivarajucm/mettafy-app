import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/core/i18n/i18n.dart';
import 'package:mettafy/features/assessment/presentation/shared/assess_widgets.dart';

/// "Today / Yesterday / 3 days ago" is worked out from the real clock (it
/// once used a fixed design-canvas date).
void main() {
  final now = DateTime(2027, 3, 15, 9, 30);

  test('same calendar day is today, whatever the time', () {
    expect(
      relativeDay(DateTime(2027, 3, 15, 23, 59), now: now),
      l10n.assessToday,
    );
    expect(relativeDay(DateTime(2027, 3, 15), now: now), l10n.assessToday);
  });

  test('the calendar day before is yesterday, even minutes ago', () {
    final late = DateTime(2027, 3, 16, 0, 5);
    expect(
      relativeDay(DateTime(2027, 3, 15, 23, 55), now: late),
      l10n.assessYesterday,
    );
  });

  test('days, weeks and months ago', () {
    expect(relativeDay(DateTime(2027, 3, 12), now: now), l10n.assessDaysAgo(3));
    expect(relativeDay(DateTime(2027, 3, 5), now: now), l10n.assessWeeksAgo(1));
    expect(relativeDay(DateTime(2027, 2, 1), now: now), l10n.assessWeeksAgo(6));
    expect(
      relativeDay(DateTime(2026, 12, 15), now: now),
      l10n.assessMonthsAgo(3),
    );
  });

  test('counts calendar days across a month and year boundary', () {
    expect(
      relativeDay(DateTime(2026, 12, 31, 22), now: DateTime(2027, 1, 2, 1)),
      l10n.assessDaysAgo(2),
    );
  });

  test('without a fixed time it uses the device clock', () {
    expect(relativeDay(DateTime.now()), l10n.assessToday);
    expect(
      relativeDay(DateTime.now().subtract(const Duration(days: 1))),
      l10n.assessYesterday,
    );
  });
}
