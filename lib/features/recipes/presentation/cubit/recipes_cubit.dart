import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/recipe_repository.dart';
import 'recipes_state.dart';

class RecipesCubit extends Cubit<RecipesState> {
  final RecipeRepository repository;

  RecipesCubit(this.repository)
      : super(const RecipesState());

  Future<void> loadRecipes() async {
    emit(state.copyWith(isLoading: true));

    final weekly = await repository.getWeeklyRecipes();
    final popular = await repository.getPopularRecipes();

    emit(state.copyWith(
      weeklyRecipes: weekly,
      popularRecipes: popular,
      isLoading: false,
    ));
  }
}
