import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/favorites_provider.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/recipe_card.dart';
import 'recipe_details_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final RecipeRepository repository;

  const FavoritesScreen({super.key, required this.repository});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Recipe>> _allRecipesFuture;
  Set<int> _previousIds = <int>{};

  @override
  void initState() {
    super.initState();
    _allRecipesFuture = widget.repository.getRecipes();
  }

  void _onFavoritesChanged(BuildContext context, Set<int> currentIds) {
    final removedIds = _previousIds.difference(currentIds);
    _previousIds = Set<int>.from(currentIds);

    if (removedIds.isEmpty) return;

    final removedId = removedIds.first;
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        content: const Text('Հանվեց սիրելիներից'),
        action: SnackBarAction(
          label: 'Չեղարկել',
          onPressed: () {
            context.read<FavoritesProvider>().toggle(removedId);
          },
        ),
      ),
    );
  }

  void _openDetails(Recipe recipe) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => RecipeDetailsScreen(recipe: recipe),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final favoriteIds = context.watch<FavoritesProvider>().ids;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _onFavoritesChanged(context, favoriteIds);
      }
    });

    if (favoriteIds.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_border, size: 72, color: Colors.grey),
            SizedBox(height: 12),
            Text(
              'Դեռ սիրելի չկա',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return FutureBuilder<List<Recipe>>(
      future: _allRecipesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final allRecipes = snapshot.data ?? const <Recipe>[];
        final favoriteRecipes = allRecipes
            .where((recipe) => favoriteIds.contains(recipe.id))
            .toList();

        if (favoriteRecipes.isEmpty) {
          return const Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite_border, size: 72, color: Colors.grey),
                SizedBox(height: 12),
                Text(
                  'Դեռ սիրելի չկա',
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
              ],
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: favoriteRecipes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final recipe = favoriteRecipes[index];
            return RecipeCard(
              recipe: recipe,
              onTap: () => _openDetails(recipe),
            );
          },
        );
      },
    );
  }
}
