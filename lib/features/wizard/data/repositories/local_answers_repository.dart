import 'package:sqflite/sqflite.dart';
import '../../domain/repositories/answers_repository.dart';
import '../../domain/entities/choice.dart';
import '../models/answer_model.dart';
import '../datasources/db_helper.dart';

class LocalAnswersRepository implements AnswersRepository {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  @override
  Future<void> saveAnswer(String questionId, Choice choice) async {
    final db = await _dbHelper.database;
    final answer = Answer(
      id: questionId, // 1 to 1 mapping per question
      questionId: questionId,
      choiceId: choice.id,
      ruleSnippet: choice.ruleSnippet,
    );

    await db.insert(
      'answers',
      answer.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<List<Answer>> getAnswers() async {
    final db = await _dbHelper.database;
    final maps = await db.query('answers', orderBy: 'id ASC');
    return maps.map((map) => Answer.fromMap(map)).toList();
  }

  @override
  Future<void> clearAll() async {
    await _dbHelper.clearAnswers();
  }
}
