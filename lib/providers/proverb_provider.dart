import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/proverb.dart';
import '../services/firestore_service.dart';
import '../services/asset_service.dart';

// ─── Service Providers ─────────────────────────────────────────

/// Singleton FirestoreService instance.
final firestoreServiceProvider = Provider<FirestoreService>((ref) {
  return FirestoreService();
});

/// Singleton AssetService instance.
final assetServiceProvider = Provider<AssetService>((ref) {
  return AssetService();
});

/// ─── Data Providers ────────────────────────────────────────────

/// Streams all 714 proverbs.
///
/// Priority:
/// 1. Firestore Snapshots (Real-time Cloud)
/// 2. Local JSON Assets (Seed if cloud is empty)
final proverbsProvider = StreamProvider<List<Proverb>>((ref) {
  final firestore = ref.watch(firestoreServiceProvider);
  final assets = ref.watch(assetServiceProvider);

  return firestore.proverbsStream().asyncMap((proverbs) async {
    if (proverbs.isNotEmpty) return proverbs;

    // Fallback: If Firestore is empty, seed from assets
    debugPrint('Firestore empty, seeding from assets...');
    return await assets.loadProverbsFromAssets();
  });
});

/// Streams only featured proverbs.
final featuredProverbsProvider = StreamProvider<List<Proverb>>((ref) {
  final service = ref.watch(firestoreServiceProvider);
  return service.featuredProverbsStream();
});

// ─── UI State Providers ────────────────────────────────────────

/// Current display language: 'kontigna' or 'amharic'
final selectedLanguageProvider = StateProvider<String>((ref) => 'kontigna');

/// Active category filter: 'all', 'life', 'work', etc.
final selectedCategoryProvider = StateProvider<String>((ref) => 'all');

/// Search query text.
final searchQueryProvider = StateProvider<String>((ref) => '');

// ─── Derived / Computed Providers ──────────────────────────────

/// Proverb of the Day — deterministic daily rotation.
///
/// If featured proverbs exist, picks from those.
/// Otherwise rotates through all proverbs using day-of-year as index.
final proverbOfTheDayProvider = Provider<AsyncValue<Proverb>>((ref) {
  final allProverbs = ref.watch(proverbsProvider);

  return allProverbs.when(
    data: (proverbs) {
      if (proverbs.isEmpty) {
        return const AsyncValue.error(
            'No proverbs available', StackTrace.empty);
      }
      // Use featured proverbs if any exist
      final featured = proverbs.where((p) => p.isFeatured).toList();
      final pool = featured.isNotEmpty ? featured : proverbs;

      // Deterministic daily index based on day of year
      final now = DateTime.now();
      final dayOfYear =
          now.difference(DateTime(now.year, 1, 1)).inDays + 1;
      final index = dayOfYear % pool.length;

      return AsyncValue.data(pool[index]);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

/// Proverbs filtered by selected category and search query.
final filteredProverbsProvider = Provider<AsyncValue<List<Proverb>>>((ref) {
  final allProverbs = ref.watch(proverbsProvider);
  final category = ref.watch(selectedCategoryProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase();

  return allProverbs.when(
    data: (proverbs) {
      if (query.isEmpty && category == 'all') {
        return AsyncValue.data(proverbs);
      }

      var filtered = proverbs;

      // Filter by category
      if (category != 'all') {
        filtered = filtered
            .where((p) => p.category.toLowerCase() == category.toLowerCase())
            .toList();
      }

      // Filter by search query with prioritization
      if (query.isNotEmpty) {
        final normalizedQuery = query.trim().toLowerCase();
        
        // Split into matches based on priority:
        // 1. Tag matches (Highest priority)
        // 2. Content matches (Konta, Script, Amharic, etc.)
        
        final tagMatches = <Proverb>[];
        final contentMatches = <Proverb>[];
        
        for (final p in filtered) {
          final isTagMatch = p.tags.any((t) => t.toLowerCase() == normalizedQuery);
          if (isTagMatch) {
            tagMatches.add(p);
            continue;
          }
          
          final isContentMatch = p.konta.toLowerCase().contains(normalizedQuery) ||
              p.kontaScript.contains(normalizedQuery) ||
              p.amharic.contains(normalizedQuery) ||
              p.english.toLowerCase().contains(normalizedQuery) ||
              p.tags.any((t) => t.toLowerCase().contains(normalizedQuery));
          
          if (isContentMatch) {
            contentMatches.add(p);
          }
        }
        
        filtered = [...tagMatches, ...contentMatches];
      }

      return AsyncValue.data(filtered);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});

// ─── Favorites ─────────────────────────────────────────────────

/// Manages favorite proverb IDs, persisted to SharedPreferences.
class FavoritesNotifier extends StateNotifier<Set<int>> {
  FavoritesNotifier() : super({}) {
    _loadFavorites();
  }

  static const _key = 'favorite_proverb_ids';

  Future<void> _loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final ids = prefs.getStringList(_key);
      if (ids != null) {
        state = ids.map((e) => int.parse(e)).toSet();
      }
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
          _key, state.map((e) => e.toString()).toList());
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  void toggle(int proverbId) {
    if (state.contains(proverbId)) {
      state = {...state}..remove(proverbId);
    } else {
      state = {...state, proverbId};
    }
    _saveFavorites();
  }

  bool isFavorite(int proverbId) => state.contains(proverbId);
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, Set<int>>((ref) {
  return FavoritesNotifier();
});

/// Provides the list of favorite proverbs.
final favoriteProverbsProvider = Provider<AsyncValue<List<Proverb>>>((ref) {
  final allProverbs = ref.watch(proverbsProvider);
  final favoriteIds = ref.watch(favoritesProvider);

  return allProverbs.when(
    data: (proverbs) {
      final favorites =
          proverbs.where((p) => favoriteIds.contains(p.id)).toList();
      return AsyncValue.data(favorites);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});
