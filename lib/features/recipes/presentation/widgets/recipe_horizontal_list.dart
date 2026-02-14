import 'package:flutter/material.dart';
import '../../domain/entites/recipe.dart';
import 'recipe_card.dart';

class RecipeHorizontalList extends StatelessWidget {
  final List<Recipe> recipes;

  const RecipeHorizontalList({
    super.key,
    required this.recipes,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: recipes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return RecipeCard(
            recipe: recipe,
            heroTag: '${recipe.id}_$index',
          );
        },
      ),
    );
  }
}
