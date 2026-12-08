
import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> meals;
  final ValueChanged<Meal> onMealTap;
  final ValueChanged<Meal> onRemove;

  const FavoritesScreen({
    super.key,
    required this.meals,
    required this.onMealTap,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: meals.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64),
                  SizedBox(height: 12),
                  Text('You have not saved any recipes yet.'),
                  Text('Tap the heart on a recipe to save it.'),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: meals.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.82,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final meal = meals[index];

                return MealCard(
                  meal: meal,
                  isFavorite: true,
                  onTap: () => onMealTap(meal),
                  onFavoriteTap: () => onRemove(meal),
                );
              },
            ),
    );
  }
}
