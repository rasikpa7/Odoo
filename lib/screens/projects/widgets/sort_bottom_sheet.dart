import 'package:flutter/material.dart';
import '../../../theme/design_system.dart';

class SortBottomSheet extends StatelessWidget {
  final String selectedOption;
  final Function(String) onOptionSelected;

  const SortBottomSheet({
    super.key,
    required this.selectedOption,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Sort by',
            style: DesignSystem.headlineMedium.copyWith(
              color: DesignSystem.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: DesignSystem.spacing24),
          _buildSortOption('Recent', selectedOption == 'Recent'),
          const SizedBox(height: DesignSystem.spacing16),
          _buildSortOption('Oldest', selectedOption == 'Oldest'),
          const SizedBox(height: DesignSystem.spacing24),
        ],
      ),
    );
  }

  Widget _buildSortOption(String option, bool isSelected) {
    return GestureDetector(
      onTap: () => onOptionSelected(option),
      child: Row(
        children: [
          Icon(
            isSelected ? Icons.check : null,
            color: DesignSystem.textSecondary,
            size: 20,
          ),
          const SizedBox(width: DesignSystem.spacing12),
          Text(
            option,
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
} 