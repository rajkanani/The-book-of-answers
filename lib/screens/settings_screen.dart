import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';
import '../utils/app_localizations.dart';

/// Settings screen for language and theme configuration
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final languageProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.settings),
      ),
      body: ListView(
        children: [
          // Language Section
          _buildSectionHeader(context, localizations.language),
          ...languageProvider.getAvailableLanguages().map((lang) {
            final isSelected = languageProvider.currentLanguageCode == lang['code'];
            return RadioListTile<String>(
              title: Text(lang['name']!),
              value: lang['code']!,
              groupValue: languageProvider.currentLanguageCode,
              onChanged: (value) {
                if (value != null) {
                  languageProvider.changeLanguage(value);
                }
              },
              secondary: isSelected
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : null,
            );
          }),

          const Divider(),

          // Theme Section
          _buildSectionHeader(context, localizations.theme),
          RadioListTile<ThemeMode>(
            title: Text(localizations.lightMode),
            value: ThemeMode.light,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              if (value != null) {
                themeProvider.changeTheme(value);
              }
            },
            secondary: themeProvider.themeMode == ThemeMode.light
                ? const Icon(Icons.check_circle, color: Colors.green)
                : null,
          ),
          RadioListTile<ThemeMode>(
            title: Text(localizations.darkMode),
            value: ThemeMode.dark,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              if (value != null) {
                themeProvider.changeTheme(value);
              }
            },
            secondary: themeProvider.themeMode == ThemeMode.dark
                ? const Icon(Icons.check_circle, color: Colors.green)
                : null,
          ),
          RadioListTile<ThemeMode>(
            title: Text(localizations.systemMode),
            value: ThemeMode.system,
            groupValue: themeProvider.themeMode,
            onChanged: (value) {
              if (value != null) {
                themeProvider.changeTheme(value);
              }
            },
            secondary: themeProvider.themeMode == ThemeMode.system
                ? const Icon(Icons.check_circle, color: Colors.green)
                : null,
          ),

          const Divider(),

          // About Section
          _buildSectionHeader(context, localizations.about),
          
          // App Logo
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Center(
              child: Image.asset(
                'assets/images/app_logo_tiny.png',
                height: 120,
                width: 120,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // If logo doesn't exist, show icon instead
                  return const Icon(
                    Icons.menu_book,
                    size: 80,
                    color: Color(0xFFD4AF37),
                  );
                },
              ),
            ),
          ),
          
          ListTile(
            title: Text(localizations.aboutText),
            subtitle: const Text('Version 1.0.0'),
            leading: const Icon(Icons.info_outline),
          ),
          
          // Trust Yourself Message
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceVariant.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    color: Theme.of(context).colorScheme.primary,
                    size: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      localizations.trustYourselfMessage,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontStyle: FontStyle.italic,
                            height: 1.5,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Theme.of(context).colorScheme.primary,
            ),
      ),
    );
  }
}

