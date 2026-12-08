
import 'package:flutter/material.dart';

import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/search_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/about_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'services/favorites_storage.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MoMRecipeApp());
}

class MoMRecipeApp extends StatefulWidget {
  const MoMRecipeApp({super.key});

  @override
  State<MoMRecipeApp> createState() => _MoMRecipeAppState();
}

class _MoMRecipeAppState extends State<MoMRecipeApp> {
  // Provides direct access to the Navigator inside MaterialApp.
  final GlobalKey<NavigatorState> _navigatorKey =
      GlobalKey<NavigatorState>();

  int _selectedIndex = 0;
  bool _darkMode = false;
  bool _favoritesLoaded = false;

  final FavoritesStorage _storage = FavoritesStorage();
  List<Meal> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      final saved = await _storage.loadFavorites();

      if (!mounted) return;

      setState(() {
        _favorites = saved;
        _favoritesLoaded = true;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _favoritesLoaded = true;
      });
    }
  }

  bool _isFavorite(Meal meal) {
    return _favorites.any((item) => item.id == meal.id);
  }

  Future<void> _toggleFavorite(Meal meal) async {
    setState(() {
      if (_isFavorite(meal)) {
        _favorites.removeWhere((item) => item.id == meal.id);
      } else {
        _favorites.add(meal);
      }
    });

    await _storage.saveFavorites(_favorites);
  }

  // Opens recipe details from Home, Search, or Favorites.
  // Uses the Navigator key instead of the parent widget context.
  void _openMeal(Meal meal) {
    _navigatorKey.currentState!
        .push(
          MaterialPageRoute(
            builder: (_) => MealDetailScreen(
              meal: meal,
              isFavorite: _isFavorite(meal),
              onFavoriteTap: () => _toggleFavorite(meal),
              isFavoriteNow: () => _isFavorite(meal),
            ),
          ),
        )
        .then((_) {
          if (mounted) {
            setState(() {});
          }
        });
  }

  ThemeData _theme(bool dark) {
    const seed = Color(0xFF66856C);

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seed,
        brightness: dark ? Brightness.dark : Brightness.light,
      ),
      scaffoldBackgroundColor:
          dark ? const Color(0xFF171D19) : const Color(0xFFF7F7F0),
      appBarTheme: const AppBarTheme(
        centerTitle: false,
        elevation: 0,
      ),
      cardTheme: const CardThemeData(
        elevation: 1,
        margin: EdgeInsets.all(6),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(
        onMealTap: _openMeal,
        isFavorite: _isFavorite,
        onFavoriteTap: _toggleFavorite,
      ),
      SearchScreen(
        onMealTap: _openMeal,
        isFavorite: _isFavorite,
        onFavoriteTap: _toggleFavorite,
      ),
      FavoritesScreen(
        meals: _favorites,
        onMealTap: _openMeal,
        onRemove: _toggleFavorite,
      ),
      AboutScreen(
        darkMode: _darkMode,
        onDarkModeChanged: (value) {
          setState(() {
            _darkMode = value;
          });
        },
      ),
    ];

    return MaterialApp(
      navigatorKey: _navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'MoM Recipe',
      theme: _theme(false),
      darkTheme: _theme(true),
      themeMode: _darkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: !_favoritesLoaded
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : IndexedStack(
                index: _selectedIndex,
                children: pages,
              ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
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
            NavigationDestination(
              icon: Icon(Icons.info_outline),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
