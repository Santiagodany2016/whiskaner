# 📱 Código Completo Flutter - Breaking News

## 1. API Constants (`lib/utils/api_constants.dart`)

```dart
/// Constantes para la API de Breaking News
class ApiConstants {
  // URL base de la API (cambiar por tu URL real)
  static const String baseUrl = 'https://your-whisky-api.herokuapp.com';
  
  // Endpoints
  static const String newsEndpoint = '/api/news';
  static const String breakingNewsEndpoint = '/api/news/breaking';
  static const String newsByTypeEndpoint = '/api/news/type';
  
  // Configuración HTTP
  static const Duration timeout = Duration(seconds: 30);
  static const Duration cacheTimeout = Duration(hours: 1);
  
  // Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  // Paginación
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;
  
  // Cache keys
  static const String cacheKeyAllNews = 'all_news';
  static const String cacheKeyBreakingNews = 'breaking_news';
  static const String cacheKeyLastUpdate = 'last_update';
}
```

## 2. News API Service (`lib/services/news_api_service.dart`)

```dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/news_item.dart';
import '../utils/api_constants.dart';

class NewsApiService {
  static final NewsApiService _instance = NewsApiService._internal();
  factory NewsApiService() => _instance;
  NewsApiService._internal();

  final http.Client _client = http.Client();

  /// Obtener todas las noticias con paginación
  Future<List<NewsItem>> fetchAllNews({
    int page = 1,
    int limit = 20,
    bool forceRefresh = false,
  }) async {
    try {
      // Verificar cache primero
      if (!forceRefresh) {
        final cachedNews = await _getCachedNews(ApiConstants.cacheKeyAllNews);
        if (cachedNews.isNotEmpty) {
          print('📱 Usando noticias del cache');
          return cachedNews;
        }
      }

      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.newsEndpoint}?page=$page&limit=$limit'
      );

      print('🌐 Fetching news from: $url');

      final response = await _client
          .get(url, headers: ApiConstants.headers)
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        
        if (jsonData['success'] == true && jsonData['data'] != null) {
          final List<dynamic> newsData = jsonData['data'];
          final List<NewsItem> news = newsData
              .map((item) => NewsItem.fromJson(item))
              .toList();

          // Guardar en cache
          await _cacheNews(ApiConstants.cacheKeyAllNews, news);
          
          print('✅ Loaded ${news.length} news items');
          return news;
        } else {
          throw Exception('Invalid response format');
        }
      } else {
        throw HttpException('HTTP ${response.statusCode}: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('❌ Error fetching news: $e');
      
      // Intentar devolver cache como fallback
      final cachedNews = await _getCachedNews(ApiConstants.cacheKeyAllNews);
      if (cachedNews.isNotEmpty) {
        print('📱 Returning cached news as fallback');
        return cachedNews;
      }
      
      rethrow;
    }
  }

  /// Obtener solo breaking news
  Future<List<NewsItem>> fetchBreakingNews({bool forceRefresh = false}) async {
    try {
      if (!forceRefresh) {
        final cachedNews = await _getCachedNews(ApiConstants.cacheKeyBreakingNews);
        if (cachedNews.isNotEmpty) {
          return cachedNews;
        }
      }

      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.breakingNewsEndpoint}'
      );

      final response = await _client
          .get(url, headers: ApiConstants.headers)
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        
        if (jsonData['success'] == true && jsonData['data'] != null) {
          final List<dynamic> newsData = jsonData['data'];
          final List<NewsItem> news = newsData
              .map((item) => NewsItem.fromJson(item))
              .toList();

          await _cacheNews(ApiConstants.cacheKeyBreakingNews, news);
          return news;
        }
      }
      
      throw Exception('Failed to load breaking news');
    } catch (e) {
      print('❌ Error fetching breaking news: $e');
      rethrow;
    }
  }

  /// Obtener noticias por tipo
  Future<List<NewsItem>> fetchNewsByType(String type) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.newsByTypeEndpoint}/$type'
      );

      final response = await _client
          .get(url, headers: ApiConstants.headers)
          .timeout(ApiConstants.timeout);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        
        if (jsonData['success'] == true && jsonData['data'] != null) {
          final List<dynamic> newsData = jsonData['data'];
          return newsData.map((item) => NewsItem.fromJson(item)).toList();
        }
      }
      
      throw Exception('Failed to load news by type: $type');
    } catch (e) {
      print('❌ Error fetching news by type: $e');
      rethrow;
    }
  }

  /// Cache de noticias
  Future<void> _cacheNews(String key, List<NewsItem> news) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final newsJson = news.map((item) => item.toJson()).toList();
      await prefs.setString(key, json.encode(newsJson));
      await prefs.setString(
        ApiConstants.cacheKeyLastUpdate,
        DateTime.now().toIso8601String(),
      );
    } catch (e) {
      print('⚠️ Error caching news: $e');
    }
  }

  /// Obtener noticias del cache
  Future<List<NewsItem>> _getCachedNews(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedData = prefs.getString(key);
      final lastUpdate = prefs.getString(ApiConstants.cacheKeyLastUpdate);

      if (cachedData != null && lastUpdate != null) {
        final lastUpdateTime = DateTime.parse(lastUpdate);
        final now = DateTime.now();
        
        // Verificar si el cache no ha expirado
        if (now.difference(lastUpdateTime) < ApiConstants.cacheTimeout) {
          final List<dynamic> newsData = json.decode(cachedData);
          return newsData.map((item) => NewsItem.fromJson(item)).toList();
        }
      }
    } catch (e) {
      print('⚠️ Error reading cached news: $e');
    }
    
    return [];
  }

  /// Limpiar cache
  Future<void> clearCache() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(ApiConstants.cacheKeyAllNews);
      await prefs.remove(ApiConstants.cacheKeyBreakingNews);
      await prefs.remove(ApiConstants.cacheKeyLastUpdate);
    } catch (e) {
      print('⚠️ Error clearing cache: $e');
    }
  }

  /// Verificar si hay conexión a internet
  Future<bool> hasInternetConnection() async {
    try {
      final result = await http.get(
        Uri.parse('${ApiConstants.baseUrl}/health'),
        headers: ApiConstants.headers,
      ).timeout(const Duration(seconds: 5));
      
      return result.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  void dispose() {
    _client.close();
  }
}
```

