import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../models/task.dart';
import '../../../theme/design_system.dart';

class TaskCard extends StatelessWidget {
  final Task task;

  const TaskCard({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/task/${task.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
        padding: const EdgeInsets.all(DesignSystem.spacing16),
        decoration: BoxDecoration(
          color: DesignSystem.surfaceLight.withOpacity(0.1),
          borderRadius: BorderRadius.circular(DesignSystem.radius12),
          border: Border.all(
            color: DesignSystem.surfaceLight.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            // Task indicator
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: DesignSystem.primary,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: DesignSystem.spacing12),
            
            // Task info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.name,
                    style: DesignSystem.bodyLarge.copyWith(
                      color: DesignSystem.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  Text(
                    task.deadline != null 
                        ? 'Deadline: ${_formatDate(task.deadline!)}'
                        : 'No deadline',
                    style: DesignSystem.bodyMedium.copyWith(
                      color: DesignSystem.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // Timer button
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DesignSystem.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(DesignSystem.radius8),
              ),
              child: IconButton(
                icon: Icon(
                  Icons.timer,
                  color: DesignSystem.primary,
                  size: 20,
                ),
                onPressed: () {
                  // Timer logic would go here
                },
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
} 