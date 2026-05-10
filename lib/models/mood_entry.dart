import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'mood_entry.g.dart';

@HiveType(typeId: 2)
class MoodEntry extends Equatable {
  @HiveField(0)
  final String mood;

  @HiveField(1)
  final DateTime timestamp;

  @HiveField(2)
  final String? notes;

  MoodEntry({
    required this.mood,
    required this.timestamp,
    this.notes,
  });

  @override
  List<Object?> get props => [mood, timestamp, notes];

  MoodEntry copyWith({
    String? mood,
    DateTime? timestamp,
    String? notes,
  }) {
    return MoodEntry(
      mood: mood ?? this.mood,
      timestamp: timestamp ?? this.timestamp,
      notes: notes ?? this.notes,
    );
  }
}
