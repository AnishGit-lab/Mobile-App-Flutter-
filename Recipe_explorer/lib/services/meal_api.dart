
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<dynamic> _get(String endpoint) async {
    final uri = Uri.parse('$baseUrl/$endpoint');
    final response = await http
        .get(uri)
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Server error: ${response.statusCode}');
    }

    return jsonDecode(response.body);
  }

  Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');
    final List list = data['categories'] ?? [];

    return list
        .map((item) => Category.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(
      String category) async {
    final encoded = Uri.encodeQueryComponent(category);
    final data = await _get('filter.php?c=$encoded');
    final List list = data['meals'] ?? [];

    return list
        .map((item) => Meal.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Meal> fetchMealDetails(String id) async {
    final encoded = Uri.encodeQueryComponent(id);
    final data = await _get('lookup.php?i=$encoded');
    final List list = data['meals'] ?? [];

    if (list.isEmpty) {
      throw Exception('Recipe details not found.');
    }

    return Meal.fromJson(
        Map<String, dynamic>.from(list.first));
  }

  Future<List<Meal>> searchMeals(String query) async {
    final encoded = Uri.encodeQueryComponent(query);
    final data = await _get('search.php?s=$encoded');
    final List list = data['meals'] ?? [];

    return list
        .map((item) => Meal.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }

  Future<Meal> fetchRandomMeal() async {
    final data = await _get('random.php');
    final List list = data['meals'] ?? [];

    if (list.isEmpty) {
      throw Exception('Could not load a random recipe.');
    }

    return Meal.fromJson(
        Map<String, dynamic>.from(list.first));
  }

  Future<List<Meal>> fetchMealsByArea(String area) async {
    final encoded = Uri.encodeQueryComponent(area);
    final data = await _get('filter.php?a=$encoded');
    final List list = data['meals'] ?? [];

    return list
        .map((item) => Meal.fromJson(
            Map<String, dynamic>.from(item)))
        .toList();
  }
}
