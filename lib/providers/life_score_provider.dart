import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_os/providers/task_provider.dart';
import 'package:life_os/providers/habit_provider.dart';
import 'package:life_os/providers/focus_provider.dart';
import 'package:life_os/providers/mood_provider.dart';

final lifeScoreProvider = Provider<LifeScore>((ref) {
  final tasks = ref.watch(taskProvider);
  final habits = ref.watch(habitProvider);
  final focusSessions = ref.watch(focusProvider);
  final moods = ref.watch(moodProvider);

  return LifeScore(
    tasks: tasks,
    habits: habits,
    focusSessions: focusSessions,
    moods: moods,
  );
});

class LifeScore {
  final List<dynamic> tasks;
  final List<dynamic> habits;
  final List<dynamic> focusSessions;
  final List<dynamic> moods;

  LifeScore({
    required this.tasks,
    required this.habits,
    required this.focusSessions,
    required this.moods,
  });

  int calculateScore() {
    int score = 50; // Base score

    // Task completion (max +20 points)
    final completedTasks = tasks.where((t) => t.completed).length;
    final tasksPercentage = tasks.isEmpty ? 0 : ((completedTasks * 100) ~/ tasks.length);
    score += (tasksPercentage ~/ 5);

    // Habit streaks (max +15 points)
    int totalStreakDays = 0;
    for (final h in habits) {
      totalStreakDays = totalStreakDays + (h.streak as int);
    }
    final avgStreak = habits.isEmpty ? 0 : ((totalStreakDays ~/ habits.length));
    score += ((avgStreak ~/ 2).clamp(0, 15));

    // Focus time (max +15 points)
    int totalFocusMinutes = 0;
    for (final f in focusSessions) {
      totalFocusMinutes = totalFocusMinutes + (f.durationMinutes as int);
    }
    score += ((totalFocusMinutes ~/ 60).clamp(0, 15));

    // Mood tracking (max +10 points - consistency bonus)
    final moodsThisWeek = moods.where((m) {
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(const Duration(days: 7));
      return m.timestamp.isAfter(sevenDaysAgo);
    }).length;
    score += ((moodsThisWeek * 10) ~/ 7).clamp(0, 10);

    return score.clamp(0, 100);
  }

  String getMotivationalMessage() {
    final score = calculateScore();
    if (score >= 90) {
      return '🎉 Incredible! You\'re crushing it!';
    } else if (score >= 75) {
      return '💪 Great job! Keep it up!';
    } else if (score >= 60) {
      return '👍 Good start! Let\'s keep improving!';
    } else if (score >= 45) {
      return '📈 Room for improvement. You got this!';
    } else {
      return '🚀 Start small, build big habits!';
    }
  }

  Map<String, int> getScoreBreakdown() {
    int totalStreakDays = 0;
    for (final h in habits) {
      totalStreakDays = totalStreakDays + (h.streak as int);
    }
    
    int totalFocusMinutes = 0;
    for (final f in focusSessions) {
      totalFocusMinutes = totalFocusMinutes + (f.durationMinutes as int);
    }

    final moodsThisWeek = moods.where((m) {
      final now = DateTime.now();
      final sevenDaysAgo = now.subtract(const Duration(days: 7));
      return m.timestamp.isAfter(sevenDaysAgo);
    }).length;

    return {
      'tasks': tasks.isEmpty ? 0 : ((tasks.where((t) => t.completed).length * 20) ~/ tasks.length),
      'habits': habits.isEmpty ? 0 : (((totalStreakDays ~/ habits.length) ~/ 2).clamp(0, 15)),
      'focus': (totalFocusMinutes ~/ 60).clamp(0, 15),
      'mood': ((moodsThisWeek * 10) ~/ 7).clamp(0, 10),
    };
  }
}
