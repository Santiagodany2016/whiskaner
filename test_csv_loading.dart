import 'dart:io';
import 'package:csv/csv.dart';

void main() async {
  try {
    print('🔍 Testing CSV loading...');

    // Read the CSV file
    final csvString = await File('assets/data/whiskies.csv').readAsString();
    print('✅ CSV file read successfully');
    print('📊 File size: ${csvString.length} characters');

    // Parse CSV
    final List<List<dynamic>> csvData = CsvToListConverter().convert(csvString);
    print('✅ CSV parsed successfully');
    print('📊 Total rows: ${csvData.length}');
    print(
        '📊 Columns in header: ${csvData.isNotEmpty ? csvData[0].length : 0}');

    // Test first few rows
    for (int i = 0; i < 5 && i < csvData.length; i++) {
      print('Row $i: ${csvData[i].length} columns');
      if (csvData[i].length > 1) {
        print('  Whisky name: ${csvData[i][1]}');
      }
    }

    print('🎉 CSV loading test completed successfully!');
  } catch (e) {
    print('❌ Error loading CSV: $e');
    print('📍 Error type: ${e.runtimeType}');

    if (e is FormatException) {
      print('🔍 Format exception details:');
      print('   Message: ${e.message}');
      print('   Source: ${e.source}');
      print('   Offset: ${e.offset}');
    }
  }
}
