import 'package:flutter/material.dart';
import 'recipe_card.dart';

class RecipeHorizontalList extends StatelessWidget {
  final List<String> recipes;

  const RecipeHorizontalList({
    super.key,
    required this.recipes,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: recipes.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          final title = recipes[index];
          final heroTag = '${title}_$index';

          return RecipeCard(
            title: title,
            heroTag: heroTag,
          );
        },
      ),
    );
  }
}
