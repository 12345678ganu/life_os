import 'package:hive_flutter/hive_flutter.dart';
import 'package:life_os/models/task_model.dart';
import 'package:life_os/models/habit_model.dart';
import 'package:life_os/models/mood_entry.dart';
import 'package:life_os/models/journal_entry.dart';
import 'package:life_os/models/focus_session.dart';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(TaskModelAdapter());
    Hive.registerAdapter(HabitModelAdapter());
    Hive.registerAdapter(MoodEntryAdapter());
    Hive.registerAdapter(JournalEntryAdapter());
    Hive.registerAdapter(FocusSessionAdapter());
    await Hive.openBox<TaskModel>('tasks');
    await Hive.openBox<HabitModel>('habits');
    await Hive.openBox<MoodEntry>('moods');
    await Hive.openBox<JournalEntry>('journals');
    await Hive.openBox<FocusSession>('focus');
    await Hive.openBox('wellbeing');
  }

  // Tasks
  Box<TaskModel> get tasksBox => Hive.box<TaskModel>('tasks');
  Future<void> addTask(TaskModel task) => tasksBox.put(task.id, task);
  List<TaskModel> getTasks() => tasksBox.values.toList();
  Future<void> updateTask(String id, TaskModel task) => tasksBox.put(id, task);
  Future<void> deleteTask(String id) => tasksBox.delete(id);

  // Habits
  Box<HabitModel> get habitsBox => Hive.box<HabitModel>('habits');
  Future<void> addHabit(HabitModel habit) => habitsBox.put(habit.id, habit);
  List<HabitModel> getHabits() => habitsBox.values.toList();
  Future<void> updateHabit(String id, HabitModel habit) => habitsBox.put(id, habit);
  Future<void> deleteHabit(String id) => habitsBox.delete(id);

  // Mood
  Box<MoodEntry> get moodBox => Hive.box<MoodEntry>('moods');
  Future<void> addMood(MoodEntry mood) => moodBox.add(mood);
  List<MoodEntry> getMoods() => moodBox.values.toList();
  Future<void> updateMood(int key, MoodEntry mood) => moodBox.put(key, mood);
  Future<void> deleteMood(int key) => moodBox.delete(key);

  // Journal
  Box<JournalEntry> get journalBox => Hive.box<JournalEntry>('journals');
  Future<void> addJournal(JournalEntry entry) => journalBox.put(entry.id, entry);
  List<JournalEntry> getJournals() => journalBox.values.toList();
  Future<void> updateJournal(String id, JournalEntry entry) => journalBox.put(id, entry);
  Future<void> deleteJournal(String id) => journalBox.delete(id);

  // Focus
  Box<FocusSession> get focusBox => Hive.box<FocusSession>('focus');
  Future<void> addFocus(FocusSession session) => focusBox.put(session.id, session);
  List<FocusSession> getFocusSessions() => focusBox.values.toList();
  Future<void> updateFocus(String id, FocusSession session) => focusBox.put(id, session);
  Future<void> deleteFocus(String id) => focusBox.delete(id);

  Future<void> closeAll() async {
    await tasksBox.close();
    await habitsBox.close();
    await moodBox.close();
    await journalBox.close();
    await focusBox.close();
  }
}
