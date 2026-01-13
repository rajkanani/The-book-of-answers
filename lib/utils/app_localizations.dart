import 'package:flutter/material.dart';

/// Simple localization class for app strings
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'The book of answers',
      'tap_book': 'Tap the book to open a random page',
      'loading': 'Loading...',
      'error': 'Error',
      'no_answers': 'No answers available',
      'settings': 'Settings',
      'language': 'Language',
      'theme': 'Theme',
      'light_mode': 'Light Mode',
      'dark_mode': 'Dark Mode',
      'system_mode': 'System Default',
      'favorites': 'Favorites',
      'history': 'History',
      'share': 'Share',
      'favorite': 'Favorite',
      'unfavorite': 'Remove from Favorites',
      'close': 'Close',
      'clear_history': 'Clear History',
      'clear_favorites': 'Clear Favorites',
      'no_favorites': 'No favorites yet',
      'no_history': 'No history yet',
      'about': 'About',
      'about_text': 'The Book of All Answers provides random wisdom and guidance. Tap the book to discover a new answer.',
      'book_cover_message': 'Close your eyes\nand ask the Cosmos\nor Divine Entity\nto answer\nyour question\nthrough this app.',
      'trust_yourself_message': 'Answers may come in any form—always trust yourself.',
    },
    'gu': {
      'app_title': 'જવાબોની પુસ્તક',
      'tap_book': 'રેન્ડમ પાનું ખોલવા માટે પુસ્તક પર ટેપ કરો',
      'loading': 'લોડ થઈ રહ્યું છે...',
      'error': 'ભૂલ',
      'no_answers': 'કોઈ જવાબ ઉપલબ્ધ નથી',
      'settings': 'સેટિંગ્સ',
      'language': 'ભાષા',
      'theme': 'થીમ',
      'light_mode': 'લાઇટ મોડ',
      'dark_mode': 'ડાર્ક મોડ',
      'system_mode': 'સિસ્ટમ ડિફોલ્ટ',
      'favorites': 'મનપસંદ',
      'history': 'ઇતિહાસ',
      'share': 'શેર કરો',
      'favorite': 'મનપસંદ',
      'unfavorite': 'મનપસંદમાંથી દૂર કરો',
      'close': 'બંધ કરો',
      'clear_history': 'ઇતિહાસ સાફ કરો',
      'clear_favorites': 'મનપસંદ સાફ કરો',
      'no_favorites': 'હજુ કોઈ મનપસંદ નથી',
      'no_history': 'હજુ કોઈ ઇતિહાસ નથી',
      'about': 'વિશે',
      'about_text': 'બધા જવાબોની પુસ્તક રેન્ડમ જ્ઞાન અને માર્ગદર્શન પ્રદાન કરે છે. નવો જવાબ શોધવા માટે પુસ્તક પર ટેપ કરો.',
      'book_cover_message': 'તમારી આંખો બંધ કરો\nઅને કોસ્મોસ અથવા\nદિવ્ય સત્તાને પૂછો\nતમારા પ્રશ્નનો જવાબ આપવા માટે\nઆ એપ્લિકેશન દ્વારા.',
      'trust_yourself_message': 'જવાબ કોઈ પણ સ્વરૂપમાં આવી શકે છે—હંમેશા તમારી જાત પર વિશ્વાસ રાખો.',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  // Convenience getters
  String get appTitle => translate('app_title');
  String get tapBook => translate('tap_book');
  String get loading => translate('loading');
  String get error => translate('error');
  String get noAnswers => translate('no_answers');
  String get settings => translate('settings');
  String get language => translate('language');
  String get theme => translate('theme');
  String get lightMode => translate('light_mode');
  String get darkMode => translate('dark_mode');
  String get systemMode => translate('system_mode');
  String get favorites => translate('favorites');
  String get history => translate('history');
  String get share => translate('share');
  String get favorite => translate('favorite');
  String get unfavorite => translate('unfavorite');
  String get close => translate('close');
  String get clearHistory => translate('clear_history');
  String get clearFavorites => translate('clear_favorites');
  String get noFavorites => translate('no_favorites');
  String get noHistory => translate('no_history');
  String get about => translate('about');
  String get aboutText => translate('about_text');
  String get bookCoverMessage => translate('book_cover_message');
  String get trustYourselfMessage => translate('trust_yourself_message');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'gu'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

