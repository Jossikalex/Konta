import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';

/// Language toggle widget: Kontigna / Amharic.
///
/// Shows a green dot indicator next to the selected language.
class LanguageToggle extends ConsumerWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLang = ref.watch(selectedLanguageProvider);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildTab(
          context: context,
          ref: ref,
          label: 'Kontigna',
          value: 'kontigna',
          isSelected: currentLang == 'kontigna',
          useLatin: true,
        ),
        const SizedBox(width: 16),
        _buildTab(
          context: context,
          ref: ref,
          label: 'አማርኛ',
          value: 'amharic',
          isSelected: currentLang == 'amharic',
          useLatin: false,
        ),
      ],
    );
  }

  Widget _buildTab({
    required BuildContext context,
    required WidgetRef ref,
    required String label,
    required String value,
    required bool isSelected,
    required bool useLatin,
  }) {
    return GestureDetector(
      onTap: () => ref.read(selectedLanguageProvider.notifier).state = value,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isSelected) ...[
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: AppColors.greenDot,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: useLatin
                ? AppTextStyles.kontignaLabel.copyWith(
                    fontSize: isSelected ? 16 : 13,
                    color: isSelected
                        ? AppColors.textNav
                        : AppColors.textSecondary,
                  )
                : TextStyle(
                    fontSize: isSelected ? 14 : 11,
                    fontWeight: FontWeight.w700,
                    color: isSelected
                        ? AppColors.textNav
                        : AppColors.textSecondary,
                    letterSpacing: -0.5,
                  ),
          ),
        ],
      ),
    );
  }
}
