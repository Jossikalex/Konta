import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// About the Developer screen.
/// 
/// Refined with premium gradients and properly wired social links.
class AboutDeveloperScreen extends StatelessWidget {
  const AboutDeveloperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // ─── Background Decoration ────────────────────
          Positioned(
            right: -100,
            top: -100,
            child: Opacity(
              opacity: 0.05,
              child: Icon(
                AppIcons.developer,
                size: 400,
                color: Colors.white,
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // ─── Header ─────────────────────────────
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          child: Opacity(
                            opacity: 0.55,
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(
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
                        Text('Developer', style: AppTextStyles.screenTitle),
                      ],
                    ),
                  ),

                  const SizedBox(height: 48),

                  // ─── Profile Section ────────────────────
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const RadialGradient(
                        colors: [AppColors.surfaceLight, AppColors.surface],
                      ),
                      border: Border.all(
                        color: AppColors.gold.withOpacity(0.4),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/dev_photo.png',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => const Icon(
                          Icons.person_rounded,
                          size: 64,
                          color: AppColors.gold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text(
                    'Yosef Alemayehu',
                    style: AppTextStyles.appTitle.copyWith(fontSize: 28),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.gold.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'SOFTWARE ENGINEER & DEVELOPER',
                      style: AppTextStyles.goldLabel.copyWith(
                        fontSize: 10,
                        letterSpacing: 2,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // ─── Bio ────────────────────────────────
                  Text(
                    'A software explorer from the Konta community, dedicated to preserving Ethiopian heritage through modern technology. Yosef builds tools that bring ancestral wisdom to the digital forefront.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.body.copyWith(
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 48),

                  // ─── Connect ────────────────────────────
                  Text(
                    'CONNECT',
                    style: AppTextStyles.sectionLabel.copyWith(letterSpacing: 2),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _socialItem(
                        icon: AppIcons.email,
                        label: 'Email',
                        onTap: () => _launchUrl(context, 'mailto:Jossikalexsoft@gmail.com'),
                      ),
                      _socialItem(
                        icon: AppIcons.gitHub,
                        label: 'GitHub',
                        onTap: () => _launchUrl(context, 'https://github.com/Jossikalex'),
                      ),
                      _socialItem(
                        icon: AppIcons.telegram,
                        label: 'Telegram',
                        onTap: () => _launchUrl(context, 'https://t.me/Yosef_alemayehu'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 64),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.border, width: 1),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 8),
          Text(label, style: AppTextStyles.bodySmall.copyWith(fontSize: 12)),
        ],
      ),
    );
  }

  Future<void> _launchUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    try {
      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not launch $url')),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: Could not find an app to handle this link')),
        );
      }
    }
  }
}
