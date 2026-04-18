import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_theme.dart';
import '../theme/app_icons.dart';

/// Main scaffold with bottom navigation using StatefulShellRoute.
///
/// Contains 4 tabs: Home, Favourite, Categories, About
class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          border: Border(
            top: BorderSide(color: AppColors.border, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(AppIcons.homeOutlined),
              activeIcon: Icon(AppIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.favouriteOutlined),
              activeIcon: Icon(AppIcons.favourite),
              label: 'Favourite',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.categoriesOutlined),
              activeIcon: Icon(AppIcons.categories),
              label: 'Categories',
            ),
            BottomNavigationBarItem(
              icon: Icon(AppIcons.aboutOutlined),
              activeIcon: Icon(AppIcons.about),
              label: 'About',
            ),
          ],
        ),
      ),
    );
  }
}
