import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/answer.dart';

/// Provider for managing favorite answers
class FavoritesProvider with ChangeNotifier {
  final SharedPreferences _prefs;
  final List<Answer> _favorites = [];
  static const String _favoritesKey = 'favorites';

  FavoritesProvider(this._prefs) {
    _loadFavorites();
  }

  // Getters
  List<Answer> get favorites => List.unmodifiable(_favorites);
  int get favoritesCount => _favorites.length;
  bool get hasFavorites => _favorites.isNotEmpty;

  /// Load favorites from SharedPreferences
  Future<void> _loadFavorites() async {
    final favoritesJson = _prefs.getString(_favoritesKey);
    if (favoritesJson != null) {
      try {
        final List<dynamic> decoded = json.decode(favoritesJson);
        _favorites.clear();
        _favorites.addAll(
          decoded.map((item) => Answer.fromJson(item as Map<String, dynamic>)),
        );
        notifyListeners();
      } catch (e) {
      }
    }
  }

  /// Save favorites to SharedPreferences
  Future<void> _saveFavorites() async {
    final favoritesJson = json.encode(
      _favorites.map((answer) => answer.toJson()).toList(),
    );
    await _prefs.setString(_favoritesKey, favoritesJson);
  }

  /// Add answer to favorites
  Future<void> addFavorite(Answer answer) async {
    if (!_favorites.any((fav) => fav.id == answer.id)) {
      _favorites.add(answer.copyWith(timestamp: DateTime.now()));
      await _saveFavorites();
      notifyListeners();
    }
  }

  /// Remove answer from favorites
  Future<void> removeFavorite(String answerId) async {
    _favorites.removeWhere((fav) => fav.id == answerId);
    await _saveFavorites();
    notifyListeners();
  }

  /// Check if answer is in favorites
  bool isFavorite(String answerId) {
    return _favorites.any((fav) => fav.id == answerId);
  }

  /// Toggle favorite status
  Future<void> toggleFavorite(Answer answer) async {
    if (isFavorite(answer.id)) {
      await removeFavorite(answer.id);
    } else {
      await addFavorite(answer);
    }
  }

  /// Clear all favorites
  Future<void> clearFavorites() async {
    _favorites.clear();
    await _saveFavorites();
    notifyListeners();
  }
}

