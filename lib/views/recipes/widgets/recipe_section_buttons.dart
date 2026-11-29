import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../viewmodels/recipe_details_viewmodel.dart';

class RecipeSectionButtons extends StatelessWidget {
  const RecipeSectionButtons({
    super.key,
    required this.selected,
    required this.ingredientsCount,
    required this.stepsCount,
    required this.onSelected,
  });

  final RecipeSection? selected;
  final int ingredientsCount;
  final int stepsCount;
  final ValueChanged<RecipeSection> onSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SectionButton(
            icon: Icons.shopping_basket_rounded,
            title: 'Ingredients',
            subtitle: '$ingredientsCount items',
            color: AppColors.terracotta,
            isSelected: selected == RecipeSection.ingredients,
            onTap: ingredientsCount == 0
                ? null
                : () => onSelected(RecipeSection.ingredients),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _SectionButton(
            icon: Icons.menu_book_rounded,
            title: 'Preparation',
            subtitle: '$stepsCount steps',
            color: AppColors.primaryGreen,
            isSelected: selected == RecipeSection.steps,
            onTap: stepsCount == 0
                ? null
                : () => onSelected(RecipeSection.steps),
          ),
        ),
      ],
    );
  }
}

class _SectionButton extends StatelessWidget {
  const _SectionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(22);
    final foreground = isSelected ? Colors.white : AppColors.darkGreen;
    final secondary = isSelected
        ? Colors.white.withOpacity(0.85)
        : AppColors.secondaryGreenText;

    return Opacity(
      opacity: onTap == null ? 0.45 : 1,
      child: Material(
        color: isSelected ? color : Colors.white,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(
                color: isSelected ? color : color.withOpacity(0.35),
                width: 1.4,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(isSelected ? 0.22 : 0.06),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 24, color: isSelected ? Colors.white : color),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: foreground,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: secondary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
