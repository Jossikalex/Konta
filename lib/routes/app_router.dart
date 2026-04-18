import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/main_screen.dart';
import '../screens/home_screen.dart';
import '../screens/favourites_screen.dart';
import '../screens/categories_screen.dart';
import '../screens/about_screen.dart';
import '../screens/proverbs_az_screen.dart';
import '../screens/proverb_detail_screen.dart';
import '../screens/about_developer_screen.dart';
import '../screens/acknowledgements_screen.dart';
import '../screens/language_guide_screen.dart';

/// Global navigator keys for shell route branches.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _homeNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _favouritesNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'favourites');
final _categoriesNavigatorKey =
    GlobalKey<NavigatorState>(debugLabel: 'categories');
final _aboutNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'about');

/// Application router configuration using GoRouter.
final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  routes: [
    // ─── Tabbed Shell ────────────────────────────────────────
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        // Home Tab
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const HomeScreen(),
            ),
          ],
        ),

        // Favourites Tab
        StatefulShellBranch(
          navigatorKey: _favouritesNavigatorKey,
          routes: [
            GoRoute(
              path: '/favourites',
              builder: (context, state) => const FavouritesScreen(),
            ),
          ],
        ),

        // Categories Tab
        StatefulShellBranch(
          navigatorKey: _categoriesNavigatorKey,
          routes: [
            GoRoute(
              path: '/categories',
              builder: (context, state) => const CategoriesScreen(),
            ),
          ],
        ),

        // About Tab
        StatefulShellBranch(
          navigatorKey: _aboutNavigatorKey,
          routes: [
            GoRoute(
              path: '/about',
              builder: (context, state) => const AboutScreen(),
            ),
          ],
        ),
      ],
    ),

    // ─── Push Routes (above tabs) ────────────────────────────
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/proverbs-az',
      builder: (context, state) {
        final category = state.uri.queryParameters['category'];
        return ProverbsAZScreen(initialCategory: category);
      },
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/proverb/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? 0;
        return ProverbDetailScreen(proverbId: id);
      },
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/about-developer',
      builder: (context, state) => const AboutDeveloperScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/acknowledgements',
      builder: (context, state) => const AcknowledgementsScreen(),
    ),
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: '/language-guide',
      builder: (context, state) => const LanguageGuideScreen(),
    ),
  ],
);
