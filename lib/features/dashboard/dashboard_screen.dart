import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../providers/task_provider.dart';
import '../../providers/habit_provider.dart';
import '../../providers/mood_provider.dart';
import '../../providers/focus_provider.dart';
import '../../providers/life_score_provider.dart';
import '../../providers/wellbeing_provider.dart';
import '../../widgets/common_widgets.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskProvider);
    final habits = ref.watch(habitProvider);
    final moodNotifier = ref.read(moodProvider.notifier);
    final lifeScore = ref.watch(lifeScoreProvider);
    final wellbeing = ref.watch(wellbeingProvider);

    final completedTasks = tasks.where((t) => t.completed).length;
    final todayFocusTime = ref.read(focusProvider.notifier).getTotalFocusTimeToday();
    final todayMood = moodNotifier.getTodayMood();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Life OS',
          style: GoogleFonts.spaceGrotesk(fontWeight: FontWeight.w700),
        ),
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                DateFormat('MMM d').format(DateTime.now()),
                style: GoogleFonts.dmSans(fontSize: 14),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Life Score Card
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1E847F), Color(0xFF16695B)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E847F).withValues(alpha: 0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Your Life Score',
                      style: GoogleFonts.dmSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Text(
                          '${lifeScore.calculateScore()}/100',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 42,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const Spacer(),
                        Column(
                          children: [
                            Text(
                              '${completedTasks}/${tasks.length}',
                              style: GoogleFonts.dmSans(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.7),
                              ),
                            ),
                            Text(
                              'Tasks Done',
                              style: GoogleFonts.dmSans(
                                fontSize: 10,
                                color: Colors.white.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      lifeScore.getMotivationalMessage(),
                      style: GoogleFonts.dmSans(
                        fontSize: 13,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Stats Row
              Row(
                children: [
                  Expanded(
                    child: StatCardWidget(
                      title: 'Focus Today',
                      value: '${todayFocusTime}m',
                      backgroundColor: const Color(0xFFEF8F5A),
                      icon: Icons.timer,
                      onTap: () => context.go('/focus'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCardWidget(
                      title: 'Mood',
                      value: todayMood ?? '😊',
                      backgroundColor: const Color(0xFF9C27B0),
                      icon: Icons.mood,
                      onTap: () => context.go('/mood'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatCardWidget(
                      title: 'Habits',
                      value: '${habits.length}',
                      subtitle: 'Active habits',
                      backgroundColor: const Color(0xFF4CAF50),
                      icon: Icons.local_fire_department,
                      onTap: () => context.go('/habits'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatCardWidget(
                      title: 'Journal',
                      value: '📝',
                      backgroundColor: const Color(0xFF2196F3),
                      icon: Icons.edit_note,
                      onTap: () => context.go('/journal'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Today's Tasks
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Tasks",
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  TextButton(
                    onPressed: () => context.go('/tasks'),
                    child: Text(
                      'See all',
                      style: GoogleFonts.dmSans(fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              if (tasks.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'No tasks yet. Add one to get started!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.dmSans(
                      color: Colors.grey[600],
                      fontSize: 13,
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: tasks.length > 3 ? 3 : tasks.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    final taskNotifier = ref.read(taskProvider.notifier);
                    return TaskCard(
                      title: task.title,
                      description: task.description,
                      priority: task.priority,
                      isCompleted: task.completed,
                      onTap: () => context.go('/tasks'),
                      onCheckTap: () => taskNotifier.toggleComplete(task.id),
                      onDeleteTap: () => taskNotifier.deleteTask(task.id),
                    );
                  },
                ),
              const SizedBox(height: 24),

              // Life Drain Info
              Container(
                decoration: BoxDecoration(
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange[200]!),
                ),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.orange[600]),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Life Drain Alert',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            wellbeing.getWarningMessage(),
                            style: GoogleFonts.dmSans(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Navigation Cards
              Text(
                'Quick Access',
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [
                  _DashboardNavigationCard(
                    title: 'Tasks',
                    icon: Icons.check_circle,
                    color: const Color(0xFF4CAF50),
                    onTap: () => context.go('/tasks'),
                  ),
                  _DashboardNavigationCard(
                    title: 'Habits',
                    icon: Icons.local_fire_department,
                    color: const Color(0xFFFF6B6B),
                    onTap: () => context.go('/habits'),
                  ),
                  _DashboardNavigationCard(
                    title: 'Focus Mode',
                    icon: Icons.timer,
                    color: const Color(0xFF6C5CE7),
                    onTap: () => context.go('/focus'),
                  ),
                  _DashboardNavigationCard(
                    title: 'Wellbeing',
                    icon: Icons.health_and_safety,
                    color: const Color(0xFF00BCD4),
                    onTap: () => context.go('/wellbeing'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardNavigationCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _DashboardNavigationCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withValues(alpha: 0.7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.dmSans(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
