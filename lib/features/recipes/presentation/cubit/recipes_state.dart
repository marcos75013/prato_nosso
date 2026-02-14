import 'package:equatable/equatable.dart';

class RecipesState extends Equatable {
  final List<String> weeklyRecipes;
  final List<String> popularRecipes;
  final bool isLoading;

  const RecipesState({
    this.weeklyRecipes = const [],
    this.popularRecipes = const [],
    this.isLoading = true,
  });

  RecipesState copyWith({
    List<String>? weeklyRecipes,
    List<String>? popularRecipes,
    bool? isLoading,
  }) {
    return RecipesState(
      weeklyRecipes: weeklyRecipes ?? this.weeklyRecipes,
      popularRecipes: popularRecipes ?? this.popularRecipes,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [weeklyRecipes, popularRecipes, isLoading];
}
