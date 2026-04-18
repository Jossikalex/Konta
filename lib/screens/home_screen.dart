import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/language_toggle.dart';
import '../widgets/category_chips.dart';
import '../widgets/proverb_of_day_card.dart';
import '../widgets/category_grid_tile.dart';

/// Home screen matching Screen 1 from Figma.
///
/// Layout:
/// - Title + Settings gear
/// - Search bar
/// - Language toggle (Kontigna / Amharic)
/// - Category chips
/// - Proverb of the Day card
/// - Categories grid (7 items in 2-column layout)
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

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
  Widget build(BuildContext context, WidgetRef ref) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // ─── Header: Title + Settings ────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Konta Proverbs', style: AppTextStyles.appTitle),
                  GestureDetector(
                    onTap: () => context.push('/about'),
                    child: Opacity(
                      opacity: 0.55,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: AppColors.overlayLight,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppColors.border, width: 1),
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          AppIcons.settings,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Search Bar ──────────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 16),
              child: SearchBarWidget(),
            ),
          ),

          // ─── Language Toggle ──────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: LanguageToggle(),
            ),
          ),

          // ─── Category Chips ──────────────────────────────
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 16),
              child: CategoryChips(),
            ),
          ),

          // ─── Proverb of the Day Label ────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
              child: Text(
                'PROVERB OF THE DAY',
                style: AppTextStyles.goldLabel,
              ),
            ),
          ),

          // ─── Proverb of the Day Card ─────────────────────
          const SliverToBoxAdapter(
            child: ProverbOfDayCard(),
          ),

          // ─── Categories Label ────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
              child: Text(
                'CATEGORIES',
                style: AppTextStyles.sectionLabel,
              ),
            ),
          ),

          // ─── Categories Grid ─────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 1.3,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final cat = _categoryData[index];
                  return CategoryGridTile(
                    title: cat['title']!,
                    category: cat['key']!,
                  );
                },
                childCount: _categoryData.length,
              ),
            ),
          ),

          // Bottom spacing
          const SliverToBoxAdapter(
            child: SizedBox(height: 24),
          ),
        ],
      ),
    );
  }
}
