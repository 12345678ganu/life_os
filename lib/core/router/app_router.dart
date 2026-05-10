import 'package:go_router/go_router.dart';
import '../../features/dashboard/dashboard_screen.dart';
import '../../features/tasks/tasks_screen.dart';
import '../../features/habits/habits_screen.dart';
import '../../features/mood/mood_screen.dart';
import '../../features/focus/focus_screen.dart';
import '../../features/journal/journal_screen.dart';
import '../../features/wellbeing/wellbeing_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardScreen(),
      routes: [
        GoRoute(
          path: 'tasks',
          builder: (context, state) => const TasksScreen(),
        ),
        GoRoute(
          path: 'habits',
          builder: (context, state) => const HabitsScreen(),
        ),
        GoRoute(
          path: 'mood',
          builder: (context, state) => const MoodScreen(),
        ),
        GoRoute(
          path: 'focus',
          builder: (context, state) => const FocusScreen(),
        ),
        GoRoute(
          path: 'journal',
          builder: (context, state) => const JournalScreen(),
        ),
        GoRoute(
          path: 'wellbeing',
          builder: (context, state) => const WellbeingScreen(),
        ),
      ],
    ),
  ],
);