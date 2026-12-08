
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal.dart';

class MealDetailScreen extends StatefulWidget {
  final Meal meal;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final bool Function() isFavoriteNow;

  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.isFavorite,
    required this.onFavoriteTap,
    required this.isFavoriteNow,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  // Separate API cooking instructions into readable steps.
  List<String> getInstructionSteps(String instructions) {
    if (instructions.trim().isEmpty) {
      return [];
    }

    final normalized = instructions
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n');

    // First, separate instructions by paragraphs or lines.
    List<String> steps = normalized
        .split(RegExp(r'\n+'))
        .map((step) => step.trim())
        .where((step) => step.isNotEmpty)
        .toList();

    // If instructions come as one paragraph, split into sentences.
    if (steps.length == 1) {
      steps = steps.first
          .split(RegExp(r'(?<=[.!?])\s+(?=[A-Z0-9])'))
          .map((step) => step.trim())
          .where((step) => step.isNotEmpty)
          .toList();
    }

    // Remove existing numbering and bullet symbols.
    return steps
        .map((step) {
          return step
              .replaceFirst(
                RegExp(
                  r'^(?:step\s*)?\d+[\.\):\-]\s*|^[-•]\s*',
                  caseSensitive: false,
                ),
                '',
              )
              .trim();
        })
        .where((step) => step.isNotEmpty)
        .toList();
  }

  Future<void> _openYoutube() async {
    final url = widget.meal.youtubeUrl;

    if (url.trim().isEmpty) {
      _showMessage('No cooking video is available for this meal.');
      return;
    }

    final uri = Uri.tryParse(url);

    if (uri == null ||
        !uri.hasScheme ||
        !(uri.scheme == 'http' || uri.scheme == 'https')) {
      _showMessage('The video link is invalid.');
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        _showMessage('Could not open the cooking video.');
      }
    } catch (_) {
      if (mounted) {
        _showMessage('Could not open the cooking video.');
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Icon(
            icon,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(String label, IconData icon) {
    return Chip(
      avatar: Icon(
        icon,
        size: 17,
        color: Theme.of(context).colorScheme.primary,
      ),
      label: Text(label),
      backgroundColor:
          Theme.of(context).colorScheme.surfaceContainerHighest,
      side: BorderSide.none,
    );
  }

  Widget _buildIngredientItem(int index) {
    final ingredient = widget.meal.ingredients[index].trim();

    if (ingredient.isEmpty) {
      return const SizedBox.shrink();
    }

    final measure = index < widget.meal.measures.length
        ? widget.meal.measures[index].trim()
        : '';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: Theme.of(context).colorScheme.primary,
            size: 21,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              ingredient,
              style: const TextStyle(fontSize: 15),
            ),
          ),
          if (measure.isNotEmpty)
            Text(
              measure,
              style: TextStyle(
                fontSize: 14,
                color: Theme.of(context).colorScheme.secondary,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCookingSteps() {
    final steps = getInstructionSteps(widget.meal.instructions);

    if (steps.isEmpty) {
      return const Text(
        'Cooking instructions are not available for this meal.',
        style: TextStyle(
          fontSize: 15,
          height: 1.6,
        ),
      );
    }

    return Column(
      children: steps.asMap().entries.map((entry) {
        final stepNumber = entry.key + 1;
        final stepText = entry.value;

        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor:
                    Theme.of(context).colorScheme.primary,
                foregroundColor:
                    Theme.of(context).colorScheme.onPrimary,
                child: Text(
                  '$stepNumber',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    stepText,
                    style: const TextStyle(
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final meal = widget.meal;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
        actions: [
          IconButton(
            tooltip: 'Add or remove favorite',
            icon: Icon(
              widget.isFavoriteNow()
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: widget.isFavoriteNow() ? Colors.red : null,
            ),
            onPressed: () {
              widget.onFavoriteTap();

              // Rebuild this screen to update the heart immediately.
              setState(() {});
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Meal image
            SizedBox(
              width: double.infinity,
              height: 260,
              child: Image.network(
                meal.image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    child: const Center(
                      child: Icon(
                        Icons.restaurant,
                        size: 65,
                      ),
                    ),
                  );
                },
                loadingBuilder: (context, child, loadingProgress) {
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
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Meal name
                  Text(
                    meal.name,
                    style: const TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Category and area
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _buildInfoChip(
                        meal.category,
                        Icons.restaurant_menu,
                      ),
                      _buildInfoChip(
                        meal.area,
                        Icons.public,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // Ingredients section
                  _buildSectionTitle(
                    'Ingredients',
                    Icons.shopping_basket_outlined,
                  ),

                  if (meal.ingredients.isEmpty)
                    const Text('Ingredients are not available.')
                  else
                    ...List.generate(
                      meal.ingredients.length,
                      _buildIngredientItem,
                    ),

                  const SizedBox(height: 28),

                  // Cooking process section
                  _buildSectionTitle(
                    'Cooking Process',
                    Icons.menu_book,
                  ),

                  _buildCookingSteps(),

                  const SizedBox(height: 24),

                  // YouTube video button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _openYoutube,
                      icon: const Icon(Icons.play_circle_fill),
                      label: const Text('Watch Cooking Video'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
