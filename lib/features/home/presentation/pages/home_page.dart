import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../recipes/data/datasources/recipe_mock_datasource.dart';
import '../../../recipes/data/repositories/recipe_repository_impl.dart';
import '../../../recipes/presentation/cubit/recipes_cubit.dart';
import '../../../recipes/presentation/cubit/recipes_state.dart';
import '../../../recipes/presentation/widgets/recipe_horizontal_list.dart';
import '../../../recipes/presentation/widgets/recipe_card_shimmer.dart';

import '../widgets/home_header.dart';
import '../widgets/weekly_banner.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RecipesCubit(
        RecipeRepositoryImpl(
          RecipeMockDatasource(),
        ),
      )..loadRecipes(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<RecipesCubit, RecipesState>(
          builder: (context, state) {
            if (state.isLoading) {
              return SizedBox(
                height: 260,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: 3,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (_, __) => const RecipeCardShimmer(),
                ),
              );
            }


            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: HomeHeader(),
                ),
                const SizedBox(height: 20),
                const WeeklyBanner(),
                const SizedBox(height: 30),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Receitas da Semana",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        RecipeHorizontalList(
                          recipes: state.weeklyRecipes,
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          "Mais Populares",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        RecipeHorizontalList(
                          recipes: state.popularRecipes,
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
