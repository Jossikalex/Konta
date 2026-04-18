import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import '../widgets/proverb_card.dart';

/// Favourites screen showing bookmarked proverbs.
///
/// Displays a list of proverbs the user has favorited.
/// Shows an empty state illustration when no favorites exist.
class FavouritesScreen extends ConsumerWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoritesAsync = ref.watch(favoriteProverbsProvider);

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
            child: Text('Favourites', style: AppTextStyles.appTitle),
          ),

          // Content
          Expanded(
            child: favoritesAsync.when(
              data: (favorites) {
                if (favorites.isEmpty) {
                  return _buildEmptyState();
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {
                    return ProverbCard(
                      proverb: favorites[index],
                      showDivider: index < favorites.length - 1,
                    );
                  },
                );
              },
              loading: () => const Center(
                child: CircularProgressIndicator(
                  color: AppColors.gold,
                  strokeWidth: 2,
                ),
              ),
              error: (e, _) => Center(
                child: Text(
                  'Error loading favorites',
                  style: AppTextStyles.body,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            AppIcons.heartOutline,
            size: 64,
            color: AppColors.textSecondary.withValues(alpha: 0.3 * 255),
          ),
          const SizedBox(height: 16),
          Text(
            'No favourites yet',
            style: AppTextStyles.sectionTitle.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tap the heart icon on any proverb\nto save it here',
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall,
          ),
        ],
      ),
    );
  }
}
