import 'package:equatable/equatable.dart';
import 'package:hive/hive.dart';

part 'focus_session.g.dart';

@HiveType(typeId: 4)
class FocusSession extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final int durationMinutes;

  @HiveField(2)
  final DateTime startedAt;

  @HiveField(3)
  final DateTime? endedAt;

  @HiveField(4)
  final String? notes;

  FocusSession({
    required this.id,
    required this.durationMinutes,
    required this.startedAt,
    this.endedAt,
    this.notes,
  });

  @override
  List<Object?> get props => [id, durationMinutes, startedAt, endedAt, notes];

  FocusSession copyWith({
    String? id,
    int? durationMinutes,
    DateTime? startedAt,
    DateTime? endedAt,
    String? notes,
  }) {
    return FocusSession(
      id: id ?? this.id,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      startedAt: startedAt ?? this.startedAt,
      endedAt: endedAt ?? this.endedAt,
      notes: notes ?? this.notes,
    );
  }
}
