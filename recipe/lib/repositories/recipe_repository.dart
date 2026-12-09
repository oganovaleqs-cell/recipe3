import '../models/recipe.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getRecipes();
  Future<List<Recipe>> fetchRecipes();
  Future<Recipe> fetchRecipeById(int id);
  Future<List<Recipe>> searchRecipes(String query);
}

class RecipeException implements Exception {
  final String message;

  const RecipeException(this.message);

  @override
  String toString() => message;
}
