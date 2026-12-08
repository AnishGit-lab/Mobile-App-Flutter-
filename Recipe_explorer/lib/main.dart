
import 'package:material_ui/material_ui.dart';

import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'services/favorites_storage.dart';

void main() {
  runApp(const RecipeExplorerApp());
}

class RecipeExplorerApp extends StatefulWidget {
  const RecipeExplorerApp({super.key});

  @override
  State<RecipeExplorerApp> createState() =>
      _RecipeExplorerAppState();
}

class _RecipeExplorerAppState
    extends State<RecipeExplorerApp> {
  int _selectedIndex = 0;

  List<Meal> _favorites = [];

  bool _isLoadingFavorites = true;

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final savedFavorites =
        await FavoritesStorage.loadFavorites();

    if (!mounted) return;

    setState(() {
      _favorites = savedFavorites;
      _isLoadingFavorites = false;
    });
  }

  Future<void> _toggleFavorite(Meal meal) async {
    final exists = _favorites.any(
      (item) => item.id == meal.id,
    );

    setState(() {
      if (exists) {
        _favorites.removeWhere(
          (item) => item.id == meal.id,
        );
      } else {
        _favorites.add(meal);
      }
    });

    await FavoritesStorage.saveFavorites(_favorites);
  }

  void _changeTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recipe Explorer',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE86A83),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor:
            const Color(0xFFFFF8F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE86A83),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: _isLoadingFavorites
          ? const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            )
          : Scaffold(
              body: IndexedStack(
                index: _selectedIndex,
                children: [
                  HomeScreen(
                    favorites: _favorites,
                    onToggleFavorite: _toggleFavorite,
                  ),
                  SearchScreen(
                    favorites: _favorites,
                    onToggleFavorite: _toggleFavorite,
                  ),
                  FavoritesScreen(
                    favorites: _favorites,
                    onToggleFavorite: _toggleFavorite,
                  ),
                ],
              ),
              bottomNavigationBar: NavigationBar(
                selectedIndex: _selectedIndex,
                onDestinationSelected: _changeTab,
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.search),
                    label: 'Search',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.favorite_border),
                    selectedIcon: Icon(Icons.favorite),
                    label: 'Favorites',
                  ),
                ],
              ),
            ),
    );
  }
}
