import '../../domain/entites/recipe.dart';
import '../../domain/repositories/recipe_repository.dart';
import '../datasources/recipe_mock_datasource.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeMockDatasource datasource;

  RecipeRepositoryImpl(this.datasource);

  @override
  Future<List<Recipe>> getWeeklyRecipes() {
    return datasource.fetchWeeklyRecipes();
  }

  @override
  Future<List<Recipe>> getPopularRecipes() {
    return datasource.fetchPopularRecipes();
  }
}
