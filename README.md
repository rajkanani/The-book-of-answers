# Book of All Answers

A beautiful Flutter application that provides randomized wisdom and guidance, similar to opening a random page of a book. The app works fully offline and supports multiple languages.

## Features

- 📖 **Random Answers**: Tap the book icon to open a random page with wisdom and guidance
- 🌍 **Multilingual Support**: Currently supports English and Gujarati (easily extensible for more languages)
- 🌓 **Dark/Light Mode**: Full theme support with system preference detection
- ⭐ **Favorites**: Save your favorite answers for quick access
- 📜 **History**: View previously generated answers
- 📤 **Share**: Share answers with others via text
- 🎨 **Beautiful UI**: Minimal, calm, and book-themed design with smooth animations
- 📱 **Offline First**: All data stored locally, works without internet connection

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   └── answer.dart          # Answer model
├── providers/                # State management (Provider pattern)
│   ├── answer_provider.dart
│   ├── language_provider.dart
│   ├── theme_provider.dart
│   ├── favorites_provider.dart
│   └── history_provider.dart
├── services/                 # Business logic
│   └── answer_service.dart  # Answer loading service
├── screens/                  # UI screens
│   ├── home_screen.dart
│   ├── settings_screen.dart
│   ├── favorites_screen.dart
│   └── history_screen.dart
├── widgets/                  # Reusable widgets
│   ├── book_widget.dart
│   ├── answer_page_widget.dart
│   └── answer_card_widget.dart
└── utils/                    # Utilities
    └── app_localizations.dart
```

## Architecture

The app follows **Clean Architecture** principles with clear separation of concerns:

- **Models**: Data structures
- **Services**: Business logic and data access
- **Providers**: State management using Provider pattern
- **Screens**: UI screens
- **Widgets**: Reusable UI components
- **Utils**: Helper functions and localization

## Setup Instructions

### Prerequisites

- Flutter SDK (latest stable version)
- Android Studio / VS Code with Flutter extensions
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

### Installation Steps

1. **Clone or navigate to the project directory**
   ```bash
   cd "The book of all answers"
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For Android
   flutter run

   # For iOS (macOS only)
   flutter run
   ```

### Running on Specific Devices

**Android:**
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

**iOS (macOS only):**
```bash
# Open iOS Simulator
open -a Simulator

# Run on iOS
flutter run
```

## Adding More Languages

To add a new language:

1. **Create a JSON file** in `assets/data/` with the format: `{language_code}_answers.json`
   ```json
   {
     "answers": [
       {
         "id": "lang_001",
         "text": "Your answer text here",
         "category": "Category Name"
       }
     ]
   }
   ```

2. **Update `lib/providers/language_provider.dart`**:
   Add the language to the `getAvailableLanguages()` method:
   ```dart
   {'code': 'xx', 'name': 'Language Name'},
   ```

3. **Update `lib/utils/app_localizations.dart`**:
   - Add the language code to `supportedLocales` in `main.dart`
   - Add translations to `_localizedValues` map

4. **Update `pubspec.yaml`**:
   Ensure the language code is in `supportedLocales` in `main.dart`

## Data Format

Answers are stored in JSON files with the following structure:

```json
{
  "answers": [
    {
      "id": "unique_id",
      "text": "The answer text",
      "category": "Optional category name"
    }
  ]
}
```

## State Management

The app uses **Provider** for state management. Each provider handles a specific aspect:

- `AnswerProvider`: Manages answer loading and random selection
- `LanguageProvider`: Handles language switching
- `ThemeProvider`: Manages theme (light/dark mode)
- `FavoritesProvider`: Manages favorite answers
- `HistoryProvider`: Manages answer history

## Customization

### Adding More Answers

Simply edit the JSON files in `assets/data/`:
- `en_answers.json` for English answers
- `gu_answers.json` for Gujarati answers

You can add thousands of answers - the app is optimized to handle large datasets efficiently.

### Changing Colors

Edit the theme in `lib/main.dart`:
```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF8B4513), // Change this color
  brightness: Brightness.light,
),
```

### Modifying Animations

Animation durations and curves can be adjusted in:
- `lib/widgets/book_widget.dart` - Book opening animation
- `lib/widgets/answer_page_widget.dart` - Page opening animation

## Building for Release

### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS (macOS only)

```bash
# Build for iOS
flutter build ios --release
```

## Future Enhancements

Potential features for future updates:

- 🔔 Daily random answer notifications
- 🎵 Sound effects when opening pages
- 📸 Share answers as images
- 🏷️ Filter answers by category
- 🔍 Search functionality
- 📊 Statistics and insights
- 🌐 More languages

## Troubleshooting

### Common Issues

1. **"No answers available" error**
   - Ensure JSON files are in `assets/data/` directory
   - Check that `pubspec.yaml` includes the assets path
   - Run `flutter pub get` again

2. **Build errors**
   - Clean the build: `flutter clean`
   - Get dependencies: `flutter pub get`
   - Rebuild: `flutter run`

3. **Language not switching**
   - Restart the app after changing language
   - Check that the language code matches the JSON file name

## Contributing

This is a personal project, but suggestions and improvements are welcome!

## License

This project is open source and available for personal use.

## Version

Current version: **1.0.0**

---

**Enjoy discovering random wisdom from the Book of All Answers! 📖✨**

"# The-book-of-answers" 
