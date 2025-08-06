import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../../models/project.dart';
import '../../../providers/data_provider.dart';
import '../../../theme/design_system.dart';

class ProjectHeader extends StatelessWidget {
  final String projectId;
  final VoidCallback onEditTap;

  const ProjectHeader({
    super.key,
    required this.projectId,
    required this.onEditTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: DesignSystem.spacing16,
        vertical: DesignSystem.spacing12,
      ),
      child: Row(
        children: [
          // Back button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: DesignSystem.surfaceLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back,
                color: DesignSystem.textPrimary,
                size: 20,
              ),
              onPressed: () => context.go('/'),
              padding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(width: DesignSystem.spacing12),
          // Project title
          Expanded(
            child: Consumer<DataProvider>(
              builder: (context, dataProvider, child) {
                final project = dataProvider.projects.firstWhere(
                  (p) => p.id == projectId,
                  orElse: () => Project.create(name: 'Unknown Project'),
                );
                return Text(
                  project.name,
                  style: DesignSystem.headlineLarge.copyWith(
                    color: DesignSystem.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                );
              },
            ),
          ),
          const SizedBox(width: DesignSystem.spacing12),
          // Edit button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: DesignSystem.surfaceLight.withOpacity(0.3),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: IconButton(
              icon: Icon(
                Icons.edit,
                color: DesignSystem.textPrimary,
                size: 20,
              ),
              onPressed: onEditTap,
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
} 