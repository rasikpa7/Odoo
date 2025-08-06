import 'package:flutter/material.dart';

enum AppTheme { light, dark }

class ThemeProvider extends ChangeNotifier {
  AppTheme _currentTheme = AppTheme.dark; // Default to dark theme

  AppTheme get currentTheme => _currentTheme;
  bool get isDarkTheme => _currentTheme == AppTheme.dark;
  bool get isLightTheme => _currentTheme == AppTheme.light;

  void setDarkTheme() {
    _currentTheme = AppTheme.dark;
    notifyListeners();
  }

  void setLightTheme() {
    _currentTheme = AppTheme.light;
    notifyListeners();
  }

  void toggleTheme() {
    _currentTheme = _currentTheme == AppTheme.dark ? AppTheme.light : AppTheme.dark;
    notifyListeners();
  }
} 