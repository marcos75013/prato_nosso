import 'package:equatable/equatable.dart';

class Recipe extends Equatable {
  final String id;
  final String title;
  final String imageUrl;

  /// Nutrition
  final int calories;

  /// Cooking time in minutes
  final int timeMinutes;

  /// Price stored in cents to avoid floating point issues
  final int priceCents;

  /// Default number of servings (usually 2)
  final int defaultServings;

  const Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.calories,
    required this.timeMinutes,
    required this.priceCents,
    required this.defaultServings,
  });

  /// Helper getter for display
  double get priceInEuros => priceCents / 100;

  @override
  List<Object?> get props => [
    id,
    title,
    imageUrl,
    calories,
    timeMinutes,
    priceCents,
    defaultServings,
  ];
}
