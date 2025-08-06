import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/project.dart';
import '../../models/task.dart';
import '../../models/timer.dart';
import '../../providers/data_provider.dart';
import '../../providers/timer_provider.dart';
import '../../theme/design_system.dart';
import 'widgets/index.dart';

class ProjectDetailsScreen extends StatefulWidget {
  final String projectId;

  const ProjectDetailsScreen({
    super.key,
    required this.projectId,
  });

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  String _selectedSortOption = 'Recent';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              ProjectHeader(
                projectId: widget.projectId,
                onEditTap: _showEditBottomSheet,
              ),
              Expanded(
                child: _buildTaskList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActions(
        onSortTap: _showSortBottomSheet,
        onAddTap: () => context.go('/create'),
      ),
    );
  }

  Widget _buildTaskList() {
    return Consumer2<DataProvider, TimerProvider>(
      builder: (context, dataProvider, timerProvider, child) {
        final project = dataProvider.projects.firstWhere(
          (p) => p.id == widget.projectId,
          orElse: () => Project.create(name: 'Unknown Project'),
        );
        
        final projectTasks = dataProvider.tasks.where((task) => task.projectId == widget.projectId).toList();
        
        if (projectTasks.isEmpty) {
          return _buildEmptyState();
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing16,
            vertical: DesignSystem.spacing8,
          ),
          itemCount: projectTasks.length,
          itemBuilder: (context, index) {
            final task = projectTasks[index];
            return TaskCard(task: task);
          },
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(DesignSystem.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_outlined,
              size: 80,
              color: DesignSystem.textSecondary,
            ),
            const SizedBox(height: DesignSystem.spacing32),
            Text(
              'No tasks yet',
              style: DesignSystem.headlineMedium.copyWith(
                color: DesignSystem.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Text(
              'Create a task to get started',
              style: DesignSystem.bodyLarge.copyWith(
                color: DesignSystem.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: DesignSystem.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SortBottomSheet(
        selectedOption: _selectedSortOption,
        onOptionSelected: (option) {
          setState(() {
            _selectedSortOption = option;
          });
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showEditBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: DesignSystem.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => EditBottomSheet(
        onDelete: () {
          // Delete project logic would go here
          print('Delete project: ${widget.projectId}');
        },
        onFavorite: () {
          // Favorite project logic would go here
          print('Favorite project: ${widget.projectId}');
        },
      ),
    );
  }
} 