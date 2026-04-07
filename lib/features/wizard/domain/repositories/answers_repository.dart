import '../../data/models/answer_model.dart';
import '../../domain/entities/choice.dart';

abstract class AnswersRepository {
  Future<void> saveAnswer(String questionId, Choice choice);
  Future<List<Answer>> getAnswers();
  Future<void> clearAll();
}
