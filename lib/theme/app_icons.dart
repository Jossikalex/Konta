import 'package:flutter/material.dart';

/// Centralized icon abstraction layer.
///
/// All icons used across the app are defined here using Material Icons
/// as defaults. When you have a custom icon font (.ttf), simply:
/// 1. Add the .ttf to assets/fonts/
/// 2. Declare it in pubspec.yaml under fonts:
/// 3. Update the IconData entries below with your custom code points.
///
/// Example after swap:
/// ```dart
/// static const _kFontFamily = 'KontaIcons';
/// static const IconData home = IconData(0xe900, fontFamily: _kFontFamily);
/// ```
class AppIcons {
  AppIcons._(); // Prevent instantiation

  // ─── Bottom Navigation ───────────────────────────────────────
  static const IconData home = Icons.home_rounded;
  static const IconData homeOutlined = Icons.home_outlined;
  static const IconData favourite = Icons.favorite_rounded;
  static const IconData favouriteOutlined = Icons.favorite_border_rounded;
  static const IconData categories = Icons.grid_view_rounded;
  static const IconData categoriesOutlined = Icons.grid_view_outlined;
  static const IconData about = Icons.info_rounded;
  static const IconData aboutOutlined = Icons.info_outline_rounded;

  // ─── App Bar Actions ─────────────────────────────────────────
  static const IconData settings = Icons.settings_rounded;
  static const IconData back = Icons.arrow_back_rounded;
  static const IconData share = Icons.share_rounded;
  static const IconData search = Icons.search_rounded;

  // ─── Proverb Actions ─────────────────────────────────────────
  static const IconData copy = Icons.content_copy_rounded;
  static const IconData listen = Icons.volume_up_rounded;
  static const IconData bookOpen = Icons.menu_book_rounded;

  // ─── Category Icons ──────────────────────────────────────────
  static const IconData life = Icons.self_improvement_rounded;
  static const IconData work = Icons.construction_rounded;
  static const IconData community = Icons.people_rounded;
  static const IconData character = Icons.psychology_rounded;
  static const IconData nature = Icons.eco_rounded;
  static const IconData spirituality = Icons.auto_awesome_rounded;
  static const IconData wisdom = Icons.menu_book_rounded;

  // ─── Settings Menu ───────────────────────────────────────────
  static const IconData acknowledgements = Icons.volunteer_activism_rounded;
  static const IconData languageGuide = Icons.translate_rounded;
  static const IconData developer = Icons.code_rounded;
  static const IconData privacy = Icons.shield_rounded;
  static const IconData rateReview = Icons.star_rounded;
  static const IconData shareApp = Icons.share_rounded;
  static const IconData chevronRight = Icons.chevron_right_rounded;

  // ─── Social / Connect ────────────────────────────────────────
  static const IconData email = Icons.email_rounded;
  static const IconData gitHub = Icons.code_rounded;
  static const IconData linkedIn = Icons.business_center_rounded;
  static const IconData telegram = Icons.send_rounded;

  // ─── Misc ────────────────────────────────────────────────────
  static const IconData heartOutline = Icons.favorite_border_rounded;
  static const IconData heartFilled = Icons.favorite_rounded;
  static const IconData close = Icons.close_rounded;
  static const IconData moreHoriz = Icons.more_horiz_rounded;

  /// Returns the appropriate icon for a given category string.
  static IconData categoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'life':
        return life;
      case 'work':
        return work;
      case 'community':
        return community;
      case 'character':
        return character;
      case 'nature':
        return nature;
      case 'spirituality':
        return spirituality;
      case 'wisdom':
        return wisdom;
      default:
        return bookOpen;
    }
  }
}
