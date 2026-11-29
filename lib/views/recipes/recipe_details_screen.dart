import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../data/models/healthy_recipe.dart';
import '../../viewmodels/recipe_details_viewmodel.dart';
import 'widgets/ingredients_card.dart';
import 'widgets/recipe_hero_card.dart';
import 'widgets/recipe_nutrition_grid.dart';
import 'widgets/recipe_section_buttons.dart';
import 'widgets/recipe_state_views.dart';
import 'widgets/recipes_header.dart';
import 'widgets/steps_card.dart';

class RecipeDetailsScreen extends StatefulWidget {
  const RecipeDetailsScreen({super.key, required this.summary});

  final RecipeSummary summary;

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  late final RecipeDetailsViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    _viewModel = RecipeDetailsViewModel(recipeId: widget.summary.id);
    _viewModel.load();
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            RecipesHeader(
              title: 'Recipe',
              onBack: () => Navigator.maybePop(context),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: _viewModel,
                builder: (context, _) => Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: _buildBody(_viewModel),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(RecipeDetailsViewModel vm) {
    final recipe = vm.recipe;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        if (recipe == null && vm.isLoading)
          const RecipeLoadingView()
        else if (recipe == null)
          RecipeErrorView(
            message: vm.errorMessage ?? 'Could not load the recipe.',
            onRetry: vm.load,
          )
        else ...[
          RecipeHeroCard(recipe: recipe),
          const SizedBox(height: 22),
          RecipeNutritionGrid(nutrition: recipe.nutrition),
          const SizedBox(height: 22),
          RecipeSectionButtons(
            selected: vm.selectedSection,
            ingredientsCount: recipe.ingredients.length,
            stepsCount: recipe.steps.length,
            onSelected: vm.toggleSection,
          ),
          const SizedBox(height: 16),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            alignment: Alignment.topCenter,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: _buildSection(vm, recipe),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSection(RecipeDetailsViewModel vm, HealthyRecipe recipe) {
    switch (vm.selectedSection) {
      case RecipeSection.ingredients:
        return IngredientsCard(
          key: const ValueKey('ingredients'),
          ingredients: vm.scaledIngredients,
          servings: vm.servings,
          onServingsChanged: vm.changeServings,
        );
      case RecipeSection.steps:
        return StepsCard(key: const ValueKey('steps'), steps: recipe.steps);
      case null:
        return const Padding(
          key: ValueKey('hint'),
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Text(
            'Tap a button to see the ingredients or how to cook it',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.secondaryGreenText,
            ),
          ),
        );
    }
  }
}
