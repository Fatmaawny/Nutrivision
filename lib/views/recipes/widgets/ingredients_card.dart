import 'package:flutter/material.dart';

import '../../../data/models/healthy_recipe.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_decorations.dart';

class IngredientsCard extends StatelessWidget {
  const IngredientsCard({
    super.key,
    required this.ingredients,
    required this.servings,
    required this.onServingsChanged,
  });

  final List<RecipeIngredient> ingredients;
  final int servings;

  final ValueChanged<int> onServingsChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
      decoration: homeCardDecoration(radius: 24, accent: AppColors.terracotta),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Ingredients 🧂',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: AppColors.darkGreen,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${ingredients.length} items',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.secondaryGreenText,
                      ),
                    ),
                  ],
                ),
              ),
              _ServingsStepper(
                servings: servings,
                onChanged: onServingsChanged,
              ),
            ],
          ),
          const SizedBox(height: 10),
          for (var i = 0; i < ingredients.length; i++) ...[
            if (i > 0)
              Divider(height: 1, color: AppColors.terracotta.withOpacity(0.14)),
            _IngredientRow(ingredient: ingredients[i]),
          ],
        ],
      ),
    );
  }
}

class _IngredientRow extends StatelessWidget {
  const _IngredientRow({required this.ingredient});

  final RecipeIngredient ingredient;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 5, right: 10),
            decoration: const BoxDecoration(
              color: AppColors.terracotta,
              shape: BoxShape.circle,
            ),
          ),
          Expanded(
            child: Text(
              ingredient.displayName,
              style: const TextStyle(
                fontSize: 14,
                height: 1.3,
                fontWeight: FontWeight.w600,
                color: AppColors.darkGreen,
              ),
            ),
          ),
          if (ingredient.quantityText.isNotEmpty) ...[
            const SizedBox(width: 12),
            Text(
              ingredient.quantityText,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: AppColors.primaryGreen,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ServingsStepper extends StatelessWidget {
  const _ServingsStepper({required this.servings, required this.onChanged});

  final int servings;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.mint.withOpacity(0.6),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepButton(icon: Icons.remove, onTap: () => onChanged(-1)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '$servings',
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: AppColors.darkGreen,
              ),
            ),
          ),
          _StepButton(icon: Icons.add, onTap: () => onChanged(1)),
        ],
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryGreen,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 30,
          height: 30,
          child: Icon(icon, size: 17, color: Colors.white),
        ),
      ),
    );
  }
}
