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
  bool _isDarkMode = false;
  bool _favoritesLoaded = false;
  int _selectedIndex = 0;

  List<Meal> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    try {
      final meals = await FavoritesStorage.loadFavorites();

      if (!mounted) return;

      setState(() {
        _favorites = meals;
        _favoritesLoaded = true;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _favoritesLoaded = true;
      });
    }
  }

  bool _isFavorite(String id) {
    return _favorites.any((meal) => meal.id == id);
  }

  Future<void> _toggleFavorite(Meal meal) async {
    setState(() {
      if (_isFavorite(meal.id)) {
        _favorites.removeWhere((item) => item.id == meal.id);
      } else {
        _favorites.add(meal);
      }
    });

    try {
      await FavoritesStorage.saveFavorites(_favorites);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save favorites.'),
        ),
      );
    }
  }

  void _openMeal(Meal meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealDetailScreen(
          meal: meal,
          isFavorite: _isFavorite(meal.id),
          onFavoriteTap: () => _toggleFavorite(meal),
        ),
      ),
    );
  }

  ThemeData _buildTheme(bool dark) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF718B73),
      brightness: dark ? Brightness.dark : Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: dark
          ? const Color(0xFF202B27)
          : const Color(0xFFF6F1E7),
      appBarTheme: AppBarTheme(
        backgroundColor: dark
            ? const Color(0xFF26352E)
            : const Color(0xFFF6F1E7),
        foregroundColor: dark
            ? const Color(0xFFF3EBDD)
            : const Color(0xFF34483B),
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: dark
            ? const Color(0xFF2D3B34)
            : Colors.white,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark
            ? const Color(0xFF2D3B34)
            : Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onOpenMeal: _openMeal),
      SearchScreen(
        onOpenMeal: _openMeal,
        favorites: _favorites,
        onFavoriteTap: _toggleFavorite,
      ),
      FavoritesScreen(
        favorites: _favorites,
        isLoaded: _favoritesLoaded,
        onOpenMeal: _openMeal,
        onFavoriteTap: _toggleFavorite,
      ),
      AboutScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: (value) {
          setState(() {
            _isDarkMode = value;
          });
        },
      ),
    ];

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MoM Recipe',
      theme: _buildTheme(false),
      darkTheme: _buildTheme(true),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: Scaffold(
        body: IndexedStack(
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
              icon: Icon(Icons.person_outline),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}