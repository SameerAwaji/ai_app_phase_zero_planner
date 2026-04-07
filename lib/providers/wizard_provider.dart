import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import '../models/questionnaire.dart';
import '../data/question_data.dart';

class LocaleNotifier extends Notifier<Locale> {
  @override
  Locale build() {
    return const Locale('en'); 
  }

  void toggleLocale() {
    state = state.languageCode == 'en' ? const Locale('ar') : const Locale('en');
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(() => LocaleNotifier());

class AnswersNotifier extends Notifier<Map<String, Choice>> {
  @override
  Map<String, Choice> build() {
    return {};
  }

  void answerQuestion(String questionId, Choice choice) {
    state = {
      ...state,
      questionId: choice,
    };
  }

  bool isComplete() {
    return state.length == questionnaireData.length;
  }

  String generateMarkdown() {
    final buffer = StringBuffer();
    buffer.writeln(baseRules.trim());
    buffer.writeln();
    buffer.writeln('### PROJECT-SPECIFIC RULES (GENERATED)');
    
    for (var q in questionnaireData) {
      final choice = state[q.id];
      if (choice != null) {
        buffer.writeln('* ${choice.hiddenAiRule}');
      }
    }
    
    return buffer.toString();
  }
}

final answersProvider = NotifierProvider<AnswersNotifier, Map<String, Choice>>(() => AnswersNotifier());
