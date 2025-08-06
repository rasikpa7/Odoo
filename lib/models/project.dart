import 'package:equatable/equatable.dart';

class Project extends Equatable {
  final String id;
  final String name;
  final String? description;
  final String? color;
  final bool isFavorite;
  final String type;
  final int? taskCount;

  const Project({
    required this.id,
    required this.name,
    this.description,
    this.color,
    this.isFavorite = false,
    this.type = 'odoo',
    this.taskCount,
  });

  Project copyWith({
    String? id,
    String? name,
    String? description,
    String? color,
    bool? isFavorite,
    String? type,
    int? taskCount,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      color: color ?? this.color,
      isFavorite: isFavorite ?? this.isFavorite,
      type: type ?? this.type,
      taskCount: taskCount ?? this.taskCount,
    );
  }

  factory Project.create({
    required String name,
    String? description,
    String? color,
    bool isFavorite = false,
    String type = 'odoo',
    int? taskCount,
  }) {
    return Project(
      id: '${DateTime.now().millisecondsSinceEpoch}_${DateTime.now().microsecondsSinceEpoch}',
      name: name,
      description: description,
      color: color,
      isFavorite: isFavorite,
      type: type,
      taskCount: taskCount,
    );
  }

  @override
  List<Object?> get props => [id, name, description, color, isFavorite, type, taskCount];
} 