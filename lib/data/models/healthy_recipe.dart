String cleanHtml(String html) {
  return html
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'")
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

double _toDouble(dynamic value) {
  if (value is num) return value.toDouble();
  return double.tryParse(value?.toString() ?? '') ?? 0;
}

int _toInt(dynamic value, {int fallback = 0}) {
  if (value is num) return value.toInt();
  return int.tryParse(value?.toString() ?? '') ?? fallback;
}

class RecipeIngredient {
  const RecipeIngredient({
    required this.name,
    required this.amount,
    required this.unit,
  });

  final String name;
  final double amount;
  final String unit;

  factory RecipeIngredient.fromJson(Map<String, dynamic> json) {
    Map<String, dynamic>? metric;
    final measures = json['measures'];
    if (measures is Map && measures['metric'] is Map) {
      metric = Map<String, dynamic>.from(measures['metric'] as Map);
    }

    final metricAmount = metric == null ? 0.0 : _toDouble(metric['amount']);

    return RecipeIngredient(
      name: (json['nameClean'] ?? json['name'] ?? json['originalName'] ?? '')
          .toString()
          .trim(),
      amount: metricAmount > 0 ? metricAmount : _toDouble(json['amount']),
      unit:
          (metricAmount > 0
                  ? (metric?['unitShort'] ?? '')
                  : (json['unit'] ?? ''))
              .toString()
              .trim(),
    );
  }

  RecipeIngredient scaled(double factor) =>
      RecipeIngredient(name: name, amount: amount * factor, unit: unit);

  String get quantityText {
    if (amount <= 0) return '';

    final rounded = amount.roundToDouble();
    final number = (amount - rounded).abs() < 0.01
        ? rounded.toInt().toString()
        : amount >= 10
        ? amount.toStringAsFixed(0)
        : amount.toStringAsFixed(2).replaceFirst(RegExp(r'0+$'), '');

    final cleanNumber = number.endsWith('.')
        ? number.substring(0, number.length - 1)
        : number;

    return unit.isEmpty ? cleanNumber : '$cleanNumber $unit';
  }

  String get displayName =>
      name.isEmpty ? name : name[0].toUpperCase() + name.substring(1);
}

class RecipeStep {
  const RecipeStep({required this.number, required this.text, this.section});

  final int number;
  final String text;

  final String? section;
}

class RecipeNutrition {
  const RecipeNutrition({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  static const empty = RecipeNutrition(
    calories: 0,
    protein: 0,
    carbs: 0,
    fat: 0,
  );

  factory RecipeNutrition.fromJson(dynamic json) {
    if (json is! Map || json['nutrients'] is! List) return empty;

    double find(String name) {
      for (final item in json['nutrients'] as List) {
        if (item is Map && item['name'] == name) {
          return _toDouble(item['amount']);
        }
      }
      return 0;
    }

    return RecipeNutrition(
      calories: find('Calories'),
      protein: find('Protein'),
      carbs: find('Carbohydrates'),
      fat: find('Fat'),
    );
  }
}

class HealthyRecipe {
  const HealthyRecipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.readyInMinutes,
    required this.servings,
    required this.healthScore,
    required this.summary,
    required this.ingredients,
    required this.steps,
    required this.nutrition,
  });

  final int id;
  final String title;
  final String? imageUrl;
  final int readyInMinutes;
  final int servings;
  final double healthScore;
  final String summary;
  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;
  final RecipeNutrition nutrition;

  factory HealthyRecipe.fromJson(Map<String, dynamic> json) {
    final ingredients = <RecipeIngredient>[];
    final rawIngredients = json['extendedIngredients'];
    if (rawIngredients is List) {
      for (final item in rawIngredients) {
        if (item is Map) {
          final ingredient = RecipeIngredient.fromJson(
            Map<String, dynamic>.from(item),
          );
          if (ingredient.name.isNotEmpty) ingredients.add(ingredient);
        }
      }
    }

    final image = (json['image'] ?? '').toString().trim();

    return HealthyRecipe(
      id: _toInt(json['id']),
      title: (json['title'] ?? 'Healthy recipe').toString().trim(),
      imageUrl: image.isEmpty ? null : image,
      readyInMinutes: _toInt(json['readyInMinutes']),
      servings: _toInt(json['servings'], fallback: 1).clamp(1, 100).toInt(),
      healthScore: _toDouble(json['healthScore']),
      summary: cleanHtml((json['summary'] ?? '').toString()),
      ingredients: ingredients,
      steps: _parseSteps(json),
      nutrition: RecipeNutrition.fromJson(json['nutrition']),
    );
  }

  String get shortSummary {
    final parts = summary.split(RegExp(r'(?<=[.!?])\s+'));
    return parts.take(2).join(' ').trim();
  }

  static List<RecipeStep> _parseSteps(Map<String, dynamic> json) {
    final steps = <RecipeStep>[];

    final analyzed = json['analyzedInstructions'];
    if (analyzed is List) {
      for (final group in analyzed) {
        if (group is! Map) continue;

        final sectionName = (group['name'] ?? '').toString().trim();
        final list = group['steps'];
        if (list is! List) continue;

        var isFirstInGroup = true;
        for (final item in list) {
          if (item is! Map) continue;

          final text = (item['step'] ?? '').toString().trim();
          if (text.isEmpty) continue;

          steps.add(
            RecipeStep(
              number: steps.length + 1,
              text: text,
              section: isFirstInGroup && sectionName.isNotEmpty
                  ? sectionName
                  : null,
            ),
          );
          isFirstInGroup = false;
        }
      }
    }

    if (steps.isEmpty) {
      final raw = cleanHtml((json['instructions'] ?? '').toString());
      for (final sentence in raw.split(RegExp(r'(?<=[.!?])\s+'))) {
        final text = sentence.trim();
        if (text.length < 3) continue;
        steps.add(RecipeStep(number: steps.length + 1, text: text));
      }
    }

    return steps;
  }
}

class RecipeSummary {
  const RecipeSummary({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.readyInMinutes,
    required this.healthScore,
    required this.calories,
  });

  final int id;
  final String title;
  final String? imageUrl;
  final int readyInMinutes;
  final double healthScore;

  final double calories;

  factory RecipeSummary.fromJson(Map<String, dynamic> json) {
    final image = (json['image'] ?? '').toString().trim();

    return RecipeSummary(
      id: _toInt(json['id']),
      title: (json['title'] ?? 'Healthy recipe').toString().trim(),
      imageUrl: image.isEmpty ? null : image,
      readyInMinutes: _toInt(json['readyInMinutes']),
      healthScore: _toDouble(json['healthScore']),
      calories: RecipeNutrition.fromJson(json['nutrition']).calories,
    );
  }
}

class RecipePage {
  const RecipePage({
    required this.recipes,
    required this.nextOffset,
    required this.total,
  });

  final List<RecipeSummary> recipes;

  final int nextOffset;

  final int total;

  bool get hasMore => nextOffset < total;
}
