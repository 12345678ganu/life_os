import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_os/models/journal_entry.dart';
import 'package:life_os/services/storage_service.dart';
import 'package:uuid/uuid.dart';

final journalProvider = StateNotifierProvider<JournalNotifier, List<JournalEntry>>((ref) {
  return JournalNotifier();
});

class JournalNotifier extends StateNotifier<List<JournalEntry>> {
  final _storage = StorageService();
  
  JournalNotifier() : super([]) {
    _loadJournals();
  }

  void _loadJournals() {
    state = _storage.getJournals();
  }

  Future<void> addEntry(String title, String content) async {
    const uuid = Uuid();
    final entry = JournalEntry(
      id: uuid.v4(),
      title: title,
      content: content,
      createdAt: DateTime.now(),
      mood: null,
    );
    await _storage.addJournal(entry);
    _loadJournals();
  }

  Future<void> deleteEntry(String id) async {
    await _storage.deleteJournal(id);
    _loadJournals();
  }

  Future<void> updateEntry(String id, String title, String content) async {
    final entry = state.firstWhere((e) => e.id == id);
    final updated = entry.copyWith(title: title, content: content);
    await _storage.updateJournal(id, updated);
    _loadJournals();
  }

  List<JournalEntry> getEntriesForDate(DateTime date) {
    return state.where((e) {
      return e.createdAt.year == date.year &&
          e.createdAt.month == date.month &&
          e.createdAt.day == date.day;
    }).toList();
  }

  List<JournalEntry> getRecentEntries({int limit = 10}) {
    final sorted = [...state]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted.take(limit).toList();
  }

  bool hasEntryToday() {
    final today = DateTime.now();
    return state.any((e) {
      return e.createdAt.year == today.year &&
          e.createdAt.month == today.month &&
          e.createdAt.day == today.day;
    });
  }
}
