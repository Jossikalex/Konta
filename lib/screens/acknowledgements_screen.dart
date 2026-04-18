import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Acknowledgements screen (Screen 6 from Figma).
///
/// Displays gratitude to the Konta community elders, contributors,
/// and supporters of the project.
class AcknowledgementsScreen extends StatelessWidget {
  const AcknowledgementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Decorative Background Icon
            Positioned(
              right: -40,
              top: 100,
              child: Opacity(
                opacity: 0.03,
                child: Icon(
                  AppIcons.acknowledgements,
                  size: 280,
                  color: AppColors.gold,
                ),
              ),
            ),
            SingleChildScrollView(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Header ─────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Opacity(
                        opacity: 0.55,
                        child: Container(
                          width: 44,
                          height: 43,
                          decoration: BoxDecoration(
                            color: AppColors.overlayLight,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(AppIcons.back,
                              size: 20, color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text('Acknowledgements',
                        style: AppTextStyles.screenTitle),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // ─── Heart Icon ─────────────────────────
              Center(
                child: Opacity(
                  opacity: 0.55,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.overlayLight,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      AppIcons.acknowledgements,
                      size: 28,
                      color: AppColors.gold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ─── Thank You Title ────────────────────
              Center(
                child: Text(
                  'Thank You',
                  style: AppTextStyles.sectionTitle.copyWith(fontSize: 22),
                ),
              ),

              const SizedBox(height: 24),

              // ─── Main Text ──────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'We extend our deepest gratitude to the Konta community elders and cultural keepers who have preserved these proverbs through countless generations, passing down wisdom from one voice to the next.\n\n'
                  'Our heartfelt thanks to every contributor who helped collect and translate these proverbs, bridging languages and ensuring their meaning endures.\n\n'
                  'And to everyone supporting the preservation of the Konta language and culture — your dedication keeps this heritage alive for future generations.',
                  style: AppTextStyles.body,
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 32),

              // ─── Special Thanks ─────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text(
                  'Special Thanks',
                  style: AppTextStyles.sectionTitle,
                ),
              ),

              const SizedBox(height: 16),

              // Bullet points
              _bulletPoint('Konta community elders & storytellers'),
              _bulletPoint('Language translators & cultural advisors'),
              _bulletPoint('Beta testers & early supporters'),

              const SizedBox(height: 48),
            ],
          ),
        ),
      ],
    ),
  ),
);
  }

  Widget _bulletPoint(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 10,
            height: 10,
            margin: const EdgeInsets.only(top: 6),
            decoration: const BoxDecoration(
              color: AppColors.gold,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: AppTextStyles.body),
          ),
        ],
      ),
    );
  }
}
