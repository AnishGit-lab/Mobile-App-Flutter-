import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class MealListScreen extends StatefulWidget {
  final Category category;
  final ValueChanged<Meal> onOpenMeal;

  const MealListScreen({
    super.key,
    required this.category,
    required this.onOpenMeal,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  final MealApi _api = MealApi();

  List<Meal> _meals = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result =
          await _api.getMealsByCategory(widget.category.name);

      if (!mounted) return;

      setState(() {
        _meals = result;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _openMeal(Meal meal) async {
    try {
      final details = await _api.getMealDetails(meal.id);

      if (!mounted) return;

      widget.onOpenMeal(details);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load recipe: $e')),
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
        onRefresh: _loadMeals,
        child: _loading
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 180),
                  Center(child: CircularProgressIndicator()),
                ],
              )
            : _error != null
                ? ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(25),
                    children: [
                      const Icon(Icons.error_outline, size: 45),
                      Text(
                        'Could not load meals.\n$_error',
                        textAlign: TextAlign.center,
                      ),
                      TextButton(
                        onPressed: _loadMeals,
                        child: const Text('Retry'),
                      ),
                    ],
                  )
                : _meals.isEmpty
                    ? ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        children: const [
                          SizedBox(height: 150),
                          Center(child: Text('No meals found.')),
                        ],
                      )
                    : GridView.builder(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(12),
                        itemCount: _meals.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.82,
                        ),
                        itemBuilder: (context, index) {
                          final meal = _meals[index];

                          return MealCard(
                            meal: meal,
                            onTap: () => _openMeal(meal),
                          );
                        },
                      ),
      ),
    );
  }
}