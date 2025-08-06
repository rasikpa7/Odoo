import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/design_system.dart';

class FloatingActions extends StatelessWidget {
  final VoidCallback onSortTap;
  final VoidCallback onAddTap;

  const FloatingActions({
    super.key,
    required this.onSortTap,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Sort button
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: DesignSystem.surfaceLight,
            borderRadius: BorderRadius.circular(DesignSystem.radius16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              Icons.swap_vert,
              color: DesignSystem.textPrimary,
              size: 24,
            ),
            onPressed: onSortTap,
          ),
        ),
        const SizedBox(width: DesignSystem.spacing12),
        // Add task button
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: DesignSystem.surfaceLight,
            borderRadius: BorderRadius.circular(DesignSystem.radius16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            icon: Icon(
              Icons.add,
              color: DesignSystem.textPrimary,
              size: 24,
            ),
            onPressed: onAddTap,
          ),
        ),
      ],
    );
  }
} 