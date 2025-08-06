import 'package:flutter/material.dart';
import 'design_system.dart';

/// App Theme Configuration
/// Uses DesignSystem for consistent styling
class AppTheme {
  // ========================================
  // COLORS (Backward Compatibility)
  // ========================================
  
  static const Color primaryColor = DesignSystem.primaryDark;
  static const Color secondaryColor = DesignSystem.secondary;
  static const Color backgroundColor = DesignSystem.background;
  static const Color surfaceColor = DesignSystem.surface;
  
  // ========================================
  // GRADIENT (Backward Compatibility)
  // ========================================
  
  static const LinearGradient backgroundGradient = DesignSystem.backgroundGradient;
  
  // ========================================
  // TYPOGRAPHY (Backward Compatibility)
  // ========================================
  
  static const TextStyle headline1 = DesignSystem.displayLarge;
  static const TextStyle headline2 = DesignSystem.displayMedium;
  static const TextStyle headline4 = DesignSystem.headlineLarge;
  static const TextStyle headline5 = DesignSystem.headlineMedium;
  
  static const TextStyle body1 = DesignSystem.bodyLarge;
  static const TextStyle body2 = DesignSystem.bodyMedium;
  
  static const TextStyle label2 = DesignSystem.labelMedium;
  
  // ========================================
  // THEME DATA
  // ========================================
  
  static ThemeData _buildThemeData(bool isDarkTheme) {
    return ThemeData(
      useMaterial3: true,
      fontFamily: DesignSystem.fontFamily,
      brightness: isDarkTheme ? Brightness.dark : Brightness.light,
      
      // Color Scheme
      colorScheme: ColorScheme(
        brightness: isDarkTheme ? Brightness.dark : Brightness.light,
        primary: DesignSystem.primary,
        secondary: DesignSystem.secondary,
        surface: DesignSystem.surface,
        background: DesignSystem.background,
        error: Colors.red,
        onPrimary: DesignSystem.textPrimary,
        onSecondary: DesignSystem.textPrimary,
        onSurface: DesignSystem.textPrimary,
        onBackground: DesignSystem.textPrimary,
        onError: DesignSystem.textPrimary,
      ),
      
      // App Bar Theme
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: DesignSystem.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: DesignSystem.headlineLarge.copyWith(
          color: DesignSystem.textPrimary,
        ),
      ),
      
      // Card Theme
      cardTheme: CardThemeData(
        color: DesignSystem.surfaceLight.withOpacity(0.1),
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radius12),
        ),
      ),
      
      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignSystem.primary,
          foregroundColor: DesignSystem.textPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: DesignSystem.spacing24,
            vertical: DesignSystem.spacing16,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radius12),
          ),
          elevation: 0,
        ),
      ),
      
      // Icon Button Theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          backgroundColor: DesignSystem.surfaceLight.withOpacity(0.3),
          foregroundColor: DesignSystem.textPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(DesignSystem.radius12),
          ),
        ),
      ),
      
      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignSystem.surfaceLight.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radius8),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radius8),
          borderSide: BorderSide(
            color: DesignSystem.textSecondary.withOpacity(0.2),
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DesignSystem.radius8),
          borderSide: BorderSide(
            color: DesignSystem.primary,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignSystem.spacing16,
          vertical: DesignSystem.spacing16,
        ),
      ),
      
      // Text Theme
      textTheme: TextTheme(
        displayLarge: DesignSystem.displayLarge,
        displayMedium: DesignSystem.displayMedium,
        headlineLarge: DesignSystem.headlineLarge,
        headlineMedium: DesignSystem.headlineMedium,
        bodyLarge: DesignSystem.bodyLarge,
        bodyMedium: DesignSystem.bodyMedium,
        labelMedium: DesignSystem.labelMedium,
      ),
    );
  }
  
  static ThemeData get lightTheme => _buildThemeData(false);
  static ThemeData get darkTheme => _buildThemeData(true);
}

 