# Life OS Feature Implementation TODO

## Status
- [ ] In Progress
- [ ] Completed

## Steps
1. **Setup Dependencies** ✅
   - Add hive_flutter, hive, path_provider, fl_chart to pubspec.yaml
   - `flutter pub get`
   - Delete duplicate lib/screens/dashboard_screen.dart

2. **Data Models** ✅ (generating adapters)
   - lib/models/task_model.dart
   - lib/models/habit_model.dart
   - lib/models/mood_entry.dart
   - lib/models/journal_entry.dart
   - lib/models/focus_session.dart

2. **Data Models**
   - lib/models/task.dart
   - lib/models/habit.dart
   - lib/models/mood_entry.dart
   - lib/models/journal_entry.dart
   - lib/models/focus_session.dart

3. **Storage Service** ✅
   - lib/services/storage_service.dart (Hive init, CRUD)

4. **Providers/State**
   - lib/providers/

5. **Feature Screens**
   - tasks_screen.dart (CRUD list, priority, due date)
   - habits_screen.dart (list, checkin, streak)
   - mood_screen.dart (select, log, chart)
   - focus_screen.dart (pomodoro timer)
   - life_drain_screen.dart (input calc)
   - journal_screen.dart (notes list/history)
   - wellbeing_screen.dart (screen time input/trend)

6. **Update Dashboard**
   - Nav from cards to screens
   - Add summaries (today tasks, streak, mood avg, life score)
   - Life Score computation

7. **Router Updates**
   - Add all routes /tasks etc.

8. **Polish**
   - Bottom nav
   - Themes consistent
   - Test

Track progress by editing this file after each major step.

