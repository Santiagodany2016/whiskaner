import 'package:flutter/services.dart';
import 'package:csv/csv.dart';
import '../models/whisky.dart';

/// Safe version of WhiskyDatabaseService with better error handling
class WhiskyDatabaseServiceSafe {
  static List<Whisky>? _whiskies;
  static bool _isLoaded = false;
  static String? _lastError;

  static Future<void> loadDatabase() async {
    if (_isLoaded) return;

    try {
      print('🔄 Starting safe database load...');

      final csvString = await rootBundle.loadString('assets/data/whiskies.csv');
      print('✅ CSV file loaded. Size: ${csvString.length} chars');

      // Use more robust CSV parsing
      final List<List<dynamic>> csvData = CsvToListConverter(
        fieldDelimiter: ',',
        textDelimiter: '"',
        eol: '\n',
        allowInvalid: true, // Allow invalid characters
      ).convert(csvString);

      print('✅ CSV parsed. Rows: ${csvData.length}');

      _whiskies = [];
      int loaded = 0;
      int errors = 0;

      // Process each row safely
      for (int i = 1; i < csvData.length && errors < 50; i++) {
        try {
          if (csvData[i].length >= 2) {
            // At least ID and name
            final whisky = Whisky.fromCsv(csvData[i]);
            if (whisky.whisky.isNotEmpty) {
              _whiskies!.add(whisky);
              loaded++;
            }
          }
        } catch (e) {
          errors++;
          if (errors <= 5) {
            // Only log first 5 errors
            print('⚠️ Row $i error: $e');
          }
        }
      }

      _isLoaded = true;
      print('✅ Safe load complete: $loaded whiskies, $errors errors');
    } catch (e) {
      _lastError = e.toString();
      print('❌ Safe load failed: $e');
      _whiskies = [];
      _isLoaded = true;
    }
  }

  static Future<Whisky?> findWhisky(String searchName) async {
    await loadDatabase();

    if (_whiskies == null || _whiskies!.isEmpty) {
      print('⚠️ No whiskies loaded. Last error: $_lastError');
      return null;
    }

    final searchLower = searchName.toLowerCase().trim();

    // Simple but effective search
    for (final whisky in _whiskies!) {
      final whiskyLower = whisky.whisky.toLowerCase();

      // Exact match
      if (whiskyLower == searchLower) {
        print('🎯 Exact match: $searchName');
        return whisky;
      }

      // Starts with match
      if (whiskyLower.startsWith(searchLower)) {
        print('🔍 Starts with match: $searchName -> ${whisky.whisky}');
        return whisky;
      }
    }

    // Partial match
    for (final whisky in _whiskies!) {
      if (whisky.whisky.toLowerCase().contains(searchLower)) {
        print('🔍 Contains match: $searchName -> ${whisky.whisky}');
        return whisky;
      }
    }

    print('❌ No match found for: $searchName');
    return null;
  }

  static int get totalWhiskies => _whiskies?.length ?? 0;
  static bool get isLoaded => _isLoaded;
  static String? get lastError => _lastError;
}
