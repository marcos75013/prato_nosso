import '../../domain/entites/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.calories,
    required super.timeMinutes,
    required super.priceCents,
    required super.defaultServings,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['imageUrl'],
      calories: json['calories'],
      timeMinutes: json['timeMinutes'],
      priceCents: json['priceCents'],
      defaultServings: json['defaultServings'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'imageUrl': imageUrl,
    'calories': calories,
    'timeMinutes': timeMinutes,
    'priceCents': priceCents,
    'defaultServings': defaultServings,
  };
}
