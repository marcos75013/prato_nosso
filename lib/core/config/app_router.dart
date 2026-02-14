import 'package:go_router/go_router.dart';
import '../../core/widgets/main_scaffold.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/recipes/presentation/pages/recipes_page.dart';
import '../../features/recipes/presentation/pages/recipe_details_page.dart';
import '../../features/shopping_list/presentation/pages/shopping_list_page.dart';
import '../../features/subscription/presentation/pages/subscription_page.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return MainScaffold(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: '/recipes',
            builder: (context, state) => const RecipesPage(),
          ),
          GoRoute(
            path: '/subscription',
            builder: (context, state) => const SubscriptionPage(),
          ),
          GoRoute(
            path: '/shopping',
            builder: (context, state) => const ShoppingListPage(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfilePage(),
          ),
        ],
      ),

      // Route hors shell (plein écran)
      GoRoute(
        path: '/recipe/:title',
        builder: (context, state) {
          final encodedTitle = state.pathParameters['title']!;
          final title = Uri.decodeComponent(encodedTitle);

          final hero = Uri.decodeComponent(state.uri.queryParameters['hero'] ?? title);

          return RecipeDetailPage(title: title, heroTag: hero);
        },
      ),


    ],
  );
}
