import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/answers_notifier.dart';

class QuestionScreen extends ConsumerWidget {
  const QuestionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final question = ref.watch(currentQuestionProvider);

    if (question == null) {
      // Finished all questions, redirect to results (needs post-frame to avoid build cycle issues, GoRouter does it cleanly if listened)
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/result');
      });
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Architecture Wizard'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                question.text,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.builder(
                  itemCount: question.choices.length,
                  itemBuilder: (context, index) {
                    final choice = question.choices[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: FilledButton.tonal(
                        onPressed: () async {
                          await ref.read(answerProvider.notifier).answerQuestion(question.id, choice);
                        },
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.all(24),
                          alignment: Alignment.centerLeft,
                        ),
                        child: Text(
                          choice.text,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
