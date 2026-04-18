import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Konta Language Guide screen.
/// 
/// Provides educational content about the Kontigna language and script.
class LanguageGuideScreen extends StatelessWidget {
  const LanguageGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ─── Header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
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
                    Text('Language Guide', style: AppTextStyles.screenTitle),
                  ],
                ),
              ),
            ),

            // ─── Content ─────────────────────────────────
            SliverPadding(
              padding: const EdgeInsets.all(24),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildSection(
                    title: 'The Konta People',
                    content: 'The Konta people (Konta People) are an ethnic group living in the southern part of Ethiopia. They have a rich cultural heritage, with proverbs (Konta Proverbs) serving as a vital medium for passing down wisdom through generations.',
                  ),
                  _buildSection(
                    title: 'The Language',
                    content: 'Kontigna is an Omotic language spoken by the Konta people. It is a tonal language with a unique grammatical structure that often conveys complex moral and social lessons within very short phrases.',
                  ),
                  _buildSection(
                    title: 'The Script',
                    content: 'This app displays proverbs in three forms:\n\n'
                        '• Kontigna: The native language in Latin script.\n'
                        '• Amharic: Translation into the national language of Ethiopia.\n'
                        '• English: Global translation for broader accessibility.',
                  ),
                  _buildSection(
                    title: 'Pronunciation Tips',
                    content: 'Double vowels (aa, ee, ii) are held longer. The "c" is often aspirated, and "x" represents a glottal stop or specific emphatic sound common in Omotic languages.',
                  ),
                  const SizedBox(height: 40),
                  // Decorative footer icon
                  Center(
                    child: Opacity(
                      opacity: 0.1,
                      child: Icon(
                        AppIcons.languageGuide,
                        size: 120,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required String content}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: AppTextStyles.goldLabel.copyWith(
              letterSpacing: 1.2,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: AppTextStyles.body.copyWith(
              height: 1.6,
              color: AppColors.textPrimary.withOpacity(0.85),
            ),
          ),
        ],
      ),
    );
  }
}
