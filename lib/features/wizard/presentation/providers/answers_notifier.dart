import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/choice.dart';
import '../../domain/entities/question.dart';
import '../../data/repositories/local_answers_repository.dart';
import '../../data/datasources/question_local_data_source.dart';

class WizardState {
  final int currentQuestionIndex;
  final Map<String, Choice> selectedChoices;

  WizardState({this.currentQuestionIndex = 0, this.selectedChoices = const {}});

  WizardState copyWith({
    int? currentQuestionIndex,
    Map<String, Choice>? selectedChoices,
  }) {
    return WizardState(
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      selectedChoices: selectedChoices ?? this.selectedChoices,
    );
  }
}

class AnswersNotifier extends AsyncNotifier<WizardState> {
  final LocalAnswersRepository _repository = LocalAnswersRepository();

  @override
  Future<WizardState> build() async {
    final answers = await _repository.getAnswers();
    final map = <String, Choice>{};

    for (var a in answers) {
      final qId = a.questionId;
      try {
        final matchingQuestion = questionsBank.firstWhere((q) => q.id == qId);
        final matchingChoice = matchingQuestion.choices.firstWhere((c) => c.id == a.choiceId);
        map[qId] = matchingChoice;
      } catch (e) {
        // Ignored if invalid data cached
      }
    }
    
    // Jump straight to the question we haven't answered yet
    int maxAnsweredIndex = 0;
    while (maxAnsweredIndex < questionsBank.length && map.containsKey(questionsBank[maxAnsweredIndex].id)) {
      maxAnsweredIndex++;
    }

    return WizardState(
      currentQuestionIndex: maxAnsweredIndex < questionsBank.length ? maxAnsweredIndex : questionsBank.length,
      selectedChoices: map,
    );
  }

  Future<void> answerQuestion(String questionId, Choice choice) async {
    state = const AsyncLoading();
    
    // Write to offline-first Isar/SQLite
    await _repository.saveAnswer(questionId, choice);
    
    // Refresh internal state
    final previousMap = Map<String, Choice>.from(state.value?.selectedChoices ?? {});
    previousMap[questionId] = choice;

    final nextIndex = (state.value?.currentQuestionIndex ?? 0) + 1;

    state = AsyncData(WizardState(
      currentQuestionIndex: nextIndex,
      selectedChoices: previousMap,
    ));
  }

  Future<void> restart() async {
    state = const AsyncLoading();
    await _repository.clearAll();
    state = AsyncData(WizardState());
  }

  String generateFinalRules() {
    final choices = state.value?.selectedChoices.values ?? [];
    if (choices.isEmpty) return 'No rules selected.';

    final sb = StringBuffer();
    sb.writeln('## Base Rules (Always On)');
    sb.writeln('1. ALWAYS use standard, modern Dart naming conventions.');
    sb.writeln('2. NEVER tolerate messy code. Re-factor duplicated logic (DRY).');
    sb.writeln('3. ENSURE null-safety is utilized elegantly.');
    sb.writeln('\n## Strict AI Constraints Generated');
    for (var c in choices) {
      sb.writeln('* ${c.ruleSnippet}');
    }
    return sb.toString();
  }
}

final answerProvider = AsyncNotifierProvider<AnswersNotifier, WizardState>(() {
  return AnswersNotifier();
});

final currentQuestionProvider = Provider<Question?>((ref) {
  final state = ref.watch(answerProvider);
  return state.maybeWhen(
    data: (val) {
      if (val.currentQuestionIndex < questionsBank.length) {
        return questionsBank[val.currentQuestionIndex];
      }
      return null;
    },
    orElse: () => null,
  );
});
