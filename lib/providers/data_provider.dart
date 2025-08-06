import 'package:flutter/foundation.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/timer.dart';

class DataProvider extends ChangeNotifier {
  final List<Project> _projects = [];
  final List<Task> _tasks = [];
  final List<Timer> _timers = [];

  List<Project> get projects => List.unmodifiable(_projects);
  List<Task> get tasks => List.unmodifiable(_tasks);
  List<Timer> get timers => List.unmodifiable(_timers);

  void initializeSampleData() {
    // Add sample projects
    _projects.addAll([
      Project.create(
        name: 'Apexive: Content Planning',
        description: 'Content planning and strategy for Apexive',
        color: '#FFEB3B', // Yellow
        isFavorite: true,
        type: 'odoo',
        taskCount: 8,
      ),
      Project.create(
        name: 'SO069: HL.cafe Maintenance',
        description: 'Maintenance tasks for HL.cafe project',
        color: '#4CAF50', // Green
        isFavorite: true,
        type: 'odoo',
        taskCount: 6,
      ),
      Project.create(
        name: 'SO056 - Booqio V2',
        description: 'Booqio V2 development project',
        color: '#2196F3', // Medium blue
        isFavorite: false,
        type: 'odoo',
        taskCount: 12,
      ),
      Project.create(
        name: 'Local Development',
        description: 'Local development tasks',
        color: '#9C27B0', // Purple
        isFavorite: false,
        type: 'local',
        taskCount: 3,
      ),
      Project.create(
        name: 'Personal Tasks',
        description: 'Personal task management',
        color: '#FF9800', // Orange
        isFavorite: true,
        type: 'local',
        taskCount: 5,
      ),
      Project.create(
        name: 'Client Meeting Prep',
        description: 'Preparation for client meetings',
        color: '#E91E63', // Fushia
        isFavorite: false,
        type: 'odoo',
        taskCount: 4,
      ),
      Project.create(
        name: 'Documentation',
        description: 'Project documentation tasks',
        color: '#673AB7', // Dark purple
        isFavorite: false,
        type: 'odoo',
        taskCount: 7,
      ),
    ]);

    // Add sample tasks
    _tasks.addAll([
      Task.create(
        name: 'Get to know Apexer - Ivan',
        projectId: _projects[0].id,
        description: 'As a user, I would like to be able to buy a subscription, this would allow me to get a discount on the products and on the second stage of diagnosis',
        deadline: DateTime(2023, 11, 10),
        assignedTo: 'Ivan Zhuikov',
      ),
      Task.create(
        name: 'iOS app deployment',
        projectId: _projects[1].id,
        description: 'Deploy iOS app to App Store',
        deadline: DateTime(2023, 7, 20),
        assignedTo: 'Development Team',
      ),
      Task.create(
        name: 'Content Strategy Review',
        projectId: _projects[0].id,
        description: 'Review and update content strategy',
        deadline: DateTime(2023, 8, 15),
        assignedTo: 'Content Team',
      ),
      Task.create(
        name: 'Bug Fixes',
        projectId: _projects[2].id,
        description: 'Fix critical bugs in Booqio V2',
        deadline: DateTime(2023, 7, 25),
        assignedTo: 'QA Team',
      ),
      Task.create(
        name: 'Database Optimization',
        projectId: _projects[2].id,
        description: 'Optimize database performance',
        deadline: DateTime(2023, 8, 5),
        assignedTo: 'Backend Team',
      ),
      Task.create(
        name: 'UI/UX Improvements',
        projectId: _projects[2].id,
        description: 'Improve user interface and experience',
        deadline: DateTime(2023, 8, 10),
        assignedTo: 'Frontend Team',
      ),
    ]);

    // Add sample timers
    _timers.addAll([
      Timer.create(
        description: 'iOS app deployment with',
        projectId: _projects[1].id,
        taskId: _tasks[1].id,
        isFavorite: true,
      ),
      Timer.create(
        description: 'iOS app deployment with',
        projectId: _projects[1].id,
        taskId: _tasks[1].id,
        isFavorite: false,
      ),
      Timer.create(
        description: 'iOS app deployment with',
        projectId: _projects[1].id,
        taskId: _tasks[1].id,
        isFavorite: false,
      ),
    ]);

    // Debug: Print the number of projects and tasks created
    print('DataProvider: Created ${_projects.length} projects and ${_tasks.length} tasks');
    
    // Check for duplicate project IDs
    final projectIds = _projects.map((p) => p.id).toList();
    final uniqueProjectIds = projectIds.toSet();
    if (projectIds.length != uniqueProjectIds.length) {
      print('DataProvider: WARNING - Duplicate project IDs detected!');
      print('Project IDs: $projectIds');
    }
    
    // Check for duplicate task IDs
    final taskIds = _tasks.map((t) => t.id).toList();
    final uniqueTaskIds = taskIds.toSet();
    if (taskIds.length != uniqueTaskIds.length) {
      print('DataProvider: WARNING - Duplicate task IDs detected!');
      print('Task IDs: $taskIds');
    }
    
    notifyListeners();
  }

  Project? getProjectById(String id) {
    try {
      return _projects.firstWhere((project) => project.id == id);
    } catch (e) {
      return null;
    }
  }

  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Task> getTasksByProjectId(String projectId) {
    return _tasks.where((task) => task.projectId == projectId).toList();
  }

  void addProject(Project project) {
    _projects.add(project);
    notifyListeners();
  }

  void addTask(Task task) {
    _tasks.add(task);
    notifyListeners();
  }

  void addTimer(Timer timer) {
    _timers.add(timer);
    notifyListeners();
  }

  void updateProject(Project project) {
    final index = _projects.indexWhere((p) => p.id == project.id);
    if (index != -1) {
      _projects[index] = project;
      notifyListeners();
    }
  }

  void updateTask(Task task) {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
      notifyListeners();
    }
  }

  void deleteProject(String projectId) {
    _projects.removeWhere((project) => project.id == projectId);
    notifyListeners();
  }

  void deleteTask(String taskId) {
    _tasks.removeWhere((task) => task.id == taskId);
    notifyListeners();
  }
} 