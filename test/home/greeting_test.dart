import 'package:flutter_test/flutter_test.dart';
import 'package:mettafy/features/home/presentation/shared/home_cards.dart';

void main() {
  test('greets by name, or without one when no name was given', () {
    final evening = DateTime(2026, 12, 10, 19, 30);
    expect(greetingFor(evening, 'Asha'), 'Good evening, Asha');
    expect(greetingFor(evening, ''), 'Good evening');
    expect(greetingFor(evening, '   '), 'Good evening');
    expect(greetingFor(DateTime(2026, 12, 10, 8), ''), 'Good morning');
    expect(greetingFor(DateTime(2026, 12, 10, 14), ''), 'Good afternoon');
    expect(welcomeFor(''), 'Welcome');
    expect(welcomeFor('Asha'), 'Welcome, Asha');
  });
}
