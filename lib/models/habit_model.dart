import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'habit_model.g.dart';

@HiveType(typeId: 1)
class HabitModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final DateTime createdAt;

  @HiveField(4)
  final int streak;

  @HiveField(5)
  final DateTime? lastCheckedIn;

  HabitModel({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    this.streak = 0,
    this.lastCheckedIn,
  });

  @override
  List<Object?> get props => [id, name, description, createdAt, streak, lastCheckedIn];

  HabitModel copyWith({
    String? id,
    String? name,
    String? description,
    DateTime? createdAt,
    int? streak,
    DateTime? lastCheckedIn,
  }) {
    return HabitModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      streak: streak ?? this.streak,
      lastCheckedIn: lastCheckedIn ?? this.lastCheckedIn,
    );
  }
}
