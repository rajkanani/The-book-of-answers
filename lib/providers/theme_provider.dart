import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for managing app theme (light/dark mode)
class ThemeProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  ThemeMode _themeMode = ThemeMode.system;

  ThemeProvider(this._prefs) {
    _loadSavedTheme();
  }

  /// Initialize theme (call this after construction if needed)
  Future<void> initialize() async {
    await _loadSavedTheme();
  }

  // Getters
  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      // This would need to be determined from the system
      return false; // Default to light
    }
    return _themeMode == ThemeMode.dark;
  }

  /// Load saved theme preference
  Future<void> _loadSavedTheme() async {
    final savedTheme = _prefs.getString('theme_mode') ?? 'system';
    _themeMode = ThemeMode.values.firstWhere(
      (mode) => mode.toString() == 'ThemeMode.$savedTheme',
      orElse: () => ThemeMode.system,
    );
    notifyListeners();
  }

  /// Change theme mode
  Future<void> changeTheme(ThemeMode mode) async {
    if (_themeMode == mode) return;

    _themeMode = mode;
    await _prefs.setString('theme_mode', mode.toString().split('.').last);
    notifyListeners();
  }

  /// Toggle between light and dark mode
  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.light) {
      await changeTheme(ThemeMode.dark);
    } else if (_themeMode == ThemeMode.dark) {
      await changeTheme(ThemeMode.light);
    } else {
      // If system, switch to dark
      await changeTheme(ThemeMode.dark);
    }
  }
}

