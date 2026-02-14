import 'package:equatable/equatable.dart';

class Recipe extends Equatable {
  final String id;
  final String title;
  final String imageUrl;
  final int calories;
  final int timeMinutes;

  const Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.calories,
    required this.timeMinutes,
  });

  @override
  List<Object?> get props =>
      [id, title, imageUrl, calories, timeMinutes];
}
