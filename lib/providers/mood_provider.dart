import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_os/models/mood_entry.dart';
import 'package:life_os/services/storage_service.dart';

final moodProvider = StateNotifierProvider<MoodNotifier, List<MoodEntry>>((ref) {
  return MoodNotifier();
});

class MoodNotifier extends StateNotifier<List<MoodEntry>> {
  final _storage = StorageService();
  
  MoodNotifier() : super([]) {
    _loadMoods();
  }

  void _loadMoods() {
    state = _storage.getMoods();
  }

  Future<void> addMood(String mood, String? notes) async {
    final entry = MoodEntry(
      mood: mood,
      timestamp: DateTime.now(),
      notes: notes,
    );
    await _storage.addMood(entry);
    _loadMoods();
  }

  Future<void> deleteMood(int key) async {
    await _storage.deleteMood(key);
    _loadMoods();
  }

  List<MoodEntry> getMoodsForDate(DateTime date) {
    return state.where((m) {
      return m.timestamp.year == date.year &&
          m.timestamp.month == date.month &&
          m.timestamp.day == date.day;
    }).toList();
  }

  List<MoodEntry> getMoodsForLast7Days() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    return state.where((m) => m.timestamp.isAfter(sevenDaysAgo)).toList();
  }

  String getMostFrequentMood() {
    if (state.isEmpty) return '😊';
    final moods = state.map((m) => m.mood).toList();
    final moodCounts = <String, int>{};
    for (final mood in moods) {
      moodCounts[mood] = (moodCounts[mood] ?? 0) + 1;
    }
    return moodCounts.entries.reduce((a, b) => a.value > b.value ? a : b).key;
  }

  bool hasEntryToday() {
    final today = DateTime.now();
    final todayEntries = state.where((m) {
      return m.timestamp.year == today.year &&
          m.timestamp.month == today.month &&
          m.timestamp.day == today.day;
    });
    return todayEntries.isNotEmpty;
  }

  String? getTodayMood() {
    final today = DateTime.now();
    final todayEntry = state.firstWhere(
      (m) {
        return m.timestamp.year == today.year &&
            m.timestamp.month == today.month &&
            m.timestamp.day == today.day;
      },
      orElse: () => MoodEntry(mood: '', timestamp: DateTime.now()),
    );
    return todayEntry.mood.isEmpty ? null : todayEntry.mood;
  }
}
