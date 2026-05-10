import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:life_os/models/focus_session.dart';
import 'package:life_os/services/storage_service.dart';
import 'package:uuid/uuid.dart';

final focusProvider = StateNotifierProvider<FocusNotifier, List<FocusSession>>((ref) {
  return FocusNotifier();
});

final timerProvider = StateProvider<TimerState>((ref) => const TimerState());

class TimerState {
  final int secondsRemaining;
  final bool isRunning;
  final int totalSeconds;

  const TimerState({
    this.secondsRemaining = 0,
    this.isRunning = false,
    this.totalSeconds = 0,
  });

  TimerState copyWith({
    int? secondsRemaining,
    bool? isRunning,
    int? totalSeconds,
  }) {
    return TimerState(
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      isRunning: isRunning ?? this.isRunning,
      totalSeconds: totalSeconds ?? this.totalSeconds,
    );
  }
}

class FocusNotifier extends StateNotifier<List<FocusSession>> {
  final _storage = StorageService();
  
  FocusNotifier() : super([]) {
    _loadSessions();
  }

  void _loadSessions() {
    state = _storage.getFocusSessions();
  }

  Future<void> addSession(int durationMinutes, {String? notes}) async {
    const uuid = Uuid();
    final session = FocusSession(
      id: uuid.v4(),
      durationMinutes: durationMinutes,
      startedAt: DateTime.now(),
      endedAt: null,
      notes: notes,
    );
    await _storage.addFocus(session);
    _loadSessions();
  }

  Future<void> completeSession(String id) async {
    final session = state.firstWhere((s) => s.id == id);
    final updated = session.copyWith(endedAt: DateTime.now());
    await _storage.updateFocus(id, updated);
    _loadSessions();
  }

  Future<void> deleteSession(String id) async {
    await _storage.deleteFocus(id);
    _loadSessions();
  }

  List<FocusSession> getSessionsForDate(DateTime date) {
    return state.where((s) {
      return s.startedAt.year == date.year &&
          s.startedAt.month == date.month &&
          s.startedAt.day == date.day;
    }).toList();
  }

  int getTotalFocusTimeToday() {
    final today = DateTime.now();
    final todaySessions = getSessionsForDate(today);
    return todaySessions.fold<int>(0, (sum, session) => sum + session.durationMinutes);
  }

  int getTotalFocusTimeThisWeek() {
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    final sessions = state.where((s) => s.startedAt.isAfter(sevenDaysAgo)).toList();
    return sessions.fold<int>(0, (sum, session) => sum + session.durationMinutes);
  }
}
