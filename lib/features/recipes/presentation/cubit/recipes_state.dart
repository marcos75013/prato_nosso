import 'package:equatable/equatable.dart';

import '../../domain/entites/recipe.dart';

class RecipesState extends Equatable {
  final List<Recipe> weeklyRecipes;
  final List<Recipe> popularRecipes;
  final bool isLoading;

  const RecipesState({
    this.weeklyRecipes = const [],
    this.popularRecipes = const [],
    this.isLoading = true,
  });

  RecipesState copyWith({
    List<Recipe>? weeklyRecipes,
    List<Recipe>? popularRecipes,
    bool? isLoading,
  }) {
    return RecipesState(
      weeklyRecipes: weeklyRecipes ?? this.weeklyRecipes,
      popularRecipes: popularRecipes ?? this.popularRecipes,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props =>
      [weeklyRecipes, popularRecipes, isLoading];
}
