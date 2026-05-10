import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String? description;

  @HiveField(3)
  final String priority;

  @HiveField(4)
  final DateTime? dueDate;

  @HiveField(5)
  final bool completed;

  TaskModel({
    required this.id,
    required this.title,
    this.description,
    this.priority = 'medium',
    this.dueDate,
    this.completed = false,
  });

  @override
  List<Object?> get props => [id, title, description, priority, dueDate, completed];

  TaskModel copyWith({
    String? id,
    String? title,
    String? description,
    String? priority,
    DateTime? dueDate,
    bool? completed,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      priority: priority ?? this.priority,
      dueDate: dueDate ?? this.dueDate,
      completed: completed ?? this.completed,
    );
  }
}
