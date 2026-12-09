import 'fake_recipe_repository.dart';
import 'recipe_repository.dart';

class RepositoryProvider {
  RepositoryProvider._();

  static final RecipeRepository recipeRepository = FakeRecipeRepository();
}
