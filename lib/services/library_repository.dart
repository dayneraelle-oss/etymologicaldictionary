import 'dart:convert';
import '../data/sample_words.dart';
import '../models/word_model.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LibraryRepository {
  LibraryRepository._() {
    _loadFromPrefs();
  }

  static final LibraryRepository instance = LibraryRepository._();

  final List<WordModel> _words = [];
  bool _isLoading = false;
  String _apiBaseUrl = 'https://api.example.com';

  static const String _storageKey = 'saved_words';
  static const String _apiUrlKey = 'api_base_url';

  Future<void> _loadFromPrefs() async {
    if (_isLoading) return;
    _isLoading = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = prefs.getStringList(_storageKey);
      if (data != null && data.isNotEmpty) {
        _words.clear();
        for (final item in data) {
          final map = jsonDecode(item) as Map<String, dynamic>;
          final word = WordModel.fromMap(map, map['id'] ?? '');
          _words.add(word);
        }
      }
      if (_words.isEmpty) {
        _words.addAll(sampleWords);
        await _saveToPrefs();
      }
      final apiUrl = prefs.getString(_apiUrlKey);
      if (apiUrl != null && apiUrl.isNotEmpty) {
        _apiBaseUrl = apiUrl;
      }
    } catch (e) {
      if (_words.isEmpty) {
        _words.addAll(sampleWords);
      }
    } finally {
      _isLoading = false;
    }
  }

  Future<void> setApiBaseUrl(String url) async {
    _apiBaseUrl = url;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_apiUrlKey, url);
  }

  String get apiBaseUrl => _apiBaseUrl;

  Future<void> _saveToPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final data = _words.map((word) => jsonEncode(word.toMap())).toList();
      await prefs.setStringList(_storageKey, data);
    } catch (e) {
      // Storage failed silently
    }
  }

  Future<List<WordModel>> getAllWords() async {
    if (_words.isEmpty && !_isLoading) {
      await _loadFromPrefs();
    }
    final words = List<WordModel>.from(_words);
    words.sort((a, b) => a.word.toLowerCase().compareTo(b.word.toLowerCase()));
    return words;
  }

  Future<WordModel> addWord(WordModel word) async {
    final savedWord = word.copyWith(
      id: word.id.isEmpty
          ? DateTime.now().microsecondsSinceEpoch.toString()
          : word.id,
    );
    _words.add(savedWord);
    await _saveToPrefs();
    return savedWord;
  }

  static const String _dictionaryApiBase =
      'https://api.dictionaryapi.dev/api/v2/entries/en';

  Future<List<WordModel>> searchWordsApi(String query) async {
    if (query.trim().isEmpty) {
      return [];
    }

    try {
      final uri =
          Uri.parse('$_dictionaryApiBase/${Uri.encodeComponent(query)}');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => _parseDictionaryApiResponse(json)).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  WordModel _parseDictionaryApiResponse(Map<String, dynamic> json) {
    final word = json['word'] as String? ?? '';
    final phonetics = json['phonetics'] as List<dynamic>? ?? [];

    String? pronunciation;
    for (final p in phonetics) {
      final text = p['text'] as String?;
      if (text != null && text.isNotEmpty) {
        pronunciation = text;
        break;
      }
    }

    String? etymology;
    final origin = json['origin'] as String?;
    if (origin != null) {
      etymology = origin;
    }

    String definition = '';
    String? partOfSpeech;
    List<String>? examples;
    List<String>? synonyms;
    List<String>? antonyms;

    final meanings = json['meanings'] as List<dynamic>? ?? [];
    final defs = <String>[];
    final exs = <String>[];
    final syns = <String>[];
    final ants = <String>[];

    for (final meaning in meanings) {
      final pos = meaning['partOfSpeech'] as String?;
      final defsList = meaning['definitions'] as List<dynamic>? ?? [];

      for (final d in defsList) {
        final defText = d['definition'] as String?;
        if (defText != null && defText.isNotEmpty) {
          if (definition.isEmpty) {
            definition = defText;
            partOfSpeech = pos;
          }
          defs.add(pos != null ? '($pos) $defText' : defText);
        }
        final ex = d['example'] as String?;
        if (ex != null && ex.isNotEmpty) {
          exs.add(ex);
        }
        final synList = d['synonyms'] as List<dynamic>? ?? [];
        for (final s in synList) {
          if (s is String && s.isNotEmpty) syns.add(s);
        }
        final antList = d['antonyms'] as List<dynamic>? ?? [];
        for (final a in antList) {
          if (a is String && a.isNotEmpty) ants.add(a);
        }
      }
    }

    final uniqueSyns = syns.toSet().toList();
    final uniqueAnts = ants.toSet().toList();
    final uniqueExs = exs.toSet().toList();

    return WordModel(
      id: 'api-${DateTime.now().microsecondsSinceEpoch}',
      word: word,
      definition: definition.isNotEmpty ? definition : 'No definition found',
      pronunciation: pronunciation,
      etymology: etymology,
      partOfSpeech: partOfSpeech,
      examples: uniqueExs.isNotEmpty ? uniqueExs : null,
      synonyms: uniqueSyns.isNotEmpty ? uniqueSyns : null,
      antonyms: uniqueAnts.isNotEmpty ? uniqueAnts : null,
    );
  }
}
