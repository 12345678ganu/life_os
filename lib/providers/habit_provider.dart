import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_os/models/habit_model.dart';
import 'package:life_os/services/storage_service.dart';
import 'package:uuid/uuid.dart';

final habitProvider = StateNotifierProvider<HabitNotifier, List<HabitModel>>((ref) {
  return HabitNotifier();
});

class HabitNotifier extends StateNotifier<List<HabitModel>> {
  final _storage = StorageService();
  
  HabitNotifier() : super([]) {
    _loadHabits();
  }

  void _loadHabits() {
    state = _storage.getHabits();
  }

  Future<void> addHabit(String name, String description) async {
    const uuid = Uuid();
    final habit = HabitModel(
      id: uuid.v4(),
      name: name,
      description: description,
      createdAt: DateTime.now(),
      streak: 0,
      lastCheckedIn: null,
    );
    await _storage.addHabit(habit);
    _loadHabits();
  }

  Future<void> checkInHabit(String habitId) async {
    final habit = state.firstWhere((h) => h.id == habitId);
    final today = DateTime.now();
    final lastCheckin = habit.lastCheckedIn;

    int newStreak = habit.streak;
    if (lastCheckin != null && 
        lastCheckin.year == today.year &&
        lastCheckin.month == today.month &&
        lastCheckin.day == today.day) {
      // Already checked in today
      return;
    } else if (lastCheckin != null &&
        lastCheckin.year == today.year &&
        lastCheckin.month == today.month &&
        lastCheckin.day == today.day - 1) {
      // Checked in yesterday, continue streak
      newStreak++;
    } else {
      // Gap in streak, reset to 1
      newStreak = 1;
    }

    final updated = habit.copyWith(
      streak: newStreak,
      lastCheckedIn: today,
    );
    await _storage.updateHabit(habitId, updated);
    _loadHabits();
  }

  Future<void> deleteHabit(String habitId) async {
    await _storage.deleteHabit(habitId);
    _loadHabits();
  }

  Future<void> resetStreak(String habitId) async {
    final habit = state.firstWhere((h) => h.id == habitId);
    final updated = habit.copyWith(streak: 0);
    await _storage.updateHabit(habitId, updated);
    _loadHabits();
  }

  bool hasCheckedInToday(String habitId) {
    final habit = state.firstWhere((h) => h.id == habitId);
    if (habit.lastCheckedIn == null) return false;
    
    final today = DateTime.now();
    final lastCheckin = habit.lastCheckedIn!;
    return lastCheckin.year == today.year &&
        lastCheckin.month == today.month &&
        lastCheckin.day == today.day;
  }
}
