import 'package:flutter/material.dart';

import '../../../viewmodels/healthy_recipes_viewmodel.dart';
import '../../../core/theme/app_colors.dart';

class MealTypeChips extends StatelessWidget {
  const MealTypeChips({
    super.key,
    required this.types,
    required this.selected,
    required this.enabled,
    required this.onSelected,
  });

  final List<MealTypeOption> types;
  final MealTypeOption selected;
  final bool enabled;
  final ValueChanged<MealTypeOption> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: types.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final type = types[index];
          final isSelected = type == selected;

          return Material(
            color: isSelected ? AppColors.primaryGreen : Colors.white,
            borderRadius: BorderRadius.circular(22),
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: enabled ? () => onSelected(type) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primaryGreen
                        : AppColors.primaryGreen.withOpacity(0.24),
                  ),
                ),
                child: Text(
                  '${type.emoji} ${type.label}',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: isSelected ? Colors.white : AppColors.darkGreen,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
