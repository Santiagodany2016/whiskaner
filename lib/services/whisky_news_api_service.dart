
// ============================================
// WHISKY NEWS API SERVICE
// ============================================

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_item.dart';
import '../config/api_config.dart';

class WhiskyNewsApiService {
  // API base URL (using centralized configuration)
  static String get _baseUrl => ApiConfig.apiUrl;

  // Default headers
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ============================================
  // GET ALL NEWS
  // ============================================

  static Future<List<NewsItem>> getAllNews({
    String? type,
    String? region,
    bool? breaking,
    int limit = 50,
  }) async {
    try {
      // Build URL with parameters
      String url = '$_baseUrl/news';
      List<String> params = [];

      if (type != null) params.add('type=$type');
      if (region != null) params.add('region=$region');
      if (breaking != null) params.add('breaking=$breaking');
      params.add('limit=$limit');

      if (params.isNotEmpty) {
        url += '?' + params.join('&');
      }

      print('🔗 Fetching news from: $url');

      final response = await http
          .get(
            Uri.parse(url),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 10));

      print('📡 Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData['success'] == true && jsonData['data'] != null) {
          final List<dynamic> newsData = jsonData['data'];

          List<NewsItem> newsList = newsData.map((item) {
            return NewsItem.fromJson(item);
          }).toList();

          print('✅ Successfully loaded ${newsList.length} news items');
          return newsList;
        } else {
          throw Exception(
              'API returned success=false: ${jsonData['error'] ?? 'Unknown error'}');
        }
      } else {
        throw Exception('HTTP ${response.statusCode}: ${response.body}');
      }
    } catch (e) {
      print('❌ Error fetching news: $e');
      throw Exception('Failed to load news: $e');
    }
  }

  // ============================================
  // GET NEWS BY ID
  // ============================================

  static Future<NewsItem?> getNewsById(String id) async {
    try {
      final response = await http
          .get(
            Uri.parse('$_baseUrl/news/$id'),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData['success'] == true && jsonData['data'] != null) {
          return NewsItem.fromJson(jsonData['data']);
        }
      } else if (response.statusCode == 404) {
        return null; // News item not found
      }

      throw Exception('Failed to load news item');
    } catch (e) {
      print('❌ Error fetching news by ID: $e');
      return null;
    }
  }

  // ============================================
  // GET ONLY BREAKING NEWS
  // ============================================

  static Future<List<NewsItem>> getBreakingNews({int limit = 10}) async {
    return getAllNews(breaking: true, limit: limit);
  }

  // ============================================
  // GET NEWS BY TYPE
  // ============================================

  static Future<List<NewsItem>> getNewsByType(String type,
      {int limit = 20}) async {
    return getAllNews(type: type, limit: limit);
  }

  // ============================================
  // GET NEWS BY REGION
  // ============================================

  static Future<List<NewsItem>> getNewsByRegion(String region,
      {int limit = 20}) async {
    return getAllNews(region: region, limit: limit);
  }

  // ============================================
  // CREATE NEW NEWS ITEM
  // ============================================

  static Future<bool> createNews(NewsItem newsItem) async {
    try {
      final response = await http
          .post(
            Uri.parse('$_baseUrl/news'),
            headers: _headers,
            body: json.encode(newsItem.toJson()),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData['success'] == true;
      }

      return false;
    } catch (e) {
      print('❌ Error creating news: $e');
      return false;
    }
  }

  // ============================================
  // UPDATE NEWS ITEM
  // ============================================

  static Future<bool> updateNews(
      String id, Map<String, dynamic> updates) async {
    try {
      final response = await http
          .put(
            Uri.parse('$_baseUrl/news/$id'),
            headers: _headers,
            body: json.encode(updates),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData['success'] == true;
      }

      return false;
    } catch (e) {
      print('❌ Error updating news: $e');
      return false;
    }
  }

  // ============================================
  // DELETE NEWS ITEM
  // ============================================

  static Future<bool> deleteNews(String id) async {
    try {
      final response = await http
          .delete(
            Uri.parse('$_baseUrl/news/$id'),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData['success'] == true;
      }

      return false;
    } catch (e) {
      print('❌ Error deleting news: $e');
      return false;
    }
  }

  // ============================================
  // GET STATISTICS
  // ============================================

  static Future<Map<String, dynamic>?> getStats() async {
    try {
      final response = await http
          .get(
            Uri.parse('$_baseUrl/stats'),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);

        if (jsonData['success'] == true && jsonData['data'] != null) {
          return jsonData['data'];
        }
      }

      return null;
    } catch (e) {
      print('❌ Error fetching stats: $e');
      return null;
    }
  }

  // ============================================
  // CHECK API HEALTH
  // ============================================

  static Future<bool> checkApiHealth() async {
    try {
      final response = await http
          .get(
            Uri.parse(ApiConfig.healthUrl),
            headers: _headers,
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return jsonData['status'] == 'OK';
      }

      return false;
    } catch (e) {
      print('❌ API Health check failed: $e');
      return false;
    }
  }

  // ============================================
  // UTILITIES
  // ============================================

  // Get valid types
  static List<String> getValidTypes() {
    return ['video', 'podcast', 'article', 'book', 'event'];
  }

  // Get valid regions
  static List<String> getValidRegions() {
    return ['scotland', 'japan', 'usa', 'global'];
  }

  // Format type for display
  static String formatType(String type) {
    switch (type.toLowerCase()) {
      case 'video':
        return '🎥 Video';
      case 'podcast':
        return '🎧 Podcast';
      case 'article':
        return '📰 Article';
      case 'book':
        return '📚 Book';
      case 'event':
        return '🎪 Event';
      default:
        return '📄 $type';
    }
  }

  // Format region for display
  static String formatRegion(String region) {
    switch (region.toLowerCase()) {
      case 'scotland':
        return '🏴󠁧󠁢󠁳󠁣󠁴󠁿 Scotland';
      case 'japan':
        return '🇯🇵 Japan';
      case 'usa':
        return '🇺🇸 United States';
      case 'global':
        return '🌍 Global';
      default:
        return '🌍 $region';
    }
  }
}
