import 'package:flutter/foundation.dart';

import '../data/models/healthy_recipe.dart';
import '../data/services/spoonacular_recipe_service.dart';

class MealTypeOption {
  const MealTypeOption(this.label, this.emoji, this.apiType);

  final String label;
  final String emoji;

  final String? apiType;
}

class HealthyRecipesViewModel extends ChangeNotifier {
  HealthyRecipesViewModel({SpoonacularRecipeService? service})
    : _service = service ?? SpoonacularRecipeService();

  static const int pageSize = 12;

  static const List<MealTypeOption> mealTypes = [
    MealTypeOption('All', '🥗', null),
    MealTypeOption('Breakfast', '🍳', 'breakfast'),
    MealTypeOption('Main course', '🍲', 'main course'),
    MealTypeOption('Salad', '🥬', 'salad'),
    MealTypeOption('Soup', '🍜', 'soup'),
    MealTypeOption('Snack', '🥜', 'snack'),
  ];

  final SpoonacularRecipeService _service;

  MealTypeOption selectedType = mealTypes.first;

  List<RecipeSummary> recipes = [];

  bool isLoading = false;

  bool isLoadingMore = false;

  bool hasMore = false;

  String? errorMessage;

  String? loadMoreError;

  int _nextOffset = 0;
  bool _disposed = false;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  Future<void> load() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;
    loadMoreError = null;
    _notify();

    try {
      final page = await _service.searchRecipes(
        type: selectedType.apiType,
        number: pageSize,
      );

      if (_disposed) return;

      recipes = page.recipes;
      _nextOffset = page.nextOffset;
      hasMore = page.hasMore;
    } on RecipeException catch (e) {
      errorMessage = e.message;
    } catch (_) {
      errorMessage = 'Something went wrong. Please try again.';
    }

    isLoading = false;
    _notify();
  }

  Future<void> loadMore() async {
    if (isLoading || isLoadingMore || !hasMore) return;

    isLoadingMore = true;
    loadMoreError = null;
    _notify();

    try {
      final page = await _service.searchRecipes(
        type: selectedType.apiType,
        offset: _nextOffset,
        number: pageSize,
      );

      if (_disposed) return;

      final known = recipes.map((r) => r.id).toSet();
      recipes = [
        ...recipes,
        ...page.recipes.where((r) => !known.contains(r.id)),
      ];
      _nextOffset = page.nextOffset;
      hasMore = page.hasMore;
    } on RecipeException catch (e) {
      loadMoreError = e.message;
    } catch (_) {
      loadMoreError = 'Something went wrong. Please try again.';
    }

    isLoadingMore = false;
    _notify();
  }

  Future<void> selectType(MealTypeOption type) async {
    if (type == selectedType && recipes.isNotEmpty) return;

    selectedType = type;
    recipes = [];
    hasMore = false;
    _nextOffset = 0;
    await load();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
