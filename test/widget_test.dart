// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:book_of_all_answers/main.dart';
import 'package:book_of_all_answers/providers/answer_provider.dart';
import 'package:book_of_all_answers/providers/theme_provider.dart';
import 'package:book_of_all_answers/providers/language_provider.dart';
import 'package:book_of_all_answers/providers/favorites_provider.dart';
import 'package:book_of_all_answers/providers/history_provider.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Initialize SharedPreferences for testing
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    // Build our app with all required providers
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LanguageProvider(prefs)),
          ChangeNotifierProvider(create: (_) => ThemeProvider(prefs)),
          ChangeNotifierProvider(create: (_) => FavoritesProvider(prefs)),
          ChangeNotifierProvider(create: (_) => HistoryProvider(prefs)),
          ChangeNotifierProvider(create: (_) => AnswerProvider()),
        ],
        child: const BookOfAllAnswersApp(),
      ),
    );

    // Wait for the app to finish building
    await tester.pumpAndSettle();

    // Verify that the app title is displayed
    expect(find.text('Book of All Answers'), findsOneWidget);
  });
}
