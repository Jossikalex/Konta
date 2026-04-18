import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:azlistview/azlistview.dart';
import '../models/proverb.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import '../widgets/proverb_card.dart';
import '../widgets/language_toggle.dart';
import '../widgets/category_chips.dart';
import '../widgets/search_bar_widget.dart';

/// A-Z proverb list items wrapping [ISuspensionBean] for azlistview indexing.
class _ProverbAZItem extends ISuspensionBean {
  final Proverb proverb;

  _ProverbAZItem(this.proverb);

  @override
  String getSuspensionTag() => proverb.groupLetter;
}

/// A-Z scrollable proverb list (Screen 2 from Figma).
///
/// Features:
/// - Sticky letter headers (A, B, C...)
/// - Right-side A-Z index bar
/// - Language toggle & category chips at the top
/// - Search bar
/// - Optional initial category filter
class ProverbsAZScreen extends ConsumerWidget {
  final String? initialCategory;

  const ProverbsAZScreen({super.key, this.initialCategory});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Set initial category if provided
    if (initialCategory != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(selectedCategoryProvider.notifier).state =
            initialCategory!.toLowerCase();
      });
    }

    final filteredAsync = ref.watch(filteredProverbsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Opacity(
                      opacity: 0.55,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: AppColors.overlayLight,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: const Icon(
                          AppIcons.back,
                          size: 20,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text('Proverbs A-Z', style: AppTextStyles.screenTitle),
                  const Spacer(),
                  // Language toggle compact
                  const LanguageToggle(),
                ],
              ),
            ),

            // ─── Search Bar ──────────────────────────────
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: SearchBarWidget(),
            ),

            // ─── Category Chips ──────────────────────────
            const Padding(
              padding: EdgeInsets.only(top: 12),
              child: CategoryChips(),
            ),

            const SizedBox(height: 8),

            // ─── A-Z List ────────────────────────────────
            Expanded(
              child: filteredAsync.when(
                data: (proverbs) {
                  if (proverbs.isEmpty) {
                    return Center(
                      child: Text(
                        'No proverbs found',
                        style: AppTextStyles.body,
                      ),
                    );
                  }

                  // Create AZ items and sort
                  final items = proverbs
                      .map((p) => _ProverbAZItem(p))
                      .toList();
                  SuspensionUtil.sortListBySuspensionTag(items);
                  SuspensionUtil.setShowSuspensionStatus(items);

                  return AzListView(
                    data: items,
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Sticky letter header
                          if (item.isShowSuspension)
                            _buildHeader(item.getSuspensionTag()),
                          ProverbCard(
                            proverb: item.proverb,
                            showDivider: true,
                          ),
                        ],
                      );
                    },
                    // Right-side index bar
                    indexBarData: SuspensionUtil.getTagIndexList(items),
                    indexBarOptions: IndexBarOptions(
                      needRebuild: true,
                      selectTextStyle: AppTextStyles.azSidebar.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                      ),
                      textStyle: AppTextStyles.azSidebar,
                      indexHintAlignment: Alignment.centerRight,
                      indexHintOffset: const Offset(-20, 0),
                      indexHintDecoration: const BoxDecoration(
                        color: AppColors.gold,
                        shape: BoxShape.circle,
                      ),
                      indexHintTextStyle: AppTextStyles.azHeader.copyWith(
                        color: AppColors.background,
                        fontSize: 18,
                      ),
                    ),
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
                    'Error loading proverbs',
                    style: AppTextStyles.body,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(String tag) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(tag, style: AppTextStyles.azHeader),
          const SizedBox(height: 4),
          Divider(color: AppColors.divider, thickness: 1, height: 1),
        ],
      ),
    );
  }
}
