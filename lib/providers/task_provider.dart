import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../models/task_model.dart';
import '../services/storage_service.dart';

class TaskNotifier extends StateNotifier<List<TaskModel>> {
  TaskNotifier() : super([]) {
    loadTasks();
  }

  Future<void> loadTasks() async {
    final tasks = StorageService().getTasks();
    state = tasks;
  }

  Future<void> addTask(String title, {String? description, String priority = 'medium', DateTime? dueDate}) async {
    final task = TaskModel(
      id: Uuid().v4(),
      title: title,
      description: description,
      priority: priority,
      dueDate: dueDate,
    );
    await StorageService().addTask(task);
    await loadTasks();
  }

  Future<void> toggleComplete(String id) async {
    final task = state.firstWhere((t) => t.id == id, orElse: () => throw Exception('Task not found'));
    final updated = task.copyWith(completed: !task.completed);
    await StorageService().updateTask(id, updated);
    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await StorageService().deleteTask(id);
    await loadTasks();
  }
}

final taskProvider = StateNotifierProvider<TaskNotifier, List<TaskModel>>((ref) => TaskNotifier());
