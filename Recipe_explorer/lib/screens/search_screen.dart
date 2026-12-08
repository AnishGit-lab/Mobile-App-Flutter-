
import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';

class SearchScreen extends StatefulWidget {
  final ValueChanged<Meal> onMealTap;
  final bool Function(Meal) isFavorite;
  final ValueChanged<Meal> onFavoriteTap;

  const SearchScreen({
    super.key,
    required this.onMealTap,
    required this.isFavorite,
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
  bool _searched = false;
  String? _error;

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
      _searched = true;
      _error = null;
    });

    try {
      final results = await _api.searchMeals(query);
      if (!mounted) return;

      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = 'Search failed. Check your internet and try again.';
      });
    }
  }

  void _clear() {
    _controller.clear();
    setState(() {
      _results = [];
      _searched = false;
      _error = null;
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search Recipes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
              decoration: InputDecoration(
                hintText: 'Enter a meal name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: _clear,
                  icon: const Icon(Icons.clear),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: FilledButton(
                onPressed: _loading ? null : _search,
                child: const Text('Search'),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_error!),
                            TextButton(
                              onPressed: _search,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      )
                    : !_searched
                        ? const Center(
                            child: Text('Search for your favorite recipe.'),
                          )
                        : _results.isEmpty
                            ? const Center(
                                child: Text(
                                  'No recipes found. Try another name.',
                                ),
                              )
                            : GridView.builder(
                                padding: const EdgeInsets.all(10),
                                itemCount: _results.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  childAspectRatio: 0.82,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                ),
                                itemBuilder: (context, index) {
                                  final meal = _results[index];

                                  return MealCard(
                                    meal: meal,
                                    onTap: () async {
                                      try {
                                        final full =
                                            await _api.fetchMealDetails(
                                                meal.id);
                                        if (!mounted) return;
                                        widget.onMealTap(full);
                                      } catch (_) {
                                        if (!mounted) return;
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Could not load recipe details.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    isFavorite:
                                        widget.isFavorite(meal),
                                    onFavoriteTap: () =>
                                        widget.onFavoriteTap(meal),
                                  );
                                },
                              ),
          ),
        ],
      ),
    );
  }
}
