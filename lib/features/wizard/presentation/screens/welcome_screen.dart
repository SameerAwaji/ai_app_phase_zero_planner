import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/answers_notifier.dart';

class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stateAsync = ref.watch(answerProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Phase Zero Planner'),
      ),
      body: stateAsync.when(
        data: (state) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.architecture, size: 80),
                const SizedBox(height: 24),
                const Text(
                  'Set Your Rules',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Generate a strict set of AI boundaries instantly.',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    // Check if already in progress and redirect appropriately
                    if (state.currentQuestionIndex > 0) {
                      context.go('/question');
                    } else {
                      context.go('/question');
                    }
                  },
                  child: Text(state.currentQuestionIndex > 0 ? 'RESUME PLAN' : 'START PLAN'),
                ),
              ],
            ),
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, st) => Center(child: Text('Error: \$e')),
      ),
    );
  }
}
