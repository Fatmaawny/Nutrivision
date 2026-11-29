import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/healthy_recipe.dart';
import '../../viewmodels/healthy_recipes_viewmodel.dart';
import 'recipe_details_screen.dart';
import 'widgets/load_more_footer.dart';
import 'widgets/meal_type_chips.dart';
import 'widgets/recipe_grid_card.dart';
import 'widgets/recipe_state_views.dart';
import 'widgets/recipes_header.dart';

class HealthyRecipesScreen extends StatefulWidget {
  const HealthyRecipesScreen({super.key});

  @override
  State<HealthyRecipesScreen> createState() => _HealthyRecipesScreenState();
}

class _HealthyRecipesScreenState extends State<HealthyRecipesScreen> {
  late final HealthyRecipesViewModel _viewModel;

  static const List<Color> _accents = [
    AppColors.primaryGreen,
    AppColors.terracotta,
    AppColors.gold,
    AppColors.secondaryGreenText,
  ];

  @override
  void initState() {
    super.initState();

    _viewModel = HealthyRecipesViewModel();
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  void _openDetails(RecipeSummary recipe) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RecipeDetailsScreen(summary: recipe)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            RecipesHeader(
              title: 'Healthy Recipes',
              onBack: Navigator.canPop(context)
                  ? () => Navigator.maybePop(context)
                  : null,
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: _viewModel,
                builder: (context, _) => Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: RefreshIndicator(
                      color: AppColors.primaryGreen,
                      onRefresh: _viewModel.load,
                      child: LayoutBuilder(
                        builder: (context, constraints) =>
                            _buildScroll(_viewModel, constraints.maxWidth),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildScroll(HealthyRecipesViewModel vm, double width) {
    final columns = width >= 700 ? 3 : 2;

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _Intro(),
                const SizedBox(height: 16),
                MealTypeChips(
                  types: HealthyRecipesViewModel.mealTypes,
                  selected: vm.selectedType,
                  enabled: !vm.isLoading,
                  onSelected: vm.selectType,
                ),
                const SizedBox(height: 18),
              ],
            ),
          ),
        ),
        if (vm.isLoading && vm.recipes.isEmpty)
          const SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(child: RecipeLoadingView()),
          )
        else if (vm.recipes.isEmpty)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverToBoxAdapter(
              child: RecipeErrorView(
                message: vm.errorMessage ?? 'No recipes found.',
                onRetry: vm.load,
              ),
            ),
          )
        else ...[
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                mainAxisExtent: 228,
              ),
              delegate: SliverChildBuilderDelegate((context, index) {
                final recipe = vm.recipes[index];

                return RecipeGridCard(
                  recipe: recipe,
                  accent: _accents[index % _accents.length],
                  onTap: () => _openDetails(recipe),
                );
              }, childCount: vm.recipes.length),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            sliver: SliverToBoxAdapter(
              child: LoadMoreFooter(
                hasMore: vm.hasMore,
                isLoading: vm.isLoadingMore,
                errorMessage: vm.loadMoreError,
                onPressed: vm.loadMore,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cook something healthy 🥗',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w900,
            color: AppColors.darkGreen,
          ),
        ),
        SizedBox(height: 4),
        Text(
          'Tap a meal to see calories, ingredients and how to cook it',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.secondaryGreenText,
          ),
        ),
      ],
    );
  }
}
