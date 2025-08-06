import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../models/task.dart';
import '../../../providers/data_provider.dart';
import '../../../theme/design_system.dart';

class TaskHeader extends StatelessWidget {
  final String taskId;
  final VoidCallback onEditTap;

  const TaskHeader({
    super.key,
    required this.taskId,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final task = dataProvider.getTaskById(taskId);
        final project = task != null ? dataProvider.getProjectById(task.projectId) : null;

        if (task == null) {
          return Container(
            padding: const EdgeInsets.all(DesignSystem.spacing16),
            child: const Center(
              child: Text('Task not found'),
            ),
          );
        }

        return Container(
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing16,
            vertical: DesignSystem.spacing12,
          ),
          child: Row(
            children: [
              IconButton(
                icon: Icon(
                  Icons.arrow_back,
                  color: DesignSystem.textPrimary,
                ),
                onPressed: () => context.go('/'),
                constraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
              ),
              Expanded(
                child: Text(
                  task.name,
                  style: DesignSystem.headlineSmall.copyWith(
                    color: DesignSystem.textPrimary,
                    fontSize: 16

                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                icon: Icon(
                  Icons.edit,
                  color: DesignSystem.textPrimary,
                ),
                onPressed: onEditTap,
                constraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
} 