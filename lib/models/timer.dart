import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

enum TimerStatus {
  running,
  paused,
  completed,
  stopped,
}

class Timer extends Equatable {
  final String id;
  final String description;
  final String projectId;
  final String taskId;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime? startedAt;
  final DateTime? completedAt;
  final Duration totalTime;
  final Duration currentSessionTime;
  final TimerStatus status;

  const Timer({
    required this.id,
    required this.description,
    required this.projectId,
    required this.taskId,
    this.isFavorite = false,
    required this.createdAt,
    this.startedAt,
    this.completedAt,
    this.totalTime = Duration.zero,
    this.currentSessionTime = Duration.zero,
    this.status = TimerStatus.stopped,
  });

  Timer copyWith({
    String? id,
    String? description,
    String? projectId,
    String? taskId,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? startedAt,
    DateTime? completedAt,
    Duration? totalTime,
    Duration? currentSessionTime,
    TimerStatus? status,
  }) {
    return Timer(
      id: id ?? this.id,
      description: description ?? this.description,
      projectId: projectId ?? this.projectId,
      taskId: taskId ?? this.taskId,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      totalTime: totalTime ?? this.totalTime,
      currentSessionTime: currentSessionTime ?? this.currentSessionTime,
      status: status ?? this.status,
    );
  }

  factory Timer.create({
    required String description,
    required String projectId,
    required String taskId,
    bool isFavorite = false,
  }) {
    return Timer(
      id: const Uuid().v4(),
      description: description,
      projectId: projectId,
      taskId: taskId,
      isFavorite: isFavorite,
      createdAt: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        description,
        projectId,
        taskId,
        isFavorite,
        createdAt,
        startedAt,
        completedAt,
        totalTime,
        currentSessionTime,
        status,
      ];
} 