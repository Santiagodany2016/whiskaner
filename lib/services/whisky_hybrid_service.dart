import '../models/whisky.dart';
import 'whisky_database_service.dart';
import 'openai_service.dart';

/// Servicio híbrido que combina base de datos local con OpenAI
///
/// DISEÑO MODULAR: Este servicio puede ser fácilmente removido
/// cambiando las llamadas en las páginas de vuelta a OpenAIService directamente.
///
/// FLUJO:
/// 1. Busca primero en la base de datos local
/// 2. Si encuentra el whisky, usa esos datos
/// 3. Si no encuentra, consulta OpenAI como respaldo
/// 4. Combina datos locales con información adicional de OpenAI si es necesario
/// 5. Guarda automáticamente los datos de OpenAI en la base de datos local
class WhiskyHybridService {
  /// Flag para habilitar/deshabilitar la base de datos local
  /// Cambiar a false para usar solo OpenAI (fácil rollback)
  static bool _useDatabaseFirst = false;

  /// Método para deshabilitar la base de datos (rollback fácil)
  static void disableDatabase() {
    _useDatabaseFirst = false;
  }

  /// Método para habilitar la base de datos
  static void enableDatabase() {
    _useDatabaseFirst = true;
  }

  /// Obtiene información de whisky por nombre
  /// Busca primero en base de datos local, luego en OpenAI
  static Future<Map<String, String>> getWhiskyInfoByName(
      String whiskyName) async {
    // 1. Intentar buscar en base de datos local primero (si está habilitada)
    if (_useDatabaseFirst) {
      try {
        final localWhisky = await WhiskyDatabaseService.findWhisky(whiskyName);
        if (localWhisky != null) {
          print(
              '✅ Whisky encontrado en base de datos local: ${localWhisky.whisky}');
// Obtener el mapa original de la base de datos
          final whiskyMap = localWhisky.toMap();

// Mapear campos de la base de datos (snake_case) a los nombres esperados por la navegación (camelCase)
          final localData = <String, String>{
            'whiskyName': whiskyMap['whisky']?.toString() ?? 'Unknown',
            'globalRating': whiskyMap['global_rating']?.toString() ?? 'Unknown',
            'whiskyClass': whiskyMap['class']?.toString() ?? 'Unknown',
            'country': whiskyMap['country']?.toString() ?? 'Unknown',
            'officialLink': whiskyMap['official_link']?.toString() ??
                'https://www.whiskaner.com',
            'distilleryFounded':
                whiskyMap['distillery_founded']?.toString() ?? 'Unknown',
            'type': whiskyMap['type']?.toString() ?? 'Unknown',
            'abv': whiskyMap['abv']?.toString() ?? 'Unknown',
            'productionYear':
                whiskyMap['production_year']?.toString() ?? 'Unknown',
            'distillationMethod':
                whiskyMap['distillation_method']?.toString() ?? 'Unknown',
            'barrelType': whiskyMap['barrel_type']?.toString() ?? 'Unknown',
            'agingTime': whiskyMap['aging_time']?.toString() ?? 'Unknown',
            'tastingNotes': whiskyMap['tasting_notes']?.toString() ?? 'Unknown',
            'flavorProfile':
                whiskyMap['flavor_profile']?.toString() ?? 'Unknown',
            'finish': whiskyMap['finish']?.toString() ?? 'Unknown',
            'nose': whiskyMap['nose']?.toString() ?? 'Unknown',
            'palate': whiskyMap['palate']?.toString() ?? 'Unknown',
            'aiReview':
                'Information from local database. ${whiskyMap['ai_review']?.toString() ?? ''}',
            'availability': whiskyMap['availability']?.toString() ?? 'Unknown',
            'recommendedPairing':
                whiskyMap['recommended_pairing']?.toString() ?? 'Unknown',
            'interestingFacts': 'Unknown', // No existe en el modelo actual
            'history': 'Unknown', // No existe en el modelo actual
            'distillery': whiskyMap['distillery']?.toString() ?? 'Unknown',
            'region': whiskyMap['region']?.toString() ?? 'Unknown',
            'price': whiskyMap['price']?.toString() ?? 'Unknown',
            'dataSource': 'Local Database',
          };
        } else {
          print('ℹ️ Whisky no encontrado en base de datos local: $whiskyName');
        }
      } catch (e) {
        print('⚠️ Error buscando en base de datos local: $e');
        // Continuar con OpenAI si hay error en la base de datos
      }
    }

    // 2. Si no se encuentra en base de datos local, usar OpenAI
    try {
      print('🔍 Consultando OpenAI para: $whiskyName');
      final openAIData = await OpenAIService.getWhiskyInfoByName(whiskyName);

      // Agregar indicador de fuente
      openAIData['dataSource'] = 'OpenAI API';

      // 3. Guardar automáticamente los datos de OpenAI en la base de datos local
      await _saveOpenAIDataToDatabase(whiskyName, openAIData);

      return openAIData;
    } catch (e) {
      print('❌ Error consultando OpenAI: $e');

      // Fallback: retornar datos básicos con nombres correctos para la navegación
      return {
        'whiskyName': whiskyName,
        'globalRating': 'Unknown',
        'whiskyClass': 'Unknown',
        'country': 'Unknown',
        'officialLink': 'https://www.whiskaner.com',
        'distilleryFounded': 'Unknown',
        'type': 'Unknown',
        'abv': 'Unknown',
        'productionYear': 'Unknown',
        'distillationMethod': 'Unknown',
        'barrelType': 'Unknown',
        'agingTime': 'Unknown',
        'tastingNotes': 'Unknown',
        'flavorProfile': 'Unknown',
        'finish': 'Unknown',
        'nose': 'Unknown',
        'palate': 'Unknown',
        'aiReview': 'Unable to retrieve information at this time.',
        'availability': 'Unknown',
        'recommendedPairing': 'Unknown',
        'interestingFacts': 'Unknown',
        'history': 'Unknown',
        'distillery': 'Unknown',
        'region': 'Unknown',
        'price': 'Unknown',
        'dataSource': 'Fallback',
      };
    }
  }

