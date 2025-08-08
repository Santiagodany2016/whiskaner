/// Constantes para la API de Breaking News
class ApiConstants {
  // URL base de la API Railway
  static const String baseUrl =
      'https://trustworthy-laughter-production.up.railway.app';

  // Endpoints
  static const String newsEndpoint = '/api/news';
  static const String breakingNewsEndpoint = '/api/news/breaking';
  static const String newsByTypeEndpoint = '/api/news/type';
  static const String healthEndpoint = '/health';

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
