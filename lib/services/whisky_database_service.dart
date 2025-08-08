import 'package:flutter/services.dart';
import 'package:csv/csv.dart';
import '../models/whisky.dart';

class WhiskyDatabaseService {
  static List<Whisky>? _whiskies;
  static bool _isLoaded = false;

  static Future<void> loadDatabase() async {
    if (_isLoaded) return;

    try {
      final csvString = await rootBundle.loadString('assets/data/whiskies.csv');
      final List<List<dynamic>> csvData =
          CsvToListConverter().convert(csvString);

      // Skip header row
      _whiskies = csvData.skip(1).map((row) => Whisky.fromCsv(row)).toList();

      _isLoaded = true;
      print('✅ Loaded ${_whiskies!.length} whiskies from database');
    } catch (e) {
      print('❌ Error loading whisky database: $e');
      _whiskies = [];
    }
  }

  static Future<Whisky?> findWhisky(String searchName) async {
    await loadDatabase();

    if (_whiskies == null || _whiskies!.isEmpty) return null;

    final searchLower = searchName.toLowerCase().trim();

    // Extract first 2-3 words from search
    final searchWords = _getFirstWords(searchLower, 3);

    // 1. Exact match first
    for (final whisky in _whiskies!) {
      if (whisky.whisky.toLowerCase() == searchLower) {
        return whisky;
      }
    }

    // 2. Match using first 2-3 words
    for (final whisky in _whiskies!) {
      final whiskyLower = whisky.whisky.toLowerCase();
      final whiskyWords = _getFirstWords(whiskyLower, 3);

      // Check if search words match beginning of whisky name
      if (_wordsMatch(searchWords, whiskyWords)) {
        print('🔍 Found match: "$searchName" -> "${whisky.whisky}"');
        return whisky;
      }
    }

    // 3. Fallback: partial search
    for (final whisky in _whiskies!) {
      if (whisky.whisky.toLowerCase().contains(searchLower)) {
        print('🔍 Partial match: "$searchName" -> "${whisky.whisky}"');
        return whisky;
      }
    }

    return null;
  }

  /// Gets first N words from a string
  static String _getFirstWords(String text, int wordCount) {
    final words = text.split(' ').where((w) => w.isNotEmpty).take(wordCount);
    return words.join(' ');
  }

  /// Checks if search words match whisky words
  static bool _wordsMatch(String searchWords, String whiskyWords) {
    if (searchWords.isEmpty) return false;

    // Direct match of first words
    if (whiskyWords.startsWith(searchWords)) {
      return true;
    }

    // Check if all search words are present in whisky words
    final searchWordList = searchWords.split(' ');
    final whiskyWordList = whiskyWords.split(' ');

    for (final searchWord in searchWordList) {
      bool found = false;
      for (final whiskyWord in whiskyWordList) {
        if (whiskyWord.startsWith(searchWord) ||
            searchWord.startsWith(whiskyWord)) {
          found = true;
          break;
        }
      }
      if (!found) return false;
    }

    return true;
  }

  static int get totalWhiskies => _whiskies?.length ?? 0;
}
