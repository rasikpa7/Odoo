import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/design_system.dart';

class BottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: DesignSystem.primaryLight,
      ),
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                filledAsset: 'timesheet_filled_icon.svg',
                unfilledAsset: 'timesheet_filled_icon.svg', // Using filled for both states
                label: 'Timesheets',
                isActive: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _buildBottomNavItem(
                filledAsset: 'projects_filled_icon.svg',
                unfilledAsset: 'projects_icon.svg',
                label: 'Projects',
                isActive: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _buildBottomNavItem(
                filledAsset: 'settings_filled_icon.svg',
                unfilledAsset: 'settings.svg',
                label: 'Settings',
                isActive: currentIndex == 2,
                onTap: () => onTap(2),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required String filledAsset,
    required String unfilledAsset,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    final assetToUse = isActive ? filledAsset : unfilledAsset;
    
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildSvgIcon(assetToUse, isActive),
          const SizedBox(height: DesignSystem.spacing4),
          Text(
            label,
            style: DesignSystem.labelMedium.copyWith(
              color: isActive 
                  ? DesignSystem.textPrimary
                  : DesignSystem.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSvgIcon(String assetName, bool isActive) {
    return SvgPicture.asset(
      'assets/svg/$assetName',
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(
        isActive 
            ? DesignSystem.textPrimary
            : DesignSystem.textSecondary,
        BlendMode.srcIn,
      ),
      placeholderBuilder: (context) => _buildFallbackIcon(isActive),
    );
  }

  Widget _buildFallbackIcon(bool isActive) {
    // Fallback to Material Icons if SVG fails to load
    return Icon(
      Icons.circle, // Generic fallback icon
      size: 24,
      color: isActive 
          ? DesignSystem.textPrimary
          : DesignSystem.textSecondary,
    );
  }
} 