import 'package:flutter_bloc/flutter_bloc.dart';
import 'recipes_state.dart';

class RecipesCubit extends Cubit<RecipesState> {
  RecipesCubit() : super(const RecipesState());

  Future<void> loadRecipes() async {
    await Future.delayed(const Duration(milliseconds: 600));

    emit(state.copyWith(
      weeklyRecipes: const [
        'Frango Grelhado',
        'Moqueca Fit',
        'Carne de Panela',
        'Salada Proteica',
        'Strogonoff Leve',
      ],
      popularRecipes: const [
        'Lasanha Saudável',
        'Tilápia Grelhada',
        'Feijão Proteico',
        'Wrap Integral',
        'Arroz Colorido',
      ],
      isLoading: false,
    ));
  }
}
