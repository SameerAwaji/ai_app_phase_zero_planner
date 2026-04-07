import 'package:flutter/material.dart';
import '../data/question_data.dart';
import 'welcome_view.dart';
import 'question_view.dart';
import 'result_view.dart';

class WizardScreen extends StatefulWidget {
  const WizardScreen({super.key});

  @override
  State<WizardScreen> createState() => _WizardScreenState();
}

class _WizardScreenState extends State<WizardScreen> {
  final PageController _pageController = PageController();

  void _nextPage() {
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _prevPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: questionnaireData.length + 2, 
        itemBuilder: (context, index) {
          if (index == 0) {
            return WelcomeView(onStart: _nextPage);
          } else if (index <= questionnaireData.length) {
            final qIndex = index - 1;
            return QuestionView(
              questionIndex: qIndex,
              onNext: _nextPage,
              onBack: _prevPage,
            );
          } else {
            return ResultView(onBack: _prevPage);
          }
        },
      ),
    );
  }
}
