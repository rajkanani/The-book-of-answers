import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provider for managing app language/locale
class LanguageProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  Locale _currentLocale = const Locale('en');

  LanguageProvider(this._prefs) {
    _loadSavedLanguage();
  }

  // Getters
  Locale get currentLocale => _currentLocale;
  String get currentLanguageCode => _currentLocale.languageCode;

  /// Load saved language preference
  Future<void> _loadSavedLanguage() async {
    final savedLanguageCode = _prefs.getString('language_code') ?? 'en';
    _currentLocale = Locale(savedLanguageCode);
    notifyListeners();
  }

  /// Change app language
  Future<void> changeLanguage(String languageCode) async {
    if (_currentLocale.languageCode == languageCode) return;

    _currentLocale = Locale(languageCode);
    await _prefs.setString('language_code', languageCode);
    notifyListeners();
  }

  /// Get available languages
  List<Map<String, String>> getAvailableLanguages() {
    return [
      {'code': 'en', 'name': 'English'},
      {'code': 'gu', 'name': 'ગુજરાતી'},
    ];
  }
}

