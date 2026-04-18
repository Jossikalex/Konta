import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';
import '../widgets/settings_tile.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// About / Settings screen (Screen 4 from Figma).
///
/// Menu items:
/// - Acknowledgements
/// - Konta Language Guide
/// - About the Developer
/// - Privacy Policy
/// - Rate and Review
/// - Share App
///
/// Footer: Version + Download from Play Store
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header: Premium Banner ──────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 48, 24, 32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.surfaceLight.withOpacity(0.5),
                    AppColors.background,
                  ],
                ),
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.gold.withOpacity(0.3),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: const Icon(
                      AppIcons.acknowledgements, // Placeholder for App Logo
                      color: AppColors.gold,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text('Konta Proverbs', style: AppTextStyles.appTitle),
                  Text(
                    'Heritage in your hands',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textSecondary.withOpacity(0.6),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Text('SETTINGS', style: AppTextStyles.sectionLabel),
            ),

            const SizedBox(height: 8),

            // Menu items
            SettingsTile(
              icon: AppIcons.acknowledgements,
              label: 'Acknowledgements',
              onTap: () => context.push('/acknowledgements'),
            ),

            _divider(),

            SettingsTile(
              icon: AppIcons.languageGuide,
              label: 'Konta language guide',
              onTap: () => context.push('/language-guide'),
            ),

            _divider(),

            SettingsTile(
              icon: AppIcons.developer,
              label: 'About the Developer',
              onTap: () => context.push('/about-developer'),
            ),

            _divider(),

            SettingsTile(
              icon: AppIcons.privacy,
              label: 'Privacy Policy',
              onTap: () => _launchUrl('https://example.com/privacy'),
            ),

            _divider(),

            SettingsTile(
              icon: AppIcons.rateReview,
              label: 'Rate and Review',
              onTap: () => _launchUrl('https://play.google.com/store/apps/details?id=com.example.kontaproverb'),
            ),

            _divider(),

            SettingsTile(
              icon: AppIcons.shareApp,
              label: 'Share App',
              onTap: () => Share.share('Check out Konta Proverbs! Explore the wisdom of the Konta people in three languages. Download now at: https://play.google.com/store/apps/details?id=com.example.kontaproverb'),
              trailing: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    AppIcons.chevronRight,
                    color: AppColors.textSecondary,
                    size: 24,
                  ),
                  Text(
                    'Download from Play Store',
                    style: AppTextStyles.bodySmall.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),

            // Version
            const SizedBox(height: 32),
            Center(
              child: Text(
                'Konta proverbs v1.0.0',
                style: AppTextStyles.version,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Divider(
        color: AppColors.divider,
        thickness: 0.5,
        height: 0,
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }
}
