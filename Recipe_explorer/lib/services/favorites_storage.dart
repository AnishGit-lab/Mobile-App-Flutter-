
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _favoritesKey = 'saved_favorites';

  // Load saved favorites
  static Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final String? savedData =
        prefs.getString(_favoritesKey);

    if (savedData == null || savedData.isEmpty) {
      return [];
    }

    try {
      final List<dynamic> decoded =
          jsonDecode(savedData);

      return decoded
          .map(
            (item) => Meal.fromJson(
              Map<String, dynamic>.from(item),
            ),
          )
          .toList();
    } catch (error) {
      return [];
    }
  }

  // Save favorites
  static Future<void> saveFavorites(
    List<Meal> favorites,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final String encodedData = jsonEncode(
      favorites.map((meal) => meal.toJson()).toList(),
    );

    await prefs.setString(
      _favoritesKey,
      encodedData,
    );
  }
}
