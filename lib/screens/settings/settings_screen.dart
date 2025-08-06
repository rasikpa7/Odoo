import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../theme/design_system.dart';
import '../../widgets/bottom_navigation.dart';

class SettingsScreen extends StatelessWidget {
  final int currentBottomNavIndex;
  final Function(int) onBottomNavTap;

  const SettingsScreen({
    super.key,
    required this.currentBottomNavIndex,
    required this.onBottomNavTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: DesignSystem.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: DesignSystem.spacing16,
                  vertical: DesignSystem.spacing12,
                ),
                child: Text(
                  'Settings',
                  style: DesignSystem.headlineLarge.copyWith(
                    color: DesignSystem.textPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              // Settings Content
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(DesignSystem.spacing16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Theme Section
                      _buildSettingsSection(
                        'Theme',
                        [
                          _buildSettingsThemeToggle(),
                        ],
                      ),
                      
                      const SizedBox(height: DesignSystem.spacing32),
                      
                      // Synchronizations Section
                      _buildSettingsSection(
                        'Synchronizations',
                        [
                          _buildSyncCard(
                            'Odoo',
                            'odoo.com',
                            Icons.business,
                            DesignSystem.primary,
                            () {},
                          ),
                          const SizedBox(height: DesignSystem.spacing12),
                          _buildSyncCard(
                            'GitHub',
                            'github.com',
                            Icons.code,
                            DesignSystem.textPrimary,
                            () {},
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: DesignSystem.spacing32),
                      
                      // Policy Section
                      _buildSettingsSection(
                        'Policy',
                        [
                          _buildPolicyButton('Privacy Policy', () {}),
                          const SizedBox(height: DesignSystem.spacing12),
                          _buildPolicyButton('Terms of Service', () {}),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: currentBottomNavIndex,
        onTap: onBottomNavTap,
      ),
    );
  }

  Widget _buildSettingsSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: DesignSystem.headlineMedium.copyWith(
            color: DesignSystem.textPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: DesignSystem.spacing16),
        ...children,
      ],
    );
  }

  Widget _buildSettingsThemeToggle() {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return Container(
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
              Icon(
                Icons.dark_mode,
                color: DesignSystem.textPrimary,
                size: 24,
              ),
              const SizedBox(width: DesignSystem.spacing16),
              Expanded(
                child: Text(
                  'Dark Theme',
                  style: DesignSystem.bodyLarge.copyWith(
                    color: DesignSystem.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Switch(
                value: themeProvider.isDarkTheme,
                onChanged: (value) {
                  if (value) {
                    themeProvider.setDarkTheme();
                  } else {
                    themeProvider.setLightTheme();
                  }
                },
                activeColor: DesignSystem.primary,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSyncCard(String title, String subtitle, IconData icon, Color color, VoidCallback onSync) {
    return Container(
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
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(DesignSystem.radius8),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: DesignSystem.spacing16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: DesignSystem.bodyLarge.copyWith(
                    color: DesignSystem.textPrimary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: DesignSystem.bodyMedium.copyWith(
                    color: DesignSystem.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: onSync,
            child: Text(
              'Sync',
              style: DesignSystem.bodyMedium.copyWith(
                color: DesignSystem.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPolicyButton(String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            Expanded(
              child: Text(
                title,
                style: DesignSystem.bodyLarge.copyWith(
                  color: DesignSystem.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: DesignSystem.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
} 