import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class Task extends Equatable {
  final String id;
  final String name;
  final String projectId;
  final String? description;
  final DateTime? deadline;
  final String? assignedTo;

  const Task({
    required this.id,
    required this.name,
    required this.projectId,
    this.description,
    this.deadline,
    this.assignedTo,
  });

  Task copyWith({
    String? id,
    String? name,
    String? projectId,
    String? description,
    DateTime? deadline,
    String? assignedTo,
  }) {
    return Task(
      id: id ?? this.id,
      name: name ?? this.name,
      projectId: projectId ?? this.projectId,
      description: description ?? this.description,
      deadline: deadline ?? this.deadline,
      assignedTo: assignedTo ?? this.assignedTo,
    );
  }

  factory Task.create({
    required String name,
    required String projectId,
    String? description,
    DateTime? deadline,
    String? assignedTo,
  }) {
    return Task(
      id: const Uuid().v4(),
      name: name,
      projectId: projectId,
      description: description,
      deadline: deadline,
      assignedTo: assignedTo,
    );
  }

  @override
  List<Object?> get props => [id, name, projectId, description, deadline, assignedTo];
} 