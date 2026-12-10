import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/assessment/data/assessment_api.dart';
import 'package:mettafy/features/assessment/data/instrument_registry.dart';
import 'package:mettafy/features/assessment/data/interpretation.dart';
import 'package:mettafy/features/assessment/domain/assessment_models.dart';

/// The app never scores: these check that it reads and shows what the
/// server's scoring sends, in each instrument's published form.
void main() {
  Map<String, dynamic> record({
    required String id,
    int? score,
    int? max,
    int min = 0,
    Map<String, dynamic>? reported,
    List<String> criteria = const [],
    String band = 'typical',
  }) => {
    'id': 'r1',
    'instrument_id': id,
    'instrument_version': '2026.1',
    'scoring_version': 'v2.0',
    'interpretation_version': 'v1.1',
    'language': 'en',
    'completed_at': '2026-12-08T10:00:00+00:00',
    'raw_responses': {'0': 3},
    'skipped_items': <int>[],
    'answered': 6,
    'question_count': 6,
    'skipped': 0,
    'complete': true,
    'score': score,
    'min_score': min,
    'max_score': max,
    'reported': reported,
    'criteria': criteria,
    'band': band,
    'review_recommended': false,
    'safety_flag': false,
    'domains': <Object>[],
    'shared_with': null,
  };

  group('reported score', () {
    test('BRS shows the average with two decimals', () {
      final r = AssessmentApi.parseRecord(
        record(
          id: 'brs',
          score: 17,
          min: 6,
          max: 30,
          band: 'mild',
          reported: {'value': 2.83, 'min': 1.0, 'max': 5.0, 'unit': 'mean'},
        ),
      ).result;
      expect(r.reported!.unit, ScoreUnit.mean);
      expect(r.band, isNotNull);
      final line = reportedScoreLine(r)!;
      expect(line.label, 'Your score');
      expect(line.value, '2.83 average (possible 1 to 5)');
    });

    test('an average of exactly three still shows two decimals', () {
      final r = AssessmentApi.parseRecord(
        record(
          id: 'brs',
          score: 18,
          min: 6,
          max: 30,
          reported: {'value': 3, 'min': 1, 'max': 5, 'unit': 'mean'},
        ),
      ).result;
      expect(reportedScoreLine(r)!.value, '3.00 average (possible 1 to 5)');
    });

    test('WHO-5 shows the percentage and its raw total', () {
      final r = AssessmentApi.parseRecord(
        record(
          id: 'who5',
          score: 12,
          max: 25,
          reported: {'value': 48.0, 'min': 0, 'max': 100, 'unit': 'percent'},
        ),
      ).result;
      expect(reportedScoreLine(r)!.value, '48% (total 12 of 25)');
    });

    test('rule-scored checks show the questions met', () {
      final r = AssessmentApi.parseRecord(
        record(
          id: 'pcptsd5',
          score: 3,
          max: 5,
          band: 'elevated',
          criteria: ['symptom_count_met'],
          reported: {'value': 3, 'min': 0, 'max': 5, 'unit': 'count'},
        ),
      ).result;
      expect(r.criteria, ['symptom_count_met']);
      expect(reportedScoreLine(r)!.value, '3 of 5 screening questions met');
    });

    test('older results without a reported score show their total', () {
      final r = AssessmentApi.parseRecord(
        record(id: 'phq9', score: 7, max: 27),
      ).result;
      final line = reportedScoreLine(r)!;
      expect(line.label, 'Your total');
      expect(line.value, '7 (possible 0 to 27)');
    });

    test('area checks have no single score', () {
      final r = AssessmentApi.parseRecord(record(id: 'wellbeing')).result;
      expect(reportedScoreLine(r), isNull);
    });
  });

  group('instruments from the server', () {
    Map<String, dynamic> instrument({
      bool licensed = true,
      String report = 'total',
      List<Map<String, dynamic>> items = const [],
    }) => {
      'id': 'pcptsd5',
      'title': 'Trauma-related check',
      'short_title': null,
      'area': 'focused',
      'code': 'PC-PTSD-5',
      'minutes': 2,
      'timeframe': 'Past month',
      'stem': 'In the past month',
      'summary': 's',
      'concern': 'c',
      'why': 'w',
      'version': '2026.1',
      'scoring_version': 'v1.0',
      'interpretation_version': 'v1.1',
      'language': 'en',
      'licensed': licensed,
      'wording_loaded': true,
      'attribution': 'Credit line',
      'locked': false,
      'question_count': items.length,
      'allows_skip': false,
      'domains': <String>[],
      'higher_is_better': false,
      'cuts': [3.0, 5.0],
      'review_at': null,
      'report': report,
      'method': 'pcptsd5',
      'positive_at': 3,
      'scale': [
        {'label': 'Approved No', 'value': 0},
        {'label': 'Approved Yes', 'value': 1},
      ],
      'items': items,
    };

    Map<String, dynamic> item(int n, {bool gate = false}) => {
      'index': n,
      'text': 'Approved item $n',
      'topic': 'topic $n',
      'why': null,
      'skippable': false,
      'safety': false,
      'reverse': false,
      'domain': null,
      'gate': gate,
      'threshold': null,
      'options': null,
    };

    test('reads report, attribution, decimal cuts and the entry question', () {
      final ins = AssessmentApi.parseInstrument(
        instrument(
          report: 'count',
          items: [item(0, gate: true), for (var n = 1; n < 6; n++) item(n)],
        ),
      );
      expect(ins.report, ScoreUnit.count);
      expect(ins.attribution, 'Credit line');
      expect(ins.wordingLoaded, isTrue);
      expect(ins.cuts, [3.0, 5.0]);
      expect(ins.questions.first.gate, isTrue);
      // Licensed wording and answer labels come from the server.
      expect(ins.questions.first.text, 'Approved item 0');
      expect(ins.scale.first.label, 'Approved No');
    });

    test('"No" to the entry question ends the check; "Yes" does not', () {
      final ins = AssessmentApi.parseInstrument(
        instrument(items: [item(0, gate: true), item(1)]),
      );
      expect(ins.endsAt(0, 0), isTrue);
      expect(ins.endsAt(0, 1), isFalse);
      expect(ins.endsAt(0, null), isFalse);
      expect(ins.endsAt(1, 0), isFalse); // not an entry question
    });
  });

  group('bundled registry', () {
    test('matches the server registry', () {
      expect(InstrumentRegistry.all.map((i) => i.id), [
        'wellbeing',
        'phq9',
        'gad7',
        'pss10',
        'isi',
        'brs',
        'ucla3',
        'who5',
        'asrs',
        'pcptsd5',
        'mdq',
      ]);
      expect(InstrumentRegistry.brs.report, ScoreUnit.mean);
      expect(InstrumentRegistry.brs.cuts, [3, 5]);
      expect(InstrumentRegistry.who5.report, ScoreUnit.percent);
      expect(InstrumentRegistry.pcptsd5.count, 6);
      expect(InstrumentRegistry.mdq.count, 15);
      expect(InstrumentRegistry.asrs.count, 6);
    });

    test('the old PC-PTSD-5 id still resolves', () {
      expect(InstrumentRegistry.byId('pcl5')?.id, 'pcptsd5');
    });

    test('score numbers', () {
      expect(fmtScoreNumber(48.0), '48');
      expect(fmtScoreNumber(2.8333), '2.83');
      expect(fmtScoreNumber(3, fixed: true), '3.00');
    });
  });

  group('guidance over time', () {
    test('reads support level, recheck day and change', () {
      final j = record(id: 'phq9', score: 7, max: 27)
        ..['guidance'] = {
          'version': 'g1.0',
          'status': 'placeholder_pending_clinical_review',
          'support_level': 'guided_self_help',
          'recheck_on': '2026-12-22',
          'change': {
            'previous_id': 'r0',
            'previous_on': '2026-11-24',
            'direction': 'better',
            'meaningful': true,
            'basis': 'points',
            'by': 5,
            'unit': 'total',
            'threshold': 5,
          },
        };
      final g = AssessmentApi.parseRecord(j).guidance!;
      expect(g.supportLevel, SupportLevel.guidedSelfHelp);
      expect(g.recheckOn, DateTime(2026, 12, 22));
      expect(g.change!.direction, ChangeDirection.better);
      expect(g.change!.meaningful, isTrue);
      expect(g.change!.previousOn, DateTime(2026, 11, 24));
    });

    test('no guidance from an older server', () {
      expect(AssessmentApi.parseRecord(record(id: 'phq9')).guidance, isNull);
    });

    test('suggestion reasons are written in the app', () {
      expect(
        AssessmentApi.suggestionReason({
          'rule': 'no_wellbeing_result',
          'reason': 'server text',
        }),
        'Suggested because it is the quickest way to see where to start.',
      );
      expect(
        AssessmentApi.suggestionReason({
          'rule': 'wellbeing_area_stood_out',
          'area': 'Sleep',
          'since': '2026-11-22T14:35:00+00:00',
          'reason': 'server text',
        }),
        'Suggested because sleep stood out in your wellbeing check on '
        '22 Nov 2026.',
      );
      expect(
        AssessmentApi.suggestionReason({
          'rule': 'recheck_due',
          'since': '2026-11-22T14:35:00+00:00',
          'reason': 'server text',
        }),
        contains('since your check on 22 Nov 2026'),
      );
      expect(
        AssessmentApi.suggestionReason({
          'rule': 'something_new',
          'reason': 'server text',
        }),
        'server text',
      );
    });
  });

  group('daily-life question', () {
    test('asked only after a problem, and the check can end without it', () {
      final ins = InstrumentRegistry.phq9;
      expect(ins.count, 10);
      expect(ins.questions[9].scored, isFalse);
      final none = {for (var i = 0; i < 9; i++) i: 0};
      expect(ins.applies(9, none), isFalse);
      expect(ins.nextAfter(8, none), isNull); // finish after item 9
      final some = {...none, 2: 1};
      expect(ins.applies(9, some), isTrue);
      expect(ins.nextAfter(8, some), 9);
      expect(ins.previousBefore(9, some), 8);
    });

    test('entry question "No" skips the rest', () {
      final ins = AssessmentApi.parseInstrument({
        'id': 'pcptsd5',
        'title': 't',
        'area': 'focused',
        'code': 'PC-PTSD-5',
        'minutes': 2,
        'timeframe': 'Past month',
        'stem': '',
        'summary': '',
        'concern': '',
        'why': '',
        'version': '2026.1',
        'scoring_version': 'v1.0',
        'interpretation_version': 'v1.1',
        'cuts': [0, 0],
        'scale': [
          {'label': 'No', 'value': 0},
          {'label': 'Yes', 'value': 1},
        ],
        'items': [
          for (var n = 0; n < 6; n++)
            {'index': n, 'text': 'q$n', 'gate': n == 0},
        ],
      });
      expect(ins.nextAfter(0, {0: 0}), isNull);
      expect(ins.nextAfter(0, {0: 1}), 1);
    });

    test('the answer is read from the result', () {
      final j = record(id: 'gad7', score: 2, max: 21)
        ..['functional_difficulty'] = {
          'value': 2,
          'max': 3,
          'label': 'Very difficult',
        };
      final r = AssessmentApi.parseRecord(j).result;
      expect(r.dailyLife?.label, 'Very difficult');
      expect(r.dailyLife?.value, 2);
    });
  });
}
