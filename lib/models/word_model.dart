class WordModel {
  final String id;
  final String word;
  final String wordLowercase;
  final String definition;
  final String? etymology;
  final List<String>? examples;
  final List<String>? synonyms;
  final List<String>? antonyms;
  final String? pronunciation;
  final String? partOfSpeech;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  WordModel({
    required this.id,
    required this.word,
    required this.definition,
    this.etymology,
    this.examples,
    this.synonyms,
    this.antonyms,
    this.pronunciation,
    this.partOfSpeech,
    this.createdAt,
    this.updatedAt,
  }) : wordLowercase = word.toLowerCase();

  factory WordModel.fromMap(Map<String, dynamic> map, String id) {
    return WordModel(
      id: id,
      word: map['word'] ?? '',
      definition: map['definition'] ?? '',
      etymology: map['etymology'],
      examples:
          map['examples'] != null ? List<String>.from(map['examples']) : null,
      synonyms:
          map['synonyms'] != null ? List<String>.from(map['synonyms']) : null,
      antonyms:
          map['antonyms'] != null ? List<String>.from(map['antonyms']) : null,
      pronunciation: map['pronunciation'],
      partOfSpeech: map['partOfSpeech'],
      createdAt: _parseDate(map['createdAt']),
      updatedAt: _parseDate(map['updatedAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'word': word,
      'word_lowercase': wordLowercase,
      'definition': definition,
      'etymology': etymology,
      'examples': examples,
      'synonyms': synonyms,
      'antonyms': antonyms,
      'pronunciation': pronunciation,
      'partOfSpeech': partOfSpeech,
      'createdAt': createdAt?.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
    };
  }

  WordModel copyWith({
    String? id,
    String? word,
    String? definition,
    String? etymology,
    List<String>? examples,
    List<String>? synonyms,
    List<String>? antonyms,
    String? pronunciation,
    String? partOfSpeech,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return WordModel(
      id: id ?? this.id,
      word: word ?? this.word,
      definition: definition ?? this.definition,
      etymology: etymology ?? this.etymology,
      examples: examples ?? this.examples,
      synonyms: synonyms ?? this.synonyms,
      antonyms: antonyms ?? this.antonyms,
      pronunciation: pronunciation ?? this.pronunciation,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    if (value is String) return DateTime.tryParse(value);

    try {
      final converted = (value as dynamic).toDate();
      if (converted is DateTime) {
        return converted;
      }
    } catch (_) {
      return null;
    }

    return null;
  }
}
