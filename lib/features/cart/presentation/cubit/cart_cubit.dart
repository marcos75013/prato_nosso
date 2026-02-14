import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../recipes/domain/entites/recipe.dart';

class CartCubit extends Cubit<List<Recipe>> {
  CartCubit() : super([]);

  void addToCart(Recipe recipe) {
    final updated = List<Recipe>.from(state);
    updated.add(recipe);
    emit(updated);
  }

  void removeFromCart(Recipe recipe) {
    final updated = List<Recipe>.from(state);
    updated.remove(recipe);
    emit(updated);
  }

  void clearCart() {
    emit([]);
  }
}
