import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens extracted from Figma designs.
class AppColors {
  AppColors._();

  // ─── Core Palette ────────────────────────────────────────────
  static const Color background = Color(0xFF2A3E46);
  static const Color surface = Color(0xFF1A2F36);
  static const Color surfaceLight = Color(0xFF334D58);

  // ─── Accent ──────────────────────────────────────────────────
  static const Color gold = Color(0xFFE6B85C);
  static const Color goldLabel = Color(0xFFF2C94C);
  static const Color greenDot = Color(0xFF00BC7D);

  // ─── Text ────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textTitle = Color(0xFFF0F1F2);
  static const Color textSecondary = Color(0xFFB0C4C9);
  static const Color textNav = Color(0xFFEFF6FF);
  static const Color searchHint = Color(0xFF8EAEB8);

  // ─── Borders & Dividers ──────────────────────────────────────
  static const Color divider = Color(0xFF073426);
  static const Color border = Color(0xFF3A555F);

  // ─── Overlays ────────────────────────────────────────────────
  static const Color overlayLight = Color(0x3DFFFFFF); // white 24%
  static const Color overlayDark = Color(0x80000000);  // black 50%
}

/// Application-wide text styles.
class AppTextStyles {
  AppTextStyles._();

  // ─── Headings ────────────────────────────────────────────────
  static TextStyle appTitle = GoogleFonts.inter(
    fontSize: 23,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitle,
    letterSpacing: -0.5,
  );

  static TextStyle screenTitle = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.textTitle,
    letterSpacing: -0.5,
  );

  static TextStyle sectionTitle = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
  );

  // ─── Labels ──────────────────────────────────────────────────
  static TextStyle sectionLabel = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
  );

  static TextStyle goldLabel = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.goldLabel,
    letterSpacing: -0.5,
  );

  static TextStyle kontignaLabel = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textNav,
    letterSpacing: -0.5,
  );

  // ─── Proverb Text ────────────────────────────────────────────
  static TextStyle proverbKonta = GoogleFonts.inter(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.3,
  );

  static TextStyle proverbKontaLarge = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.3,
  );

  static TextStyle proverbScript = const TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
    height: 1.4,
  );

  static TextStyle proverbAmharic = const TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.3,
  );

  static TextStyle proverbAmharicSmall = const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    height: 1.6,
    letterSpacing: -0.5,
  );

  // ─── Body ────────────────────────────────────────────────────
  static TextStyle body = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
    height: 1.56,
  );

  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
    height: 1.37,
  );

  // ─── Navigation ──────────────────────────────────────────────
  static TextStyle navLabel = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textNav,
    letterSpacing: -0.5,
    height: 1.37,
  );

  // ─── Chips ───────────────────────────────────────────────────
  static TextStyle chipLabel = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textNav,
    letterSpacing: -0.5,
    height: 1.37,
  );

  // ─── Category Grid ───────────────────────────────────────────
  static TextStyle categoryTitle = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.2,
  );

  // ─── A-Z Sidebar ─────────────────────────────────────────────
  static TextStyle azSidebar = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w700,
    color: AppColors.gold,
    height: 1.36,
  );

  static TextStyle azHeader = GoogleFonts.inter(
    fontSize: 25,
    fontWeight: FontWeight.w700,
    color: Color(0x80FFFFFF), // white 50%
    letterSpacing: -0.5,
  );

  // ─── Settings ────────────────────────────────────────────────
  static TextStyle settingsItem = GoogleFonts.inter(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: Colors.white,
    letterSpacing: -0.5,
    height: 1.13,
  );

  // ─── Detail Screen ───────────────────────────────────────────
  static TextStyle meaningText = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
    height: 1.58,
  );

  // ─── Footer ──────────────────────────────────────────────────
  static TextStyle footer = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: AppColors.textSecondary,
    letterSpacing: -0.5,
    height: 1.6,
  );

  // ─── Version ─────────────────────────────────────────────────
  static TextStyle version = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.textNav,
    letterSpacing: -0.5,
    height: 1.37,
  );
}

/// Application theme configuration.
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.gold,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.gold,
        secondary: AppColors.goldLabel,
        surface: AppColors.surface,
        onPrimary: AppColors.background,
        onSecondary: AppColors.background,
        onSurface: AppColors.textPrimary,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: AppTextStyles.screenTitle,
        iconTheme: const IconThemeData(color: AppColors.textNav),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.gold,
        unselectedItemColor: AppColors.textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.5,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppColors.border, width: 0.5),
        ),
        margin: EdgeInsets.zero,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    );
  }
}
