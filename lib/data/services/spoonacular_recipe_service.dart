import 'package:dio/dio.dart';

import '../models/healthy_recipe.dart';

class SpoonacularConfig {
  SpoonacularConfig._();

  static const String baseUrl = 'https://api.spoonacular.com';

  static const String apiKey = String.fromEnvironment(
    'SPOONACULAR_API_KEY',
    defaultValue: '',
  );
}

class RecipeException implements Exception {
  const RecipeException(this.message);

  final String message;

  @override
  String toString() => message;
}

class SpoonacularRecipeService {
  SpoonacularRecipeService({Dio? dio, String apiKey = SpoonacularConfig.apiKey})
    : _apiKey = apiKey,
      _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: SpoonacularConfig.baseUrl,
              connectTimeout: const Duration(seconds: 20),
              receiveTimeout: const Duration(seconds: 20),
              headers: {'Accept': 'application/json'},
            ),
          );

  final Dio _dio;
  final String _apiKey;

  void _checkKey() {
    if (_apiKey.trim().isEmpty) {
      throw const RecipeException('Add your Spoonacular API key first.');
    }
  }

  Future<RecipePage> searchRecipes({
    String? type,
    int offset = 0,
    int number = 12,
  }) async {
    _checkKey();

    try {
      final response = await _dio.get(
        '/recipes/complexSearch',
        queryParameters: {
          'apiKey': _apiKey.trim(),
          'sort': 'healthiness',
          'sortDirection': 'desc',
          'number': number,
          'offset': offset,
          'addRecipeInformation': true,
          'addRecipeNutrition': true,
          'instructionsRequired': true,
          if (type != null) 'type': type,
        },
      );

      final data = response.data;
      if (data is! Map || data['results'] is! List) {
        return RecipePage(recipes: const [], nextOffset: offset, total: 0);
      }

      final recipes = <RecipeSummary>[];
      for (final item in data['results'] as List) {
        if (item is! Map) continue;

        try {
          final recipe = RecipeSummary.fromJson(
            Map<String, dynamic>.from(item),
          );
          if (recipe.id != 0) recipes.add(recipe);
        } catch (_) {}
      }

      final rawCount = (data['results'] as List).length;
      final total = (data['totalResults'] as num?)?.toInt() ?? 0;

      return RecipePage(
        recipes: recipes,
        nextOffset: offset + rawCount,
        total: total,
      );
    } on DioException catch (e) {
      throw RecipeException(_messageFor(e));
    }
  }

  Future<HealthyRecipe> fetchRecipeDetails(int id) async {
    _checkKey();

    try {
      final response = await _dio.get(
        '/recipes/$id/information',
        queryParameters: {'apiKey': _apiKey.trim(), 'includeNutrition': true},
      );

      final data = response.data;
      if (data is! Map) {
        throw const RecipeException('Could not load the recipe.');
      }

      return HealthyRecipe.fromJson(Map<String, dynamic>.from(data));
    } on DioException catch (e) {
      throw RecipeException(_messageFor(e));
    }
  }

  String _messageFor(DioException e) {
    final status = e.response?.statusCode;

    if (status == 401 || status == 403) {
      return 'The Spoonacular API key is invalid.';
    }
    if (status == 402) {
      return 'The daily Spoonacular limit has been reached. Try again tomorrow.';
    }
    if (status == 429) {
      return 'Too many requests. Please wait a moment and try again.';
    }
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout) {
      return 'Connection timed out. Check your internet connection.';
    }
    if (e.type == DioExceptionType.connectionError) {
      return 'Could not connect. Check your internet connection.';
    }
    return 'Could not load the recipes. Please try again.';
  }
}
