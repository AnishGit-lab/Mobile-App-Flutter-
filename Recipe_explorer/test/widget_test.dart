
import 'package:flutter_test/flutter_test.dart';
import 'package:recipe_explorer/models/meal.dart';

void main() {
  test('Meal.fromJson uses safe defaults', () {
    final meal = Meal.fromJson({});

    expect(meal.name, 'Unknown meal');
    expect(meal.ingredients, isEmpty);
  });
}