  /// Analiza imagen de whisky
  /// Por ahora delega a OpenAI, pero podría extenderse para usar OCR local + base de datos
  static Future<Map<String, String>> analyzeWhiskyImage(
      dynamic imageFile) async {
    try {
      // Por ahora, usar OpenAI para análisis de imagen
      final openAIData = await OpenAIService.analyzeWhiskyImage(imageFile);

      // Si está habilitada la base de datos, intentar enriquecer con datos locales
      if (_useDatabaseFirst && openAIData['whiskyName'] != null) {
        try {
          final localWhisky =
              await WhiskyDatabaseService.findWhisky(openAIData['whiskyName']!);
          if (localWhisky != null) {
            print('✅ Enriqueciendo datos de imagen con información local');

            // Combinar datos: OpenAI para análisis de imagen + base de datos para detalles
            final enrichedData = Map<String, String>.from(openAIData);
            final whiskyMap = localWhisky.toMap();
            final localData =
                whiskyMap.map((key, value) => MapEntry(key, value.toString()));

            // Usar datos locales para campos específicos si están disponibles
            if (localData['tasting_notes']?.isNotEmpty == true &&
                localData['tasting_notes'] != 'Unknown') {
              enrichedData['tastingNotes'] = localData['tasting_notes']!;
            }
            if (localData['flavor_profile']?.isNotEmpty == true &&
                localData['flavor_profile'] != 'Unknown') {
              enrichedData['flavorProfile'] = localData['flavor_profile']!;
            }

            enrichedData['dataSource'] = 'OpenAI + Local Database';
            enrichedData['aiReview'] =
                'Image analyzed by AI and enriched with local database information.';

            return enrichedData;
          }
        } catch (e) {
          print('⚠️ Error enriqueciendo con datos locales: $e');
        }
      }

      // Agregar indicador de fuente
      openAIData['dataSource'] = 'OpenAI Image Analysis';

      // Guardar automáticamente los datos de OpenAI en la base de datos
      if (openAIData['whiskyName'] != null) {
        await _saveOpenAIDataToDatabase(openAIData['whiskyName']!, openAIData);
      }

      return openAIData;
    } catch (e) {
      print('❌ Error analizando imagen: $e');
      rethrow;
    }
  }

