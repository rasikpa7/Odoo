import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/project.dart';
import '../theme/design_system.dart';

class ProjectCard extends StatelessWidget {
  final Project project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go('/project/${project.id}'),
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
            // Project color indicator
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: _getProjectColor(project.color),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: DesignSystem.spacing12),
            
            // Project info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    project.name,
                    style: DesignSystem.bodyLarge.copyWith(
                      color: DesignSystem.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: DesignSystem.spacing4),
                  Text(
                    project.type.toUpperCase(),
                    style: DesignSystem.bodyMedium.copyWith(
                      color: DesignSystem.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            
            // Favorite indicator
            if (project.isFavorite)
              Icon(
                Icons.star,
                color: DesignSystem.warning,
                size: 20,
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