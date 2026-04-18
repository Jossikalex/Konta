import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/proverb.dart';

/// Service for fetching proverbs from Firebase Firestore.
///
/// Enables offline persistence with unlimited cache so the app
/// works fully offline after the first data sync.
class FirestoreService {
  final FirebaseFirestore _db;

  FirestoreService({FirebaseFirestore? firestore})
      : _db = firestore ?? FirebaseFirestore.instance {
    _db.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  }

  /// Fetch all proverbs sorted by [id].
  ///
  /// Uses [Source.serverAndCache] for data efficiency — tries server first,
  /// falls back to cache when offline.
  Future<List<Proverb>> fetchProverbs() async {
    try {
      final snapshot = await _db
          .collection('proverbs')
          .orderBy('id')
          .get(const GetOptions(source: Source.serverAndCache));

      return snapshot.docs
          .map((doc) => Proverb.fromFirestore(doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      // If server is unreachable, try cache only
      if (e.code == 'unavailable') {
        final snapshot = await _db
            .collection('proverbs')
            .orderBy('id')
            .get(const GetOptions(source: Source.cache));

        return snapshot.docs
            .map((doc) => Proverb.fromFirestore(doc.data()))
            .toList();
      }
      rethrow;
    }
  }

  /// Fetch only featured proverbs.
  Future<List<Proverb>> fetchFeaturedProverbs() async {
    try {
      final snapshot = await _db
          .collection('proverbs')
          .where('isFeatured', isEqualTo: true)
          .get(const GetOptions(source: Source.serverAndCache));

      return snapshot.docs
          .map((doc) => Proverb.fromFirestore(doc.data()))
          .toList();
    } on FirebaseException catch (e) {
      if (e.code == 'unavailable') {
        final snapshot = await _db
            .collection('proverbs')
            .where('isFeatured', isEqualTo: true)
            .get(const GetOptions(source: Source.cache));

        return snapshot.docs
            .map((doc) => Proverb.fromFirestore(doc.data()))
            .toList();
      }
      rethrow;
    }
  }

  /// Stream of all proverbs sorted by [id].
  Stream<List<Proverb>> proverbsStream() {
    return _db
        .collection('proverbs')
        .orderBy('id')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Proverb.fromFirestore(doc.data()))
          .toList();
    });
  }

  /// Stream of only featured proverbs.
  Stream<List<Proverb>> featuredProverbsStream() {
    return _db
        .collection('proverbs')
        .where('isFeatured', isEqualTo: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Proverb.fromFirestore(doc.data()))
          .toList();
    });
  }
}
