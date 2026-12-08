
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;
  final List<Meal> favorites;
  final Future<void> Function(Meal) onToggleFavorite;

  const MealDetailScreen({
    super.key,
    required this.mealId,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  State<MealDetailScreen> createState() =>
      _MealDetailScreenState();
}

class _MealDetailScreenState
    extends State<MealDetailScreen> {
  Meal? meal;

  bool isLoading = true;
  bool isFavorite = false;

  String errorMessage = '';

  @override
  void initState() {
    super.initState();

    isFavorite = widget.favorites.any(
      (item) => item.id == widget.mealId,
    );

    loadMealDetails();
  }

  Future<void> loadMealDetails() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await MealApi.fetchMealDetails(
        widget.mealId,
      );

      if (!mounted) return;

      if (result == null) {
        setState(() {
          errorMessage = 'Recipe details not found.';
          isLoading = false;
        });
        return;
      }

      setState(() {
        meal = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage =
            'Unable to load recipe details. Check your internet connection.';
        isLoading = false;
      });
    }
  }

  Future<void> toggleFavorite() async {
    if (meal == null) return;

    setState(() {
      isFavorite = !isFavorite;
    });

    try {
      await widget.onToggleFavorite(meal!);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isFavorite = !isFavorite;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to update favorites.'),
        ),
      );
    }
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 22,
        bottom: 12,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 21,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        actions: [
          if (meal != null)
            IconButton(
              onPressed: toggleFavorite,
              icon: Icon(
                isFavorite
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: isFavorite
                    ? Colors.red
                    : Colors.white,
              ),
              tooltip: isFavorite
                  ? 'Remove from favorites'
                  : 'Add to favorites',
            ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : errorMessage.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          errorMessage,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton.icon(
                          onPressed: loadMealDetails,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : meal == null
                  ? const Center(
                      child: Text('Recipe not available.'),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            meal!.image,
                            width: double.infinity,
                            height: 250,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) {
                              return const SizedBox(
                                height: 250,
                                child: Center(
                                  child: Icon(
                                    Icons.restaurant,
                                    size: 70,
                                  ),
                                ),
                              );
                            },
                          ),

                          Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  meal!.name,
                                  style: const TextStyle(
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.category,
                                      color: Colors.deepOrange,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Category: ${meal!.category.isEmpty ? "Unknown" : meal!.category}',
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.public,
                                      color: Colors.deepOrange,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Area: ${meal!.area.isEmpty ? "Unknown" : meal!.area}',
                                      ),
                                    ),
                                  ],
                                ),

                                sectionTitle('Ingredients'),

                                if (meal!.ingredients.isEmpty)
                                  const Text(
                                    'No ingredients available.',
                                  )
                                else
                                  ...List.generate(
                                    meal!.ingredients.length,
                                    (index) {
                                      final measure =
                                          index < meal!.measures.length
                                              ? meal!.measures[index]
                                              : '';

                                      return Padding(
                                        padding:
                                            const EdgeInsets.only(
                                          bottom: 10,
                                        ),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Icon(
                                              Icons.check_circle,
                                              color: Colors.green,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                '${measure.isEmpty ? "" : "$measure "}${meal!.ingredients[index]}',
                                                style: const TextStyle(
                                                  fontSize: 15,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),

                                sectionTitle('Cooking Instructions'),

                                Text(
                                  meal!.instructions.isEmpty
                                      ? 'Instructions are not available.'
                                      : meal!.instructions,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    height: 1.7,
                                  ),
                                  textAlign: TextAlign.justify,
                                ),

                                const SizedBox(height: 25),

                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: toggleFavorite,
                                    icon: Icon(
                                      isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                    ),
                                    label: Text(
                                      isFavorite
                                          ? 'Remove from Favorites'
                                          : 'Add to Favorites',
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
    );
  }
}
