
import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import 'meal_detail_screen.dart';
import 'meal_list_screen.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<Meal> onMealTap;
  final bool Function(Meal) isFavorite;
  final ValueChanged<Meal> onFavoriteTap;

  const HomeScreen({
    super.key,
    required this.onMealTap,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealApi _api = MealApi();

  late Future<List<Category>> _categories;
  bool _isLoadingRandomMeal = false;

  @override
  void initState() {
    super.initState();
    _categories = _api.fetchCategories();
  }

  Future<void> _refresh() async {
    setState(() {
      _categories = _api.fetchCategories();
    });
    await _categories;
  }

  Future<void> _randomMeal() async {
    if (_isLoadingRandomMeal) return;

    setState(() {
      _isLoadingRandomMeal = true;
    });

    try {
      final randomMeal = await _api.fetchRandomMeal();

      if (!mounted) return;

      final details = await _api.fetchMealDetails(randomMeal.id);

      if (!mounted) return;

      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MealDetailScreen(
            meal: details,
            isFavorite: widget.isFavorite(details),
            onFavoriteTap: () => widget.onFavoriteTap(details),
            isFavoriteNow: () => widget.isFavorite(details),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not load random meal: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingRandomMeal = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MoM Recipe'),
        actions: [
          IconButton(
            tooltip: 'Random recipe',
            onPressed: _isLoadingRandomMeal ? null : _randomMeal,
            icon: _isLoadingRandomMeal
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.casino_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Category>>(
          future: _categories,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return ListView(
                children: [
                  const SizedBox(height: 150),
                  const Icon(Icons.wifi_off, size: 48),
                  const Center(child: Text('Could not load categories.')),
                  Center(
                    child: TextButton(
                      onPressed: () {
                        setState(() {
                          _categories = _api.fetchCategories();
                        });
                      },
                      child: const Text('Retry'),
                    ),
                  ),
                ],
              );
            }

            final categories = snapshot.data ?? [];

            if (categories.isEmpty) {
              return const Center(child: Text('No categories found.'));
            }

            return GridView.builder(
              padding: const EdgeInsets.all(12),
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: categories.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.95,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                final category = categories[index];

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => CategoryMealsScreen(
                            category: category,
                            isFavorite: widget.isFavorite,
                            onFavoriteTap: widget.onFavoriteTap,
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.network(
                            category.image,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return const Center(
                                child: Icon(Icons.restaurant, size: 48),
                              );
                            },
                            loadingBuilder:
                                (context, child, loadingProgress) {
                              if (loadingProgress == null) {
                                return child;
                              }
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Text(
                            category.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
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
