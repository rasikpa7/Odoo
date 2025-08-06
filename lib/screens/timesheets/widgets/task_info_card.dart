import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/task.dart';
import '../../../providers/data_provider.dart';
import '../../../theme/design_system.dart';

class TaskInfoCard extends StatelessWidget {
  final String taskId;

  const TaskInfoCard({
    super.key,
    required this.taskId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<DataProvider>(
      builder: (context, dataProvider, child) {
        final task = dataProvider.getTaskById(taskId);
        final project = task != null ? dataProvider.getProjectById(task.projectId) : null;

        if (task == null || project == null) {
          return const SizedBox.shrink();
        }

        return Container(
          margin: const EdgeInsets.only(bottom: DesignSystem.spacing16),
          padding: const EdgeInsets.all(DesignSystem.spacing16),
          decoration: BoxDecoration(
            color: DesignSystem.surfaceLight.withOpacity(0.1),
            borderRadius: BorderRadius.circular(DesignSystem.radius12),
            border: Border.all(
              color: DesignSystem.surfaceLight.withOpacity(0.2),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.business,
                    color: DesignSystem.textSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: DesignSystem.spacing8),
                  Expanded(
                    child: Text(
                      project.name ,
                      style: DesignSystem.bodyLarge.copyWith(
                        color: DesignSystem.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: DesignSystem.spacing8),
              Row(
                children: [
                  Icon(
                    Icons.description,
                    color: DesignSystem.textSecondary,
                    size: 20,
                  ),
                  const SizedBox(width: DesignSystem.spacing8),
                  Expanded(
                    child: Text(
                      task.description ?? 'No description',
                      style: DesignSystem.bodyMedium.copyWith(
                        color: DesignSystem.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
} 