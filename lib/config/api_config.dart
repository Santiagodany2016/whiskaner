// ============================================
// API CONFIGURATION
// ============================================

class ApiConfig {
  // URL base del API (Railway production)
  static const String baseUrl =
      'https://lavish-elegance-production-f2ea.up.railway.app';

  // URL para endpoints de la API
  static const String apiUrl = '$baseUrl/api';

  // URL para health check
  static const String healthUrl = '$baseUrl/health';

  // URL para estadísticas
  static const String statsUrl = '$apiUrl/stats';

  // URL para noticias
  static const String newsUrl = '$apiUrl/news';
}
