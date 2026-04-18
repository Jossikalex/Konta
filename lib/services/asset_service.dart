import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/proverb.dart';

/// Service for loading static proverb data from app assets.
/// 
/// Used as a seed for local data to ensure high performance
/// even before the first Firebase sync.
class AssetService {
  static const String _proverbsPath = 'assets/data/Proverbs.json';

  /// Loads proverbs from the local JSON asset.
  Future<List<Proverb>> loadProverbsFromAssets() async {
    try {
      final String response = await rootBundle.loadString('assets/data/Proverbs.json');
      final data = await json.decode(response);
      
      // Structure in JSON is {"__collections__": {"proverbs": {"1": {...}, ...}}}
      final Map<String, dynamic> proverbsMap = data['__collections__']['proverbs'];
      
      return proverbsMap.values.map((json) {
        return Proverb.fromFirestore(json as Map<String, dynamic>);
      }).toList();
    } catch (e) {
      print('Error loading proverbs from assets: $e');
      return [];
    }
  }
}
