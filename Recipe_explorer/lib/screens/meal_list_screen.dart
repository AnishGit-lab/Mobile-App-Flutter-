
import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  final Category category;
  final bool Function(Meal) isFavorite;
  final ValueChanged<Meal> onFavoriteTap;

  const CategoryMealsScreen({
    super.key,
    required this.category,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<CategoryMealsScreen> createState() =>
      _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final MealApi _api = MealApi();

  late Future<List<Meal>> _meals;

  @override
  void initState() {
    super.initState();
    _meals = _api.fetchMealsByCategory(widget.category.name);
  }

  Future<void> _refresh() async {
    setState(() {
      _meals = _api.fetchMealsByCategory(widget.category.name);
    });

    await _meals;
  }

  Future<void> _openMeal(Meal meal) async {
    try {
      final details = await _api.fetchMealDetails(meal.id);

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MealDetailScreen(
            meal: details,
            isFavorite: widget.isFavorite(details),
            onFavoriteTap: () {
              widget.onFavoriteTap(details);
            },
            isFavoriteNow: () {
              return widget.isFavorite(details);
            },
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not load recipe: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.name),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Meal>>(
          future: _meals,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return ListView(
                children: [
                  const SizedBox(height: 150),
                  const Center(
                    child: Text('Could not load meals.'),
                  ),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _meals = _api.fetchMealsByCategory(
                            widget.category.name,
                          );
                        });
                      },
                      child: const Text('Retry'),
                    ),
                  ),
                ],
              );
            }

            final meals = snapshot.data ?? [];

            if (meals.isEmpty) {
              return const Center(
                child: Text('No meals found.'),
              );
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        meal.image,
                        width: 76,
                        height: 76,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) {
                          return const Icon(Icons.restaurant);
                        },
                      ),
                    ),
                    title: Text(
                      meal.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => _openMeal(meal),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
