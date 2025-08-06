import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../theme/design_system.dart';

class EmptyState extends StatelessWidget {
  final int tabIndex;
  final bool isProjectsScreen;

  const EmptyState({
    super.key,
    required this.tabIndex,
    required this.isProjectsScreen,
  });

  @override
  Widget build(BuildContext context) {
    if (tabIndex == 1 && !isProjectsScreen) { // Odoo tab for timesheets
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 192,
                height: 192,
                padding: const EdgeInsets.all(DesignSystem.spacing40),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(DesignSystem.radius16),
                ),
                child: SvgPicture.asset(
                  'assets/svg/odoo_text_logo.svg',
                  width: 50,
                  height: 50,
                ),
              ),
              const SizedBox(height: DesignSystem.spacing32),
              Text(
                "You don't have any odoo timesheets",
                style: DesignSystem.displayMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: DesignSystem.spacing12),
              Text(
                'Synchronize with odoo to get started',
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: DesignSystem.spacing32),
              GestureDetector(
                onTap: () => context.go('/create'),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: DesignSystem.spacing16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.10),
                    borderRadius: BorderRadius.circular(DesignSystem.radius12),
                  ),
                  child: Center(
                    child: Text(
                      'Get Started',
                      style: DesignSystem.bodyLarge.copyWith(
                        fontWeight: FontWeight.w600,
                        color: DesignSystem.textPrimary,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    } else if (tabIndex == 1 && isProjectsScreen) { // Odoo tab for projects
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 192,
                height: 192,
                padding: const EdgeInsets.all(DesignSystem.spacing40),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(DesignSystem.radius16),
                ),
                child: SvgPicture.asset(
                  'assets/svg/odoo_text_logo.svg',
                  width: 50,
                  height: 50,
                ),
              ),
              const SizedBox(height: DesignSystem.spacing32),
              Text(
                "You don't have any odoo projects",
                style: DesignSystem.displayMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: DesignSystem.spacing12),
              Text(
                'Synchronize with odoo to get started',
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    } else if (tabIndex == 0) { // Favorites tab
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
             Container(
              width: 192,
              height: 192,
              padding: const EdgeInsets.all(DesignSystem.spacing40),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(DesignSystem.radius16),
              ),
               child: SvgPicture.asset(
                'assets/svg/favorite_icon.svg',
                width: 50,
                height: 50,
               ),
             ),
              const SizedBox(height: DesignSystem.spacing32),
              Text(
                'No favorites yet',
                style: DesignSystem.displayMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: DesignSystem.spacing12),
              Text(
                'Mark items as favorite to see them here',
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    } else { // Local tab
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(DesignSystem.spacing32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 192,
                height: 192,
                padding: const EdgeInsets.all(DesignSystem.spacing40),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(DesignSystem.radius16),
                ),
                child: SvgPicture.asset(
                  'assets/svg/timesheet_filled_icon.svg',
                  width: 50,
                  height: 50,
                ),
              ),
              const SizedBox(height: DesignSystem.spacing32),
              Text(
                'You don\'t have any local timesheets',
                style: DesignSystem.displayMedium.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: DesignSystem.spacing12),
              Text(
                'Create a timer to begin tracking now',
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }
  }
} 