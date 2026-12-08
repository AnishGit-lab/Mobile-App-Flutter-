
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final List<Meal> favorites;
  final Future<void> Function(Meal) onToggleFavorite;

  const SearchScreen({
    super.key,
    required this.favorites,
    required this.onToggleFavorite,
  });

  @override
  State<SearchScreen> createState() =>
      _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController =
      TextEditingController();

  List<Meal> searchResults = [];

  bool isLoading = false;
  bool hasSearched = false;

  String errorMessage = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  Future<void> searchMeals() async {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a meal name.';
        hasSearched = false;
      });
      return;
    }

    setState(() {
      isLoading = true;
      hasSearched = true;
      errorMessage = '';
      searchResults = [];
    });

    try {
      final results = await MealApi.searchMeals(query);

      if (!mounted) return;

      setState(() {
        searchResults = results;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        errorMessage =
            'Search failed. Please check your internet connection.';
        isLoading = false;
      });
    }
  }

  void clearSearch() {
    searchController.clear();

    setState(() {
      searchResults = [];
      isLoading = false;
      hasSearched = false;
      errorMessage = '';
    });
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
        title: const Text('Search Recipes'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => searchMeals(),
              decoration: InputDecoration(
                hintText: 'Search meal name...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  onPressed: clearSearch,
                  icon: const Icon(Icons.clear),
                  tooltip: 'Clear search',
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isLoading ? null : searchMeals,
                icon: const Icon(Icons.search),
                label: const Text('Search'),
              ),
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: isLoading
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
                              if (hasSearched)
                                ElevatedButton.icon(
                                  onPressed: searchMeals,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Retry'),
                                ),
                            ],
                          ),
                        ),
                      )
                    : !hasSearched
                        ? const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.restaurant_menu,
                                  size: 65,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 12),
                                Text(
                                  'Search for your favorite recipes!',
                                ),
                              ],
                            ),
                          )
                        : searchResults.isEmpty
                            ? const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Text(
                                    'No meals found. Please try another name.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 17,
                                    ),
                                  ),
                                ),
                              )
                            : GridView.builder(
                                padding: const EdgeInsets.all(12),
                                itemCount: searchResults.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.72,
                                ),
                                itemBuilder: (context, index) {
                                  final meal =
                                      searchResults[index];

                                  return MealCard(
                                    meal: meal,
                                    onTap: () => openMeal(meal),
                                  );
                                },
                              ),
          ),
        ],
      ),
    );
  }
}
