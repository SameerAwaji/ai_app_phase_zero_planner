import 'choice.dart';

class Question {
  final String id;
  final String text;
  final List<Choice> choices;

  const Question({
    required this.id,
    required this.text,
    required this.choices,
  });
}
