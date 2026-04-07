class Answer {
  final String id;
  final String questionId;
  final String choiceId;
  final String ruleSnippet;

  const Answer({
    required this.id,
    required this.questionId,
    required this.choiceId,
    required this.ruleSnippet,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'questionId': questionId,
      'choiceId': choiceId,
      'ruleSnippet': ruleSnippet,
    };
  }

  factory Answer.fromMap(Map<String, dynamic> map) {
    return Answer(
      id: map['id'],
      questionId: map['questionId'],
      choiceId: map['choiceId'],
      ruleSnippet: map['ruleSnippet'],
    );
  }
}
