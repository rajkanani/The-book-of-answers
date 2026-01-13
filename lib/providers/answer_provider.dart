import 'package:flutter/material.dart';
import '../models/answer.dart';
import '../services/answer_service.dart';

/// Provider for managing answer state and operations
class AnswerProvider with ChangeNotifier {
  final AnswerService _answerService = AnswerService();
  
  List<Answer> _currentAnswers = [];
  Answer? _currentAnswer;
  bool _isLoading = false;
  String? _error;

  // Getters
  List<Answer> get currentAnswers => _currentAnswers;
  Answer? get currentAnswer => _currentAnswer;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasAnswer => _currentAnswer != null;

  /// Load answers for a specific language
  Future<void> loadAnswers(String languageCode) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _currentAnswers = await _answerService.loadAnswers(languageCode);
      if (_currentAnswers.isEmpty) {
        _error = 'No answers found for this language';
      }
    } catch (e) {
      _error = 'Failed to load answers: $e';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Get a random answer from the current answers
  void getRandomAnswer() {
    if (_currentAnswers.isEmpty) {
      _error = 'No answers available. Please load answers first.';
      notifyListeners();
      return;
    }

    _currentAnswer = _answerService.getRandomAnswer(_currentAnswers);
    _error = null;
    notifyListeners();
  }

  /// Clear current answer
  void clearAnswer() {
    _currentAnswer = null;
    notifyListeners();
  }

  /// Reset provider state
  void reset() {
    _currentAnswers = [];
    _currentAnswer = null;
    _isLoading = false;
    _error = null;
    notifyListeners();
  }
}

