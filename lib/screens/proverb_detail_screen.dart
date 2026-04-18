import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import '../widgets/share_bottom_sheet.dart';

/// Proverb detail screen (Screen 5 from Figma).
///
/// Shows:
/// - Kontigna text (large)
/// - KontaScript transliteration
/// - Amharic label + translation
/// - Category chip
/// - Meaning and Context section (if available)
/// - Action bar: Share, Copy, Listen (coming soon)
class ProverbDetailScreen extends ConsumerWidget {
  final int proverbId;

  const ProverbDetailScreen({super.key, required this.proverbId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final proverbsAsync = ref.watch(proverbsProvider);
    final favorites = ref.watch(favoritesProvider);

    return proverbsAsync.when(
      data: (proverbs) {
        final proverb = proverbs.firstWhere(
          (p) => p.id == proverbId,
          orElse: () => proverbs.first,
        );
        final isFav = favorites.contains(proverb.id);

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                // ─── Header ─────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 24, 0),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(AppIcons.back,
                            size: 24, color: AppColors.textSecondary),
                      ),
                      const SizedBox(width: 4),
                      Text('Proverb detail', style: AppTextStyles.screenTitle),
                      const Spacer(),
                      // Favorite button
                      GestureDetector(
                        onTap: () => ref
                            .read(favoritesProvider.notifier)
                            .toggle(proverb.id),
                        child: Icon(
                          isFav
                              ? AppIcons.heartFilled
                              : AppIcons.heartOutline,
                          color: isFav ? AppColors.gold : AppColors.textSecondary,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ),

                // ─── Content ────────────────────────────
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Primary Proverb Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border, width: 0.5),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // KONTIGNA Section
                              Text(
                                'KONTIGNA',
                                style: AppTextStyles.kontignaLabel.copyWith(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Hero(
                                tag: 'proverb_text_${proverb.id}',
                                child: Material(
                                  color: Colors.transparent,
                                  child: Text(
                                    proverb.konta,
                                    style: AppTextStyles.proverbKontaLarge.copyWith(
                                      fontSize: 22,
                                    ),
                                  ),
                                ),
                              ),
                              if (proverb.kontaScript.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Text(
                                  proverb.kontaScript,
                                  style: AppTextStyles.proverbScript.copyWith(
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                              
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Divider(color: AppColors.border, height: 1),
                              ),

                              // AMHARIC Section
                              Text(
                                'አማርኛ',
                                style: AppTextStyles.proverbAmharicSmall.copyWith(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                proverb.amharic,
                                style: AppTextStyles.proverbAmharic.copyWith(
                                  fontSize: 20,
                                ),
                              ),

                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 20),
                                child: Divider(color: AppColors.border, height: 1),
                              ),

                              // ENGLISH Section
                              Text(
                                'English',
                                style: AppTextStyles.kontignaLabel.copyWith(
                                  fontSize: 13,
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Coming soon',
                                style: AppTextStyles.body.copyWith(
                                  fontSize: 16,
                                  color: AppColors.textSecondary.withOpacity(0.8),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Meaning & Context Title
                        Text(
                          'Meaning and Context',
                          style: AppTextStyles.sectionTitle.copyWith(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Meaning Content Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.border, width: 0.5),
                          ),
                          child: Text(
                            proverb.hasMeaning ? proverb.meaning : 'Coming soon...',
                            style: AppTextStyles.meaningText.copyWith(
                              height: 1.6,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),

                // ─── Bottom Action Bar ──────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                  child: Row(
                    children: [
                      Expanded(
                        child: _actionButton(
                          icon: AppIcons.share,
                          label: 'Share',
                          onTap: () => showShareBottomSheet(context, proverb),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _actionButton(
                          icon: AppIcons.copy,
                          label: 'Copy',
                          onTap: () {
                            Clipboard.setData(ClipboardData(
                              text: '${proverb.konta}\n${proverb.amharic}\n— Konta Proverbs',
                            ));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: const Text('Copied to clipboard'),
                                backgroundColor: AppColors.surface,
                                behavior: SnackBarBehavior.floating,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _actionButton(
                          icon: AppIcons.listen,
                          label: 'Listen',
                          onTap: () {},
                          showComingSoon: true, // As per mockup
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => Scaffold(
        backgroundColor: AppColors.background,
        body: const Center(
          child: CircularProgressIndicator(
            color: AppColors.gold,
            strokeWidth: 2,
          ),
        ),
      ),
      error: (e, _) => Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Text('Error loading proverb', style: AppTextStyles.body),
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool showComingSoon = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border, width: 0.5),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColors.gold, size: 20),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: AppTextStyles.navLabel.copyWith(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          if (showComingSoon)
            Positioned(
              top: -6,
              right: -6,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  'Soon',
                  style: AppTextStyles.navLabel.copyWith(
                    fontSize: 8,
                    fontWeight: FontWeight.w900,
                    color: AppColors.background,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
