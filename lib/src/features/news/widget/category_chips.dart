import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/models/category_model.dart';
import '../controller/selected_category/selected_category_controller.dart';

class CategoryChips extends StatelessWidget {
  final NewsCategory? selected;
  final ValueChanged<NewsCategory?> onSelected;

  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: newsCategories.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = newsCategories[index];
          final isSelected = selected == category;

          return FilterChip(
            label: Text(category.nameKey.tr()),
            selected: isSelected,
            onSelected: (_) => onSelected(isSelected ? null : category),
            backgroundColor: theme.cardColor,
            selectedColor: AppColors.blue,
            labelStyle: TextStyle(
              color: isSelected ? Colors.white : theme.textTheme.bodyMedium?.color,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
            side: BorderSide(
              color: isSelected ? AppColors.blue : theme.dividerColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            showCheckmark: false,
            padding: const EdgeInsets.symmetric(horizontal: 4),
          );
        },
      ),
    );
  }
}
