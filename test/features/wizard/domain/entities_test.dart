import 'package:flutter_test/flutter_test.dart';
import 'package:phase_zero_wizard/features/wizard/domain/entities/question.dart';
import 'package:phase_zero_wizard/features/wizard/domain/entities/choice.dart';

void main() {
  group('Domain Entities TDD', () {
    test('Choice entity should store properties correctly', () {
      const choice = Choice(
        id: '1A',
        text: 'Test Choice',
        ruleSnippet: 'STRICT RULE: BLAH',
      );

      expect(choice.id, '1A');
      expect(choice.text, 'Test Choice');
      expect(choice.ruleSnippet, 'STRICT RULE: BLAH');
    });

    test('Question entity should hold a list of choices', () {
      const choice1 = Choice(id: '1A', text: 'A', ruleSnippet: 'R1');
      const choice2 = Choice(id: '1B', text: 'B', ruleSnippet: 'R2');
      const question = Question(
        id: '1',
        text: 'What is A?',
        choices: [choice1, choice2],
      );

      expect(question.id, '1');
      expect(question.text, 'What is A?');
      expect(question.choices.length, 2);
    });
  });
}
