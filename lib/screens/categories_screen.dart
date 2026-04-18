import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../widgets/category_grid_tile.dart';

/// Categories screen — full-screen grid of all 7 categories.
///
/// Each tile navigates to the A-Z list filtered by that category.
class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const _categoryData = [
    {'title': 'Life', 'key': 'life'},
    {'title': 'Work', 'key': 'work'},
    {'title': 'Community', 'key': 'community'},
    {'title': 'Character', 'key': 'character'},
    {'title': 'Nature', 'key': 'nature'},
    {'title': 'Spirituality', 'key': 'spirituality'},
    {'title': 'Wisdom', 'key': 'wisdom'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Categories', style: AppTextStyles.appTitle),
                GestureDetector(
                  onTap: () => context.push('/proverbs-az'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: AppColors.gold,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'View All A-Z',
                      style: AppTextStyles.chipLabel.copyWith(
                        color: AppColors.background,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.3,
              ),
              itemCount: _categoryData.length,
              itemBuilder: (context, index) {
                final cat = _categoryData[index];
                return CategoryGridTile(
                  title: cat['title']!,
                  category: cat['key']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
