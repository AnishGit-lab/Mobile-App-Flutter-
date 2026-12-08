
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  static Future<dynamic> _get(String endpoint) async {
    final response = await http
        .get(Uri.parse('$baseUrl/$endpoint'))
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception(
        'Server error. Please try again later.',
      );
    }

    return jsonDecode(response.body);
  }

  // 1. Fetch all categories
  static Future<List<Category>> fetchCategories() async {
    final data = await _get('categories.php');

    final List<dynamic> categoriesJson =
        data['categories'] ?? [];

    return categoriesJson
        .map((item) => Category.fromJson(item))
        .toList();
  }

  // 2. Fetch meals from a category
  static Future<List<Meal>> fetchMealsByCategory(
    String categoryName,
  ) async {
    final category = Uri.encodeQueryComponent(categoryName);

    final data = await _get('filter.php?c=$category');

    final List<dynamic>? mealsJson = data['meals'];

    if (mealsJson == null) {
      return [];
    }

    return mealsJson
        .map((item) => Meal.fromJson(item))
        .toList();
  }

  // 3. Fetch complete meal details
  static Future<Meal?> fetchMealDetails(
    String mealId,
  ) async {
    final data = await _get('lookup.php?i=$mealId');

    final List<dynamic>? mealsJson = data['meals'];

    if (mealsJson == null || mealsJson.isEmpty) {
      return null;
    }

    return Meal.fromJson(mealsJson.first);
  }

  // 4. Search meals by name
  static Future<List<Meal>> searchMeals(
    String mealName,
  ) async {
    final query = Uri.encodeQueryComponent(mealName);

    final data = await _get('search.php?s=$query');

    final List<dynamic>? mealsJson = data['meals'];

    if (mealsJson == null) {
      return [];
    }

    return mealsJson
        .map((item) => Meal.fromJson(item))
        .toList();
  }
}
