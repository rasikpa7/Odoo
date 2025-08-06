import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../models/project.dart';
import '../../../theme/design_system.dart';

class ProjectCard extends StatelessWidget {
  final Project project;
  final bool isSmallScreen;

  const ProjectCard({
    super.key,
    required this.project,
    this.isSmallScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/project/${project.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: DesignSystem.spacing12),
        padding: EdgeInsets.all(isSmallScreen ? DesignSystem.spacing16 : DesignSystem.spacing20),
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
            // Project color indicator
            Container(
              width: 4,
              height: 40,
              decoration: BoxDecoration(
                color: _getProjectColor(project.color),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: DesignSystem.spacing16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          project.name,
                          style: DesignSystem.bodyLarge.copyWith(
                            color: DesignSystem.textPrimary,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        project.isFavorite ? Icons.star : Icons.star_border,
                        color: project.isFavorite 
                            ? DesignSystem.warning 
                            : DesignSystem.textSecondary,
                        size: 20,
                      ),
                    ],
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  Text(
                    '${project.taskCount ?? 0} Tasks',
                    style: DesignSystem.bodyMedium.copyWith(
                      color: DesignSystem.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getProjectColor(String? colorHex) {
    if (colorHex == null) return DesignSystem.primary;
    try {
      return Color(int.parse(colorHex.replaceAll('#', '0xFF')));
    } catch (e) {
      return DesignSystem.primary;
    }
  }
} 