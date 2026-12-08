
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  static Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final List<dynamic> categoriesJson =
          data['categories'] ?? [];

      return categoriesJson
          .map((item) => Category.fromJson(item))
          .toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

static Future<List<Meal>> fetchMealsByCategory(
    String categoryName) async {
  final url = Uri.parse(
    '$baseUrl/filter.php?c=$categoryName',
  );

  final response = await http.get(url);

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);

    final List<dynamic> mealsJson = data['meals'] ?? [];

    return mealsJson
        .map((item) => Meal.fromJson(item))
        .toList();
  } else {
    throw Exception('Failed to load meals');
  }
}
static Future<Meal?> fetchMealDetails(String mealId) async {
  final url = Uri.parse(
    '$baseUrl/lookup.php?i=$mealId',
  );
  final response = await http.get(url);

  if (response.statusCode == 200){
    final data = jsonDecode(response.body);

    final List<dynamic> mealsJson = data['meals'] ?? [];

    if (mealsJson.isNotEmpty){
      return Meal.fromJson(mealsJson[0]);

    }
    return null;
    } else {
      throw Exception('Failed to load meal details');
    }

} 

}


