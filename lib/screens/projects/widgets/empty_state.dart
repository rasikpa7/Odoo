import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../theme/design_system.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isSmallScreen;
  final bool showGetStartedButton;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.isSmallScreen = false,
    this.showGetStartedButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(isSmallScreen ? DesignSystem.spacing24 : DesignSystem.spacing32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(isSmallScreen ? DesignSystem.spacing24 : DesignSystem.spacing32),
              decoration: BoxDecoration(
                color: DesignSystem.surfaceLight.withOpacity(0.1),
                borderRadius: BorderRadius.circular(DesignSystem.radius16),
              ),
              child: Icon(
                icon,
                color: DesignSystem.textPrimary,
                size: isSmallScreen ? 48 : 64,
              ),
            ),
            const SizedBox(height: DesignSystem.spacing24),
            Text(
              title,
              style: DesignSystem.headlineMedium.copyWith(
                color: DesignSystem.textPrimary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: DesignSystem.spacing12),
            Text(
              subtitle,
              style: DesignSystem.bodyLarge.copyWith(
                color: DesignSystem.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (showGetStartedButton) ...[
              const SizedBox(height: DesignSystem.spacing32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.go('/create'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: DesignSystem.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: DesignSystem.spacing16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(DesignSystem.radius12),
                    ),
                  ),
                  child: Text(
                    'Get Started',
                    style: DesignSystem.bodyLarge.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
} 