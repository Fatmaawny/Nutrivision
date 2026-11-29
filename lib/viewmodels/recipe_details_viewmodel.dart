import 'package:flutter/foundation.dart';

import '../data/models/healthy_recipe.dart';
import '../data/services/spoonacular_recipe_service.dart';

enum RecipeSection { ingredients, steps }

class RecipeDetailsViewModel extends ChangeNotifier {
  RecipeDetailsViewModel({
    required this.recipeId,
    SpoonacularRecipeService? service,
  }) : _service = service ?? SpoonacularRecipeService();

  final int recipeId;
  final SpoonacularRecipeService _service;

  HealthyRecipe? recipe;
  bool isLoading = false;
  String? errorMessage;

  int servings = 1;

  RecipeSection? selectedSection;

  bool _disposed = false;

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  List<RecipeIngredient> get scaledIngredients {
    final current = recipe;
    if (current == null) return const [];

    final factor = servings / current.servings;
    return current.ingredients.map((i) => i.scaled(factor)).toList();
  }

  Future<void> load() async {
    if (isLoading) return;

    isLoading = true;
    errorMessage = null;
    _notify();

    try {
      final result = await _service.fetchRecipeDetails(recipeId);

      if (_disposed) return;

      recipe = result;
      servings = result.servings;
    } on RecipeException catch (e) {
      errorMessage = e.message;
    } catch (_) {
      errorMessage = 'Something went wrong. Please try again.';
    }

    isLoading = false;
    _notify();
  }

  void toggleSection(RecipeSection section) {
    selectedSection = selectedSection == section ? null : section;
    _notify();
  }

  void changeServings(int delta) {
    final next = (servings + delta).clamp(1, 20).toInt();
    if (next == servings) return;

    servings = next;
    _notify();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
