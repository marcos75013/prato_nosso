import '../entites/recipe.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getWeeklyRecipes();
  Future<List<Recipe>> getPopularRecipes();
}
