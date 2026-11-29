import 'package:flutter/material.dart';

import '../../../data/models/healthy_recipe.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';

class RecipeNutritionGrid extends StatelessWidget {
  const RecipeNutritionGrid({super.key, required this.nutrition});

  final RecipeNutrition nutrition;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionLabel('Per serving', '📊'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _NutritionTile(
                title: 'Calories',
                value: nutrition.calories.toStringAsFixed(0),
                unit: 'kcal',
                emoji: '🔥',
                color: AppColors.secondaryGreenText,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _NutritionTile(
                title: 'Protein',
                value: nutrition.protein.toStringAsFixed(0),
                unit: 'g',
                emoji: '🥚',
                color: AppColors.terracotta,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _NutritionTile(
                title: 'Carbs',
                value: nutrition.carbs.toStringAsFixed(0),
                unit: 'g',
                emoji: '🌾',
                color: AppColors.primaryGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _NutritionTile(
                title: 'Fat',
                value: nutrition.fat.toStringAsFixed(0),
                unit: 'g',
                emoji: '🥑',
                color: AppColors.gold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _NutritionTile extends StatelessWidget {
  const _NutritionTile({
    required this.title,
    required this.value,
    required this.unit,
    required this.emoji,
    required this.color,
  });

  final String title;
  final String value;
  final String unit;
  final String emoji;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: homeCardDecoration(radius: 21, accent: color),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(13),
            ),
            alignment: Alignment.center,
            child: Text(emoji, style: const TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.secondaryGreenText,
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text.rich(
                    TextSpan(
                      text: value,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                        color: color,
                      ),
                      children: [
                        TextSpan(
                          text: ' $unit',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.secondaryGreenText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.title, this.emoji);

  final String title;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Text(
      '$title $emoji',
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w900,
        color: AppColors.darkGreen,
      ),
    );
  }
}
