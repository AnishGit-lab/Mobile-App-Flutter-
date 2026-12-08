
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final String categoryName;
  final List<Meal> favorites;
  final Future<void> Function(Meal) onToggleFavorite;

  const MealListScreen({
    super.key,
    required this.categoryName,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  State<MealListScreen> createState() =>
      _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  List<Meal> meals = [];

  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = '';
    });

    try {
      final result = await MealApi.fetchMealsByCategory(
        widget.categoryName,
      );

      if (!mounted) return;

      setState(() {
        meals = result;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage =
            'Unable to load meals. Please check your internet connection.';
        isLoading = false;
      });
    }
  }

  void openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MealDetailScreen(
          mealId: meal.id,
          favorites: widget.favorites,
          onToggleFavorite: widget.onToggleFavorite,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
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
                          onPressed: loadMeals,
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : meals.isEmpty
                  ? const Center(
                      child: Text('No meals found in this category.'),
                    )
                  : RefreshIndicator(
                      onRefresh: loadMeals,
                      child: GridView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: meals.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) {
                          final meal = meals[index];

                          return MealCard(
                            meal: meal,
                            onTap: () => openMeal(meal),
                          );
                        },
                      ),
                    ),
    );
  }
}
