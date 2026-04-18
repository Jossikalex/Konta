/// Proverb model matching the Firestore document structure.
///
/// All fields map directly to Firestore document fields.
/// [letter], [meaning], and [audioUrl] may be empty strings in the database.
class Proverb {
  final int id;
  final String letter;
  final String konta;
  final String kontaScript;
  final String amharic;
  final String english;
  final String meaning;
  final String category;
  final List<String> tags;
  final String audioUrl;
  final bool isFeatured;

  const Proverb({
    required this.id,
    this.letter = '',
    required this.konta,
    this.kontaScript = '',
    this.amharic = '',
    this.english = '',
    this.meaning = '',
    this.category = '',
    this.tags = const [],
    this.audioUrl = '',
    this.isFeatured = false,
  });

  /// Derived letter for A-Z grouping.
  /// Uses [letter] if populated, otherwise falls back to first char of [konta].
  String get groupLetter {
    if (letter.isNotEmpty) return letter.toUpperCase();
    if (konta.isNotEmpty) return konta[0].toUpperCase();
    return '#';
  }

  /// Whether the meaning field has actual content.
  bool get hasMeaning => meaning.trim().isNotEmpty;

  /// Whether audio is available.
  bool get hasAudio => audioUrl.isNotEmpty;

  /// Create a Proverb from a Firestore document map.
  factory Proverb.fromFirestore(Map<String, dynamic> data) {
    return Proverb(
      id: (data['id'] as num?)?.toInt() ?? 0,
      letter: data['letter'] as String? ?? '',
      konta: data['konta'] as String? ?? '',
      kontaScript: data['kontaScript'] as String? ?? '',
      amharic: data['amharic'] as String? ?? '',
      english: data['english'] as String? ?? '',
      meaning: data['meaning'] as String? ?? '',
      category: data['category'] as String? ?? '',
      tags: (data['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
      audioUrl: data['audioUrl'] as String? ?? '',
      isFeatured: data['isFeatured'] as bool? ?? false,
    );
  }

  /// Convert to a map for Firestore writes.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'letter': letter,
      'konta': konta,
      'kontaScript': kontaScript,
      'amharic': amharic,
      'english': english,
      'meaning': meaning,
      'category': category,
      'tags': tags,
      'audioUrl': audioUrl,
      'isFeatured': isFeatured,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is Proverb && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
