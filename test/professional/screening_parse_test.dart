import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/professional/data/pro_api.dart';
import 'package:mettafy/features/professional/domain/pro_models.dart';

void main() {
  Map<String, dynamic> row(
    String id,
    String at,
    String band, {
    Map<String, dynamic>? guidance,
    Map<String, dynamic>? reported,
    int? score,
    Map<String, dynamic>? daily,
  }) => {
    'id': id,
    'client_id': 'c1',
    'instrument_title': 'Mood check',
    'instrument_code': 'PHQ-9',
    'completed_at': at,
    'band': band,
    'score': score,
    'min_score': 0,
    'max_score': 27,
    'reported': reported,
    'guidance': guidance,
    'functional_difficulty': daily,
    'review': 'needs_review',
  };

  test('uses the server guidance: meaningful change, support, score', () {
    final out = screeningFromJson([
      row('a', '2026-11-08T10:00:00+05:30', 'mild', score: 12),
      row(
        'b',
        '2026-11-22T10:00:00+05:30',
        'mild',
        score: 7,
        reported: {'value': 7, 'min': 0, 'max': 27, 'unit': 'total'},
        daily: {'value': 1, 'max': 3, 'label': 'Somewhat difficult'},
        guidance: {
          'support_level': 'guided_self_help',
          'recheck_on': '2026-12-06',
          'change': {
            'previous_id': 'a',
            'previous_on': '2026-11-08',
            'direction': 'better',
            'meaningful': true,
            'basis': 'points',
            'by': 5,
            'unit': 'total',
            'threshold': 5,
          },
        },
      ),
    ]);
    final b = out.last;
    // Same range, but a meaningful drop: the range-only rule would miss it.
    expect(b.change, ChangeDirection.lower);
    expect(
      b.changeText,
      'Meaningfully better than 8 Nov (5 points, threshold 5)',
    );
    expect(b.supportLevel, ProSupportLevel.guidedSelfHelp);
    expect(b.scoreText, '7 (0–27)');
    expect(b.dailyLife, 'Somewhat difficult');
    expect(b.recheckOn, isNotNull);
    expect(out.first.changeText, 'First result'); // no guidance: range rule
  });

  test('small differences read as no meaningful change', () {
    final out = screeningFromJson([
      row(
        'b',
        '2026-11-22T10:00:00+05:30',
        'mild',
        guidance: {
          'support_level': 'guided_self_help',
          'change': {
            'previous_on': '2026-11-08',
            'direction': 'same',
            'meaningful': false,
            'basis': 'points',
            'by': 3,
            'unit': 'total',
            'threshold': 5,
          },
        },
      ),
    ]);
    expect(
      out.single.changeText,
      startsWith('No meaningful change since 8 Nov'),
    );
  });

  test('average and percentage scores', () {
    final brs = screeningFromJson([
      row(
        'x',
        '2026-11-22T10:00:00+05:30',
        'mild',
        reported: {'value': 2.8333, 'min': 1, 'max': 5, 'unit': 'mean'},
      ),
    ]).single;
    expect(brs.scoreText, '2.83 average (1–5)');
  });
}
