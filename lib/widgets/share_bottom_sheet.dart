import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../models/proverb.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Shows a share bottom sheet with Text/Image Card toggle
/// and share target icons (Telegram, WhatsApp, SMS, Copy Link, More).
void showShareBottomSheet(BuildContext context, Proverb proverb) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => _ShareSheet(proverb: proverb),
  );
}

class _ShareSheet extends StatefulWidget {
  final Proverb proverb;

  const _ShareSheet({required this.proverb});

  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  bool _isTextMode = true;

  String get _shareText {
    final p = widget.proverb;
    final buffer = StringBuffer();
    buffer.writeln(p.konta);
    if (p.kontaScript.isNotEmpty) buffer.writeln(p.kontaScript);
    if (p.amharic.isNotEmpty) buffer.writeln(p.amharic);
    buffer.writeln();
    buffer.writeln('— Konta Proverbs');
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.overlayLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Title
          Text('Share Proverb', style: AppTextStyles.screenTitle),
          const SizedBox(height: 16),

          // Proverb preview
          Text(
            widget.proverb.konta,
            style: AppTextStyles.proverbKonta,
          ),
          const SizedBox(height: 4),
          Text(
            widget.proverb.amharic,
            style: AppTextStyles.proverbAmharicSmall,
          ),
          const SizedBox(height: 4),
          Text(
            'Konta Proverbs',
            style: AppTextStyles.bodySmall.copyWith(fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 20),

          // Share as toggle
          Text('Share as', style: AppTextStyles.navLabel),
          const SizedBox(height: 8),
          Row(
            children: [
              _toggleButton('Text', _isTextMode, () {
                setState(() => _isTextMode = true);
              }),
              const SizedBox(width: 12),
              _toggleButton('Image Card', !_isTextMode, () {
                setState(() => _isTextMode = false);
              }),
            ],
          ),
          const SizedBox(height: 20),

          // Share targets
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _shareTarget(AppIcons.telegram, 'Telegram', () => _share()),
              _shareTarget(Icons.chat_rounded, 'WhatsApp', () => _share()),
              _shareTarget(Icons.sms_rounded, 'SMS', () => _share()),
              _shareTarget(Icons.link_rounded, 'Copy Link', () => _share()),
              _shareTarget(AppIcons.moreHoriz, 'More...', () => _share()),
            ],
          ),
          const SizedBox(height: 20),

          // Share Now button
          Center(
            child: GestureDetector(
              onTap: _share,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                decoration: BoxDecoration(
                  color: AppColors.gold,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Text(
                  'Share Now',
                  style: AppTextStyles.navLabel.copyWith(
                    color: AppColors.background,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Footer
          Center(
            child: Text(
              'Preserving Konta wisdom, one proverb at a time',
              style: AppTextStyles.footer,
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _toggleButton(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? AppColors.gold : AppColors.overlayLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: AppTextStyles.chipLabel.copyWith(
            color: isActive ? AppColors.background : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _shareTarget(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 53,
            height: 52,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: AppTextStyles.navLabel.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }

  Future<void> _share() async {
    await Share.share(_shareText);
    if (mounted) Navigator.pop(context);
  }
}
