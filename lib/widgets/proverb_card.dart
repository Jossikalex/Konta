import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../models/proverb.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';

/// A proverb list item used in A-Z and category views.
///
/// Shows the Konta proverb text and Amharic translation underneath.
/// Tapping navigates to the proverb detail screen.
class ProverbCard extends ConsumerWidget {
  final Proverb proverb;
  final bool showDivider;

  const ProverbCard({
    super.key,
    required this.proverb,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(selectedLanguageProvider);

    return GestureDetector(
      onTap: () => context.push('/proverb/${proverb.id}'),
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Primary text (Konta or KontaScript based on language)
                      Hero(
                        tag: 'proverb_text_${proverb.id}',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            language == 'kontigna'
                                ? proverb.konta
                                : proverb.kontaScript,
                            style: AppTextStyles.proverbKonta.copyWith(
                              fontSize: 16,
                              height: 1.4,
                            ),
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Secondary text (Amharic translation)
                      Text(
                        proverb.amharic,
                        style: AppTextStyles.proverbAmharicSmall.copyWith(
                          color: AppColors.textSecondary.withOpacity(0.6),
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.gold.withOpacity(0.3),
                ),
              ],
            ),
            const SizedBox(height: 16),
            if (showDivider)
              Divider(
                color: AppColors.divider.withOpacity(0.5),
                thickness: 0.5,
                height: 1,
              ),
          ],
        ),
      ),
    );
  }
}
