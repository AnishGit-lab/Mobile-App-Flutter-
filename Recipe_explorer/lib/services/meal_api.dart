import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String _baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<dynamic> _get(String endpoint) async {
    final uri = Uri.parse('$_baseUrl/$endpoint');

    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    return jsonDecode(response.body);
  }

  Future<List<Category>> getCategories() async {
    final data = await _get('categories.php');
    final List<dynamic> items = data['categories'] ?? [];

    return items
        .map((item) => Category.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<List<Meal>> getMealsByCategory(String category) async {
    final endpoint =
        'filter.php?c=${Uri.encodeQueryComponent(category)}';

    final data = await _get(endpoint);
    final List<dynamic> items = data['meals'] ?? [];

    return items
        .map((item) => Meal.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Meal> getMealDetails(String id) async {
    final data = await _get(
      'lookup.php?i=${Uri.encodeQueryComponent(id)}',
    );

    final List<dynamic> items = data['meals'] ?? [];

    if (items.isEmpty) {
      throw Exception('Recipe details not found.');
    }

    return Meal.fromJson(
      Map<String, dynamic>.from(items.first),
    );
  }

  Future<List<Meal>> searchMeals(String query) async {
    final data = await _get(
      'search.php?s=${Uri.encodeQueryComponent(query)}',
    );

    final List<dynamic> items = data['meals'] ?? [];

    return items
        .map((item) => Meal.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Meal> getRandomMeal() async {
    final data = await _get('random.php');
    final List<dynamic> items = data['meals'] ?? [];

    if (items.isEmpty) {
      throw Exception('Could not find a random recipe.');
    }

    return Meal.fromJson(
      Map<String, dynamic>.from(items.first),
    );
  }
}