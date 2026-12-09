import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../repositories/recipe_repository.dart';
import '../widgets/error_view.dart';
import '../widgets/recipe_card.dart';
import 'recipe_details_screen.dart';

class RecipesTab extends StatefulWidget {
  final RecipeRepository repository;

  const RecipesTab({super.key, required this.repository});

  @override
  State<RecipesTab> createState() => _RecipesTabState();
}

class _RecipesTabState extends State<RecipesTab> {
  late Future<List<Recipe>> _recipesFuture;

  @override
  void initState() {
    super.initState();
    _recipesFuture = widget.repository.getRecipes();
  }

  void _retry() {
    setState(() {
      _recipesFuture = widget.repository.getRecipes();
    });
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
    return FutureBuilder<List<Recipe>>(
      future: _recipesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          final error = snapshot.error;
          final message = error is RecipeException
              ? error.message
              : 'Սերվերի սխալ, փորձեք ավելի ուշ';
          return ErrorView(message: message, onRetry: _retry);
        }

        final recipes = snapshot.data ?? const <Recipe>[];
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: recipes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final recipe = recipes[index];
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
