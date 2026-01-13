import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../models/answer.dart';

/// Service class for loading and managing answers from JSON files
class AnswerService {
  static const String _dataPath = 'assets/data/';
  
  /// Cache for loaded answers by language
  final Map<String, List<Answer>> _answersCache = {};

  /// Load answers for a specific language
  /// Returns a list of Answer objects
  Future<List<Answer>> loadAnswers(String languageCode) async {
    // Return cached answers if available
    if (_answersCache.containsKey(languageCode)) {
      return _answersCache[languageCode]!;
    }

    try {
      // Load JSON file based on language code
      final String jsonString = await rootBundle.loadString(
        '$_dataPath${languageCode}_answers.json',
      );
      
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      final List<dynamic> answersList = jsonData['answers'] as List<dynamic>;
      
      // Parse answers from JSON
      final List<Answer> answers = answersList.map((item) {
        return Answer(
          id: item['id'] as String? ?? DateTime.now().millisecondsSinceEpoch.toString(),
          text: item['text'] as String,
          category: item['category'] as String?,
        );
      }).toList();
      
      // Cache the answers
      _answersCache[languageCode] = answers;
      
      return answers;
    } catch (e) {
      // If file doesn't exist or error occurs, return empty list
      return [];
    }
  }

  /// Get a random answer from the loaded answers
  Answer? getRandomAnswer(List<Answer> answers) {
    if (answers.isEmpty) return null;
    
    // Use Random for better randomization
    final random = Random();
    final index = random.nextInt(answers.length);
    return answers[index];
  }

  /// Clear cache (useful for testing or reloading data)
  void clearCache() {
    _answersCache.clear();
  }
}

