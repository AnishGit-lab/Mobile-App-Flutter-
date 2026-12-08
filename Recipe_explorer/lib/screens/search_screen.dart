import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class SearchScreen extends StatefulWidget {
  final ValueChanged<Meal> onOpenMeal;
  final List<Meal> favorites;
  final ValueChanged<Meal> onFavoriteTap;

  const SearchScreen({
    super.key,
    required this.onOpenMeal,
    required this.favorites,
    required this.onFavoriteTap,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final MealApi _api = MealApi();
  final TextEditingController _controller = TextEditingController();

  List<Meal> _results = [];
  bool _loading = false;
  String? _error;
  bool _searched = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final query = _controller.text.trim();

    if (query.isEmpty) {
      setState(() {
        _results = [];
        _searched = false;
        _error = null;
      });
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
      _searched = true;
    });

    try {
      final result = await _api.searchMeals(query);

      if (!mounted) return;

      setState(() {
        _results = result;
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
      appBar: AppBar(title: const Text('Search Recipes')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Search by meal name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _controller.clear();
                    setState(() {
                      _results = [];
                      _searched = false;
                      _error = null;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _loading ? null : _search,
                child: const Text('Search'),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Search failed: $_error'),
                              TextButton(
                                onPressed: _search,
                                child: const Text('Try Again'),
                              ),
                            ],
                          ),
                        )
                      : !_searched
                          ? const Center(
                              child: Text('Search for your favorite meal.'),
                            )
                          : _results.isEmpty
                              ? const Center(
                                  child: Text('No recipes found.'),
                                )
                              : GridView.builder(
                                  itemCount: _results.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 12,
                                    mainAxisSpacing: 12,
                                    childAspectRatio: 0.82,
                                  ),
                                  itemBuilder: (context, index) {
                                    final meal = _results[index];

                                    return MealCard(
                                      meal: meal,
                                      onTap: () => _openMeal(meal),
                                      isFavorite: widget.favorites.any(
                                        (item) => item.id == meal.id,
                                      ),
                                      onFavoriteTap: () =>
                                          widget.onFavoriteTap(meal),
                                    );
                                  },
                                ),
            ),
          ],
        ),
      ),
    );
  }
}