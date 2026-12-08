import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _key = 'mom_recipe_favorites';

  static Future<List<Meal>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_key) ?? [];

    return saved.map((item) {
      final decoded = jsonDecode(item);
      return Meal.fromJson(
        Map<String, dynamic>.from(decoded),
      );
    }).toList();
  }

  static Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final saved = meals
        .map((meal) => jsonEncode(meal.toJson()))
        .toList();

    await prefs.setStringList(_key, saved);
  }
}