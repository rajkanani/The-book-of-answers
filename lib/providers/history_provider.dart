import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/answer.dart';

/// Provider for managing answer history
class HistoryProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  final List<Answer> _history = [];
  static const String _historyKey = 'history';
  static const int _maxHistorySize = 100; // Limit history size

  HistoryProvider(this._prefs) {
    _loadHistory();
  }

  // Getters
  List<Answer> get history => List.unmodifiable(_history);
  int get historyCount => _history.length;
  bool get hasHistory => _history.isNotEmpty;

  /// Load history from SharedPreferences
  Future<void> _loadHistory() async {
    final historyJson = _prefs.getString(_historyKey);
    if (historyJson != null) {
      try {
        final List<dynamic> decoded = json.decode(historyJson);
        _history.clear();
        _history.addAll(
          decoded.map((item) => Answer.fromJson(item as Map<String, dynamic>)),
        );
        notifyListeners();
      } catch (e) {
      }
    }
  }

  /// Save history to SharedPreferences
  Future<void> _saveHistory() async {
    final historyJson = json.encode(
      _history.map((answer) => answer.toJson()).toList(),
    );
    await _prefs.setString(_historyKey, historyJson);
  }

  /// Add answer to history
  Future<void> addToHistory(Answer answer) async {
    // Remove if already exists (to move to top)
    _history.removeWhere((item) => item.id == answer.id);
    
    // Add to beginning
    _history.insert(0, answer.copyWith(timestamp: DateTime.now()));
    
    // Limit history size
    if (_history.length > _maxHistorySize) {
      _history.removeRange(_maxHistorySize, _history.length);
    }
    
    await _saveHistory();
    notifyListeners();
  }

  /// Clear all history
  Future<void> clearHistory() async {
    _history.clear();
    await _saveHistory();
    notifyListeners();
  }

  /// Remove specific item from history
  Future<void> removeFromHistory(String answerId) async {
    _history.removeWhere((item) => item.id == answerId);
    await _saveHistory();
    notifyListeners();
  }
}

