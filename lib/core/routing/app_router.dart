
import 'package:go_router/go_router.dart';
import '../../features/wizard/presentation/screens/welcome_screen.dart';
import '../../features/wizard/presentation/screens/question_screen.dart';
import '../../features/wizard/presentation/screens/result_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: '/question',
      builder: (context, state) => const QuestionScreen(),
    ),
    GoRoute(
      path: '/result',
      builder: (context, state) => const ResultScreen(),
    ),
  ],
);
