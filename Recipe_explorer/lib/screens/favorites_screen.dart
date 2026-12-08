import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../widgets/meal_card.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Meal> favorites;
  final bool isLoaded;
  final ValueChanged<Meal> onOpenMeal;
  final ValueChanged<Meal> onFavoriteTap;

  const FavoritesScreen({
    super.key,
    required this.favorites,
    required this.isLoaded,
    required this.onOpenMeal,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Favorites')),
      body: !isLoaded
          ? const Center(child: CircularProgressIndicator())
          : favorites.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.favorite_border,
                        size: 65,
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12),
                      Text(
                        'No favorite recipes yet.',
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 5),
                      Text('Save recipes to find them here.'),
                    ],
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: favorites.length,
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.82,
                  ),
                  itemBuilder: (context, index) {
                    final meal = favorites[index];

                    return MealCard(
                      meal: meal,
                      onTap: () => onOpenMeal(meal),
                      isFavorite: true,
                      onFavoriteTap: () => onFavoriteTap(meal),
                    );
                  },
                ),
    );
  }
}