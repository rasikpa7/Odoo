import 'package:flutter/material.dart';
import '../../../theme/design_system.dart';

class TabNavigation extends StatelessWidget {
  final int selectedTabIndex;
  final Function(int) onTabChanged;
  final bool isSmallScreen;

  const TabNavigation({
    super.key,
    required this.selectedTabIndex,
    required this.onTabChanged,
    this.isSmallScreen = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isSmallScreen ? DesignSystem.spacing12 : DesignSystem.spacing16),
      child: Row(
        children: [
          for (int i = 0; i < 3; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onTabChanged(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing12),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: selectedTabIndex == i 
                            ? DesignSystem.textPrimary
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                  ),
                  child: Text(
                    _getTabTitle(i),
                    style: DesignSystem.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                      color: selectedTabIndex == i 
                          ? DesignSystem.textPrimary
                          : DesignSystem.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  String _getTabTitle(int index) {
    switch (index) {
      case 0:
        return 'Favorites';
      case 1:
        return 'Odoo';
      case 2:
        return 'Local';
      default:
        return '';
    }
  }
} 