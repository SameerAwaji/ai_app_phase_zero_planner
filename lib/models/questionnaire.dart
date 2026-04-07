import 'package:phase_zero_wizard/l10n/app_localizations.dart';

class Choice {
  final String id;
  final String Function(AppLocalizations) getHumanText;
  final String hiddenAiRule;

  const Choice({
    required this.id,
    required this.getHumanText,
    required this.hiddenAiRule,
  });
}

class Question {
  final String id;
  final String Function(AppLocalizations) getQuestionText;
  final List<Choice> choices;

  const Question({
    required this.id,
    required this.getQuestionText,
    required this.choices,
  });
}
