import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/proverb_provider.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Search bar widget matching the Figma design.
///
/// Rounded container with search icon and hint text.
class SearchBarWidget extends ConsumerStatefulWidget {
  const SearchBarWidget({super.key});

  @override
  ConsumerState<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends ConsumerState<SearchBarWidget> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border, width: 0.5),
        ),
        child: TextField(
          controller: _controller,
          focusNode: _focusNode,
          style: AppTextStyles.navLabel.copyWith(fontSize: 16),
          onChanged: (value) {
            ref.read(searchQueryProvider.notifier).state = value;
          },
          decoration: InputDecoration(
            hintText: 'Search proverbs...',
            hintStyle: TextStyle(
              color: AppColors.searchHint.withValues(alpha: 0.35 * 255 / 255),
              fontSize: 17,
              fontWeight: FontWeight.w500,
            ),
            prefixIcon: const Icon(
              AppIcons.search,
              color: AppColors.searchHint,
              size: 22,
            ),
            suffixIcon: _controller.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(
                      AppIcons.close,
                      color: AppColors.textSecondary,
                      size: 20,
                    ),
                    onPressed: () {
                      _controller.clear();
                      ref.read(searchQueryProvider.notifier).state = '';
                      _focusNode.unfocus();
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ),
    );
  }
}
