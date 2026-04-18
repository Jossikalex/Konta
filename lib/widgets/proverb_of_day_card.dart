import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/proverb.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import 'share_bottom_sheet.dart';

/// Featured "Proverb of the Day" card on the Home screen.
///
/// Shows the proverb in [konta] with Amharic below,
/// plus share and favorite action buttons.
class ProverbOfDayCard extends ConsumerWidget {
  const ProverbOfDayCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proverbAsync = ref.watch(proverbOfTheDayProvider);

    return proverbAsync.when(
      data: (proverb) => _buildCard(context, ref, proverb),
      loading: () => _buildSkeleton(),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  Widget _buildCard(BuildContext context, WidgetRef ref, Proverb proverb) {
    final favorites = ref.watch(favoritesProvider);
    final isFav = favorites.contains(proverb.id);

    return GestureDetector(
      onTap: () => context.push('/proverb/${proverb.id}'),
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(horizontal: 24),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const RadialGradient(
                center: Alignment.topLeft,
                radius: 1.5,
                colors: [
                  Color(0xFF334D58), // AppColors.surfaceLight
                  AppColors.surface,
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.gold.withOpacity(0.2),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Quote watermark (using an icon)
                Row(
                  children: [
                    Icon(
                      Icons.format_quote_rounded,
                      color: AppColors.gold.withOpacity(0.35),
                      size: 32,
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.gold.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        proverb.category.toUpperCase(),
                        style: AppTextStyles.goldLabel.copyWith(fontSize: 10),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Konta proverb text
                Hero(
                  tag: 'proverb_text_${proverb.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: Text(
                      proverb.konta,
                      style: AppTextStyles.proverbKontaLarge,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Amharic translation
                Text(
                  proverb.amharic,
                  style: AppTextStyles.proverbAmharicSmall.copyWith(
                    color: AppColors.textSecondary.withOpacity(0.7),
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 20),

                // Action buttons row
                Row(
                  children: [
                    const Spacer(),
                    _circleButton(
                      icon: AppIcons.share,
                      onTap: () => showShareBottomSheet(context, proverb),
                    ),
                    const SizedBox(width: 12),
                    _circleButton(
                      icon: isFav
                          ? AppIcons.heartFilled
                          : AppIcons.heartOutline,
                      onTap: () => ref
                          .read(favoritesProvider.notifier)
                          .toggle(proverb.id),
                      color: isFav ? AppColors.gold : null,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Opacity(
        opacity: 0.55,
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.overlayLight,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 18,
            color: color ?? Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildSkeleton() {
    return Container(
      width: double.infinity,
      height: 140,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Center(
        child: CircularProgressIndicator(
          color: AppColors.gold,
          strokeWidth: 2,
        ),
      ),
    );
  }
}
