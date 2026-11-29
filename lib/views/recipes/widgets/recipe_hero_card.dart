import 'package:flutter/material.dart';

import '../../../data/models/healthy_recipe.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';

class RecipeHeroCard extends StatelessWidget {
  const RecipeHeroCard({super.key, required this.recipe});

  final HealthyRecipe recipe;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: homeCardDecoration(radius: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: _RecipeImage(url: recipe.imageUrl),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe.title,
                  style: const TextStyle(
                    fontSize: 21,
                    height: 1.25,
                    fontWeight: FontWeight.w900,
                    color: AppColors.darkGreen,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (recipe.readyInMinutes > 0)
                      _InfoChip(
                        icon: Icons.schedule_rounded,
                        label: '${recipe.readyInMinutes} min',
                        color: AppColors.terracotta,
                      ),
                    _InfoChip(
                      icon: Icons.people_alt_outlined,
                      label:
                          '${recipe.servings} ${recipe.servings == 1 ? 'serving' : 'servings'}',
                      color: AppColors.primaryGreen,
                    ),
                    if (recipe.healthScore > 0)
                      _InfoChip(
                        icon: Icons.favorite_rounded,
                        label: 'Health score ${recipe.healthScore.round()}',
                        color: AppColors.gold,
                      ),
                  ],
                ),
                if (recipe.shortSummary.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    recipe.shortSummary,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                      color: AppColors.secondaryGreenText,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeImage extends StatelessWidget {
  const _RecipeImage({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: AppColors.mint,
      alignment: Alignment.center,
      child: const Icon(
        Icons.restaurant_rounded,
        size: 48,
        color: AppColors.primaryGreen,
      ),
    );

    if (url == null) return placeholder;

    return Image.network(
      url!,
      fit: BoxFit.cover,
      webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
      loadingBuilder: (context, child, progress) =>
          progress == null ? child : placeholder,
      errorBuilder: (context, error, stackTrace) => placeholder,
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: AppColors.darkGreen,
            ),
          ),
        ],
      ),
    );
  }
}
