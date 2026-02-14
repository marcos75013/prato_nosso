
import '../../domain/entites/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.calories,
    required super.timeMinutes,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    return RecipeModel(
      id: json['id'],
      title: json['title'],
      imageUrl: json['imageUrl'],
      calories: json['calories'],
      timeMinutes: json['timeMinutes'],
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'imageUrl': imageUrl,
    'calories': calories,
    'timeMinutes': timeMinutes,
  };
}