## 3. Breaking News Page (`lib/pages/breaking_news/breaking_news_page.dart`)

```dart
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '../../models/news_item.dart';
import '../../services/news_api_service.dart';

class BreakingNewsPage extends StatefulWidget {
  const BreakingNewsPage({Key? key}) : super(key: key);

  static String routeName = 'BreakingNews';
  static String routePath = '/breaking-news';

  @override
  _BreakingNewsPageState createState() => _BreakingNewsPageState();
}

class _BreakingNewsPageState extends State<BreakingNewsPage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final NewsApiService _newsService = NewsApiService();
  
  List<NewsItem> _allNews = [];
  List<NewsItem> _filteredNews = [];
  String _selectedFilter = 'all';
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMessage = '';

  final List<Map<String, String>> _filters = [
    {'key': 'all', 'label': 'All', 'icon': '📰'},
    {'key': 'breaking', 'label': 'Breaking', 'icon': '🚨'},
    {'key': 'video', 'label': 'Videos', 'icon': '🎥'},
    {'key': 'podcast', 'label': 'Podcasts', 'icon': '🎧'},
    {'key': 'article', 'label': 'Articles', 'icon': '📄'},
    {'key': 'book', 'label': 'Books', 'icon': '📚'},
    {'key': 'event', 'label': 'Events', 'icon': '🎪'},
  ];

  @override
  void initState() {
    super.initState();
    logFirebaseEvent('screen_view', parameters: {'screen_name': 'BreakingNews'});
    _loadNews();
  }

  Future<void> _loadNews({bool forceRefresh = false}) async {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });

    try {
      final news = await _newsService.fetchAllNews(forceRefresh: forceRefresh);
      setState(() {
        _allNews = news;
        _applyFilter();
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _hasError = true;
        _errorMessage = e.toString();
        _isLoading = false;
      });
    }
  }

  void _applyFilter() {
    setState(() {
      if (_selectedFilter == 'all') {
        _filteredNews = _allNews;
      } else if (_selectedFilter == 'breaking') {
        _filteredNews = _allNews.where((news) => news.isBreaking).toList();
      } else {
        _filteredNews = _allNews.where((news) => news.type == _selectedFilter).toList();
      }
    });
  }

  Future<void> _openUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        logFirebaseEvent('news_link_clicked', parameters: {'url': url});
      } else {
        _showSnackBar('Could not open link');
      }
    } catch (e) {
      _showSnackBar('Error opening link: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: 24.0),
          onPressed: () {
            logFirebaseEvent('BACK_BUTTON_PRESSED');
            context.pop();
          },
        ),
        title: Text(
          'Breaking News',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Product Sans',
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: () => _loadNews(forceRefresh: true),
          ),
        ],
        centerTitle: false,
        elevation: 2.0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset('assets/images/Untitled_design_(7).png').image,
            opacity: 0.8,
          ),
          color: Colors.black,
        ),
        child: Column(
          children: [
            // Filtros horizontales
            Container(
              height: 60,
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                itemCount: _filters.length,
                itemBuilder: (context, index) {
                  final filter = _filters[index];
                  final isSelected = _selectedFilter == filter['key'];
                  
                  return Padding(
                    padding: EdgeInsets.only(right: 12.0),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFilter = filter['key']!;
                          _applyFilter();
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        decoration: BoxDecoration(
                          color: isSelected ? Color(0xFFFFD700) : Color(0x33FFD700),
                          borderRadius: BorderRadius.circular(20.0),
                          border: Border.all(
                            color: Color(0xFFFFD700),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              filter['icon']!,
                              style: TextStyle(fontSize: 16.0),
                            ),
                            SizedBox(width: 4.0),
                            Text(
                              filter['label']!,
                              style: TextStyle(
                                color: isSelected ? Colors.black : Color(0xFFFFD700),
                                fontWeight: FontWeight.w500,
                                fontSize: 14.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            // Contenido principal
            Expanded(
              child: _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFFFFD700)),
            SizedBox(height: 16.0),
            Text(
              'Loading latest news...',
              style: TextStyle(color: Colors.white, fontSize: 16.0),
            ),
          ],
        ),
      );
    }

    if (_hasError) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red, size: 64.0),
              SizedBox(height: 16.0),
              Text(
                'Error loading news',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                _errorMessage,
                style: TextStyle(color: Colors.white70, fontSize: 14.0),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24.0),
              ElevatedButton(
                onPressed: () => _loadNews(forceRefresh: true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFD700),
                  foregroundColor: Colors.black,
                ),
                child: Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (_filteredNews.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.article_outlined, color: Colors.white54, size: 64.0),
            SizedBox(height: 16.0),
            Text(
              'No news found',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'Try changing the filter or pull to refresh',
              style: TextStyle(color: Colors.white70, fontSize: 14.0),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadNews(forceRefresh: true),
      color: Color(0xFFFFD700),
      child: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: _filteredNews.length,
        itemBuilder: (context, index) {
          final newsItem = _filteredNews[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 16.0),
            child: _buildNewsCard(newsItem),
          );
        },
      ),
    );
  }

  Widget _buildNewsCard(NewsItem newsItem) {
    return GestureDetector(
      onTap: () => _openUrl(newsItem.url),
      child: Container(
        decoration: BoxDecoration(
          color: Color(0xE3121111),
          borderRadius: BorderRadius.circular(12.0),
          boxShadow: [
            BoxShadow(
              blurRadius: 4.0,
              color: Color(0x40C2801B),
              offset: Offset(0.0, 2.0),
              spreadRadius: 0.0,
            )
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Imagen
            if (newsItem.imageUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12.0)),
                child: Image.network(
                  newsItem.imageUrl,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200,
                      color: Colors.grey[800],
                      child: Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                    );
                  },
                ),
              ),

            // Contenido
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badges y tipo
                  Row(
                    children: [
                      if (newsItem.isBreaking)
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            'BREAKING',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.0,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      if (newsItem.isBreaking) SizedBox(width: 8.0),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: Color(0x33FFD700),
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              newsItem.typeIcon,
                              style: TextStyle(fontSize: 12.0),
                            ),
                            SizedBox(width: 4.0),
                            Text(
                              newsItem.type.toUpperCase(),
                              style: TextStyle(
                                color: Color(0xFFFFD700),
                                fontSize: 10.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.0),

                  // Título
                  Text(
                    newsItem.title,
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                          fontFamily: 'Product Sans',
                          color: Color(0xFFF5F7FA),
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 8.0),

                  // Resumen
                  Text(
                    newsItem.summary,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          color: Color(0xFFF5F7FA),
                          fontSize: 14.0,
                        ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12.0),

                  // Footer
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          newsItem.source,
                          style: TextStyle(
                            color: Color(0xFFFFD700),
                            fontSize: 12.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Text(
                        newsItem.formattedDate,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.0,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _newsService.dispose();
    super.dispose();
  }
}
```

## 4. Actualización del pubspec.yaml

```yaml
dependencies:
  # Agregar estas dependencias
  http: ^1.1.0
  connectivity_plus: ^5.0.2
  shared_preferences: ^2.2.2
  url_launcher: ^6.2.2
```

## 5. Integración con Navegación (`lib/flutter_flow/nav/nav.dart`)

```dart
// Agregar esta ruta en el archivo de navegación
case '/breaking-news':
  return MaterialPageRoute(
    builder: (context) => BreakingNewsPage(),
    settings: routeSettings,
  );
```

## Próximos Pasos

1. **Copiar el código** de cada archivo a su ubicación correspondiente
2. **Actualizar pubspec.yaml** con las nuevas dependencias
3. **Ejecutar** `flutter pub get`
4. **Configurar la URL** de tu API en `api_constants.dart`
5. **Probar** la funcionalidad con datos de ejemplo

## Notas Importantes

- Cambiar `ApiConstants.baseUrl` por tu URL real de API
- El diseño sigue el mismo estilo visual del blog existente
- Incluye manejo de errores y estados de carga
- Implementa cache local para modo offline
- Compatible con el sistema de navegación de FlutterFlow