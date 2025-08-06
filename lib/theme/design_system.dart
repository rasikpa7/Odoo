import 'package:flutter/material.dart';

/// Complete Design System for Odoo Timer App
/// Based on Figma designs and Material 3 principles
class DesignSystem {
  // ========================================
  // COLOR PALETTE
  // ========================================
  
  /// Primary Colors
  static const Color primaryDark = Color(0xFF0C1D4D);
  static const Color primaryLight = Color(0xFF214ECC);
  static const Color primary = Color(0xFF1A2F5F);
  
  /// Secondary Colors
  static const Color secondary = Color(0xFF214ECC);
  
  /// Background Colors
  static const Color background = Color(0xFF0C1D4D);
  static const Color surface = Color(0xFF1A2F5F);
  static const Color surfaceLight = Color(0xFF2A3F6F);
  
  /// Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB3B3B3);
  
  /// Status Colors
  static const Color warning = Color(0xFFFF9800);
  
  /// Project Colors
  static const Color projectYellowLight = Color(0xFFFFF176);
  
  /// Gradient
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryDark, primaryLight],
  );
  
  // ========================================
  // TYPOGRAPHY
  // ========================================
  
  /// Font Family
  static const String fontFamily = 'Inter';
  
  /// Display Styles
  static const TextStyle displayLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.125,
  );
  
  static const TextStyle displayMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.25,
    height: 1.143,
  );
  
  /// Headline Styles
  static const TextStyle headlineLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.273,
  );
  
  static const TextStyle headlineMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.2,
  );
   static const TextStyle headlineSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    letterSpacing: 0,
    height: 1.222,
  );
  
  /// Body Styles
  static const TextStyle bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.5,
    height: 1.5,
  );
  
  static const TextStyle bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    letterSpacing: 0.25,
    height: 1.429,
  );
  
  /// Label Styles
  static const TextStyle labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.5,
    height: 1.333,
  );
  
  // ========================================
  // SPACING
  // ========================================
  
  /// Spacing Scale (8px base)
  static const double spacing4 = 4.0;
  static const double spacing8 = 8.0;
  static const double spacing12 = 12.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  
  /// Border Radius
  static const double radius8 = 8.0;
  static const double radius12 = 12.0;
  static const double radius16 = 16.0;
  static const double radius32 = 32.0;
  
  // ========================================
  // UTILITY METHODS
  // ========================================
  
  /// Format Duration for Display
  static String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String hours = twoDigits(duration.inHours);
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    
    if (duration.inHours > 0) {
      return '$hours:$minutes:$seconds';
    } else {
      return '$minutes:$seconds';
    }
  }
  
  /// Get Project Color from Hex
  static Color getProjectColor(String? colorHex) {
    if (colorHex == null) return warning;
    try {
      return Color(int.parse(colorHex.replaceAll('#', '0xFF')));
    } catch (e) {
      return warning;
    }
  }
} 