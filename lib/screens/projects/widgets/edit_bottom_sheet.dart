import 'package:flutter/material.dart';
import '../../../theme/design_system.dart';

class EditBottomSheet extends StatelessWidget {
  final VoidCallback onDelete;
  final VoidCallback onFavorite;

  const EditBottomSheet({
    super.key,
    required this.onDelete,
    required this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(DesignSystem.spacing24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildBottomSheetOption(
            icon: Icons.delete_outline,
            title: 'Delete',
            onTap: () {
              Navigator.pop(context);
              onDelete();
            },
          ),
          const SizedBox(height: DesignSystem.spacing16),
          _buildBottomSheetOption(
            icon: Icons.star_outline,
            title: 'Favorite',
            onTap: () {
              Navigator.pop(context);
              onFavorite();
            },
          ),
          const SizedBox(height: DesignSystem.spacing24),
        ],
      ),
    );
  }

  Widget _buildBottomSheetOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Icon(
            icon,
            color: DesignSystem.textPrimary,
            size: 24,
          ),
          const SizedBox(width: DesignSystem.spacing16),
          Text(
            title,
            style: DesignSystem.bodyLarge.copyWith(
              color: DesignSystem.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
} 