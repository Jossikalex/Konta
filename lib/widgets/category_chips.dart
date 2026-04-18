import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';

/// Horizontal scrollable category filter chips.
///
/// Shows: All, Life, Work, Community, Wisdom, Spirituality, Character
class CategoryChips extends ConsumerWidget {
  const CategoryChips({super.key});

  static const _categories = [
    'All',
    'Life',
    'Work',
    'Community',
    'Wisdom',
    'Spirituality',
    'Character',
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedCategoryProvider);

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final cat = _categories[index];
          final isSelected =
              selected.toLowerCase() == cat.toLowerCase();

          return GestureDetector(
            onTap: () {
              ref.read(selectedCategoryProvider.notifier).state =
                  cat.toLowerCase();
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.gold
                    : AppColors.overlayLight,
                borderRadius: BorderRadius.circular(20),
                border: isSelected
                    ? null
                    : Border.all(color: AppColors.border, width: 0.5),
              ),
              child: Text(
                cat,
                style: AppTextStyles.chipLabel.copyWith(
                  color: isSelected
                      ? AppColors.background
                      : AppColors.textNav,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
