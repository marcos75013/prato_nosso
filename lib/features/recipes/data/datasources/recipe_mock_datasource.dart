import '../models/recipe_model.dart';

class RecipeMockDatasource {
  Future<List<RecipeModel>> fetchWeeklyRecipes() async {
    await Future.delayed(const Duration(milliseconds: 600));

    return const [
      RecipeModel(
        id: '1',
        title: 'Frango Grelhado',
        imageUrl:
        'https://images.unsplash.com/photo-1604908176997-125f25cc6f3d',
        calories: 450,
        timeMinutes: 30,
        priceCents: 1199,
        defaultServings: 2,
      ),
      RecipeModel(
        id: '2',
        title: 'Moqueca Fit',
        imageUrl:
        'https://images.unsplash.com/photo-1546069901-ba9599a7e63c',
        calories: 380,
        timeMinutes: 40,
        priceCents: 1199,
        defaultServings: 2,
      ),
      RecipeModel(
        id: '3',
        title: 'Carne de Panela',
        imageUrl:
        'https://images.unsplash.com/photo-1600891964599-f61ba0e24092',
        calories: 520,
        timeMinutes: 50,
        priceCents: 1199,
        defaultServings: 2,
      ),
    ];
  }

  Future<List<RecipeModel>> fetchPopularRecipes() async {
    await Future.delayed(const Duration(milliseconds: 600));

    return const [
      RecipeModel(
        id: '4',
        title: 'Lasanha Saudável',
        imageUrl:
        'https://images.unsplash.com/photo-1600891964599-f61ba0e24092',
        calories: 480,
        timeMinutes: 45,
        priceCents: 1199,
        defaultServings: 2,
      ),
      RecipeModel(
        id: '5',
        title: 'Tilápia Grelhada',
        imageUrl:
        'https://images.unsplash.com/photo-1504674900247-0877df9cc836',
        calories: 410,
        timeMinutes: 35,
        priceCents: 1199,
        defaultServings: 2,
      ),
      RecipeModel(
        id: '6',
        title: 'Wrap Integral',
        imageUrl:
        'https://images.unsplash.com/photo-1600891964599-f61ba0e24092',
        calories: 320,
        timeMinutes: 20,
        priceCents: 1199,
        defaultServings: 2,
      ),
    ];
  }
}
