import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Category grid tile for the Home screen.
///
/// Displays a category icon in a rounded card with label below.
class CategoryGridTile extends StatelessWidget {
  final String title;
  final String category;

  const CategoryGridTile({
    super.key,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/proverbs-az?category=${category.toLowerCase()}'),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              AppIcons.categoryIcon(category),
              size: 32,
              color: AppColors.gold,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextStyles.categoryTitle,
            ),
          ],
        ),
      ),
    );
  }
}