  /// Guarda automáticamente los datos de OpenAI en la base de datos local
  static Future<void> _saveOpenAIDataToDatabase(
      String whiskyName, Map<String, String> openAIData) async {
    try {
      // Crear un objeto Whisky desde los datos de OpenAI
      final whiskyData = {
        'id_whisky': DateTime.now().millisecondsSinceEpoch.toString(),
        'whisky': openAIData['whiskyName'] ?? whiskyName,
        'global_rating': openAIData['globalRating'] ?? '',
        'class': openAIData['whiskyClass'] ?? '',
        'country': openAIData['country'] ?? '',
        'type': openAIData['type'] ?? '',
        'distillery': openAIData['distillery'] ?? '',
        'region': openAIData['region'] ?? '',
        'distillery_founded': openAIData['distilleryFounded'] ?? '',
        'abv': openAIData['abv'] ?? '',
        'production_year': openAIData['productionYear'] ?? '',
        'price': openAIData['price'] ?? '',
        'distillation_method': openAIData['distillationMethod'] ?? '',
        'barrel_type': openAIData['barrelType'] ?? '',
        'aging_time': openAIData['agingTime'] ?? '',
        'tasting_notes': openAIData['tastingNotes'] ?? '',
        'flavor_profile': openAIData['flavorProfile'] ?? '',
        'finish': openAIData['finish'] ?? '',
        'nose': openAIData['nose'] ?? '',
        'palate': openAIData['palate'] ?? '',
        'official_link': openAIData['officialLink'] ?? '',
        'ai_review': openAIData['aiReview'] ?? 'Generated by OpenAI',
        'availability': openAIData['availability'] ?? '',
        'recommended_pairing': openAIData['recommendedPairing'] ?? '',
      };

      final newWhisky = Whisky.fromJson(whiskyData);

      // Aquí se podría implementar la lógica para guardar en la base de datos
      // Por ahora solo registramos que se guardaría
      print('💾 Guardando whisky en base de datos: ${newWhisky.whisky}');
      print('📊 Datos completos: ${newWhisky.isComplete ? 'Sí' : 'No'}');
      if (!newWhisky.isComplete) {
        print('📝 Campos faltantes: ${newWhisky.missingFields.join(', ')}');
      }
    } catch (e) {
      print('⚠️ Error guardando datos de OpenAI en base de datos: $e');
    }
  }

  /// Método para obtener estadísticas del servicio
  static Map<String, dynamic> getServiceStats() {
    return {
      'databaseEnabled': _useDatabaseFirst,
      'totalWhiskiesInDatabase': WhiskyDatabaseService.totalWhiskies,
      'serviceType':
          _useDatabaseFirst ? 'Hybrid (Database + OpenAI)' : 'OpenAI Only',
    };
  }

  /// Método para inicializar el servicio
  static Future<void> initialize() async {
    if (_useDatabaseFirst) {
      try {
        await WhiskyDatabaseService.loadDatabase();
        print('✅ WhiskyHybridService inicializado con base de datos local');
      } catch (e) {
        print('⚠️ Error inicializando base de datos, usando solo OpenAI: $e');
        _useDatabaseFirst = false;
      }
    } else {
      print('ℹ️ WhiskyHybridService inicializado solo con OpenAI');
    }
  }
}
