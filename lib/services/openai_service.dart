import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class OpenAIService {
  // ===== IMPORTANT: OPENAI API CONFIGURATION =====
  // You must replace 'your-api-key-here' with your OpenAI API key
  // You can get your API key at: https://platform.openai.com/api-keys
  //
  // INSTRUCTIONS:
  // 1. Create an OpenAI account if you don't have one
  // 2. Go to https://platform.openai.com/api-keys
  // 3. Create a new API key
  // 4. Copy the key and paste it below between the quotes
  // 5. Save this file
  static const String apiKey =
      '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';

  // URL de la API de OpenAI para chat completions
  static const String apiUrl = 'https://api.openai.com/v1/chat/completions';

  // Función para enviar una pregunta de texto a la API de OpenAI y obtener una respuesta
  // Variable para almacenar el contador de consultas diarias
  static int _dailyQueryCount = 0;
  static DateTime _lastQueryDate = DateTime.now();

  // Método para verificar y actualizar el contador de consultas diarias
  static bool canMakeQuery() {
    final now = DateTime.now();
    // Si es un nuevo día, reiniciar el contador
    if (now.day != _lastQueryDate.day ||
        now.month != _lastQueryDate.month ||
        now.year != _lastQueryDate.year) {
      _dailyQueryCount = 0;
      _lastQueryDate = now;
    }

    // Verificar si se ha alcanzado el límite diario
    if (_dailyQueryCount >= 5) {
      return false;
    }

    // Incrementar el contador y actualizar la fecha
    _dailyQueryCount++;
    _lastQueryDate = now;
    return true;
  }

  // Función para eliminar asteriscos dobles de la respuesta
  static String _removeMarkdownEmphasis(String text) {
    // Eliminar los asteriscos dobles que se usan para enfatizar texto en Markdown
    return text.replaceAll('**', '');
  }

  static Future<String> askWhiskyQuestion(String question) async {
    try {
      // Verificar si se puede hacer más consultas hoy
      if (!canMakeQuery()) {
        return "Thank you for your interest in the world of whisky! You have reached the limit of 5 daily queries. Come back tomorrow to learn more about your favorite whiskies. Cheers! 🥃";
      }

      // Crear el mensaje para la API de OpenAI
      final Map<String, dynamic> requestBody = {
        "model": "gpt-4.1-nano",
        "messages": [
          {
            "role": "system",
            "content":
                "You are a whisky expert named WhiBot. Provide detailed and accurate information about whiskies, distilleries, production processes, pairings, and everything related to the world of whisky. Keep your answers EXCLUSIVELY focused on topics related to whisky and the Whiskaner application. If the user asks about any other topic not related to whisky, kindly respond that you can only talk about whisky and related topics. DO NOT use double asterisks (**) to emphasize text in your responses. DO NOT use markdown format in your responses."
          },
          {"role": "user", "content": question}
        ],
        "max_tokens": 1000
      };

      // Realizar la solicitud a la API
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        // Procesar la respuesta
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final String content = responseData['choices'][0]['message']['content'];
        // Eliminar los asteriscos dobles de la respuesta
        return _removeMarkdownEmphasis(content);
      } else {
        print('Error en la solicitud: ${response.statusCode}');
        print('Respuesta: ${response.body}');
        throw Exception('Error al procesar la pregunta');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al comunicarse con OpenAI: $e');
    }
  }

  // Función para enviar una imagen a la API de OpenAI y obtener información del whisky
  static Future<Map<String, String>> analyzeWhiskyImage(File imageFile) async {
    try {
      // Convertir la imagen a base64
      List<int> imageBytes = await imageFile.readAsBytes();
      String base64Image = base64Encode(imageBytes);

      // Crear el mensaje para la API de OpenAI
      final Map<String, dynamic> requestBody = {
        // Usando el modelo GPT-4.1 nano como especificado
        "model": "gpt-4.1-nano",
        "messages": [
          {
            "role": "user",
            "content": [
              {
                "type": "text",
                "text":
                    "Analyze this whisky label image and provide the following information in STRICT JSON format: whiskyName, globalRating (on a scale of 5), whiskyClass (e.g. Single Malt), country, officialLink, distilleryFounded, type, abv (alcohol percentage), productionYear, distillationMethod, barrelType, agingTime, tastingNotes, flavorProfile, finish, nose, palate, aiReview, availability, recommendedPairing, interestingFacts, history, distillery, region, and price. If you cannot determine any data, provide the most likely information based on the type of whisky. For price, provide a typical retail price range in USD format like '\$80-120'. ALL RESPONSES MUST BE IN ENGLISH ONLY. IMPORTANT: Your response must be a valid JSON object and nothing else. Do not include any text before or after the JSON object."
              },
              {
                "type": "image_url",
                "image_url": {"url": "data:image/jpeg;base64,$base64Image"}
              }
            ]
          }
        ],
        "max_tokens": 1000
      };

      // Realizar la solicitud a la API
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        // Procesar la respuesta
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final String content = responseData['choices'][0]['message']['content'];

        // Extraer el JSON de la respuesta
        final Map<String, dynamic> whiskyData = _extractJsonFromText(content);

        // Convertir a Map<String, String> para pasar a la página de detalles
        final Map<String, String> result = {};
        whiskyData.forEach((key, value) {
          result[key] = value.toString();
        });

        return result;
      } else {
        print('Error en la solicitud: ${response.statusCode}');
        print('Respuesta: ${response.body}');
        throw Exception('Error al analizar la imagen');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al procesar la imagen: $e');
    }
  }

  // Función para extraer JSON de texto
  // Función para extraer JSON de texto
  static Map<String, dynamic> _extractJsonFromText(String text) {
    try {
      // Intentar analizar directamente si el texto es JSON
      return jsonDecode(text);
    } catch (e) {
      // Si no es JSON directo, intentar extraer el bloque JSON
      final RegExp jsonRegex = RegExp(r'{[\s\S]*?}');
      final Iterable<Match> matches = jsonRegex.allMatches(text);

      // Intentar cada coincidencia encontrada, empezando por la más larga
      List<Match> sortedMatches = matches.toList()
        ..sort((a, b) => b.group(0)!.length.compareTo(a.group(0)!.length));

      for (Match match in sortedMatches) {
        try {
          String jsonStr = match.group(0)!;
          // Verificar si parece un JSON completo (contiene al menos algunas claves esperadas)
          if (jsonStr.contains('"whiskyName"') ||
              jsonStr.contains('"globalRating"') ||
              jsonStr.contains('"country"')) {
            return jsonDecode(jsonStr);
          }
        } catch (e) {
          print('Error al analizar posible JSON: $e');
          // Continuar con la siguiente coincidencia
        }
      }

      // Si todo falla, crear un mapa con la información básica en inglés
      return {
        'whiskyName': 'Could not determine',
        'globalRating': '0 / 5',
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
        'aiReview': 'Could not analyze the information correctly',
        'availability': 'Unknown',
        'recommendedPairing': 'Unknown',
        'interestingFacts': 'Unknown',
        'history': 'Unknown',
      };
    }
  }

  // Función para obtener información sobre un whisky a partir de su nombre
  static Future<Map<String, String>> getWhiskyInfoByName(
      String whiskyName) async {
    try {
      // Verificar si se puede hacer más consultas hoy
      if (!canMakeQuery()) {
        return {
          'whiskyName': whiskyName,
          'aiReview':
              "Thank you for your interest in the world of whisky! You have reached the limit of 5 daily queries. Come back tomorrow to learn more about your favorite whiskies. Cheers! 🥃"
        };
      }

      // Crear el mensaje para la API de OpenAI
      final Map<String, dynamic> requestBody = {
        "model": "gpt-4.1-nano",
        "messages": [
          {
            "role": "system",
            "content":
                "You are a whisky expert. Provide detailed and accurate information about the whisky mentioned in STRICT JSON format with the following fields: whiskyName, globalRating, whiskyClass, country, officialLink, distilleryFounded, type, abv, productionYear, distillationMethod, barrelType, agingTime, tastingNotes, flavorProfile, finish, nose, palate, aiReview, availability, recommendedPairing, interestingFacts, history, distillery, region, price. If you don't know specific data, provide the most likely information based on your knowledge of similar whiskies. For price, provide a typical retail price range in USD format like '\$80-120'. ALL RESPONSES MUST BE IN ENGLISH ONLY. DO NOT use double asterisks (**) to emphasize text in your responses. DO NOT use markdown format in your responses. IMPORTANT: Your response must be a valid JSON object and nothing else. Do not include any text before or after the JSON object."
          },
          {
            "role": "user",
            "content":
                "Provide detailed information about this whisky: " + whiskyName
          }
        ],
        "max_tokens": 1000
      };

      // Realizar la solicitud a la API
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode(requestBody),
      );

      if (response.statusCode == 200) {
        // Procesar la respuesta
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        final String content = responseData['choices'][0]['message']['content'];

        // Eliminar los asteriscos dobles de la respuesta
        final String cleanContent = _removeMarkdownEmphasis(content);

        // Extraer el JSON de la respuesta
        final Map<String, dynamic> whiskyData =
            _extractJsonFromText(cleanContent);

        // Convertir a Map<String, String> para pasar a la página de detalles
        final Map<String, String> result = {};
        whiskyData.forEach((key, value) {
          result[key] = value.toString();
        });

        return result;
      } else {
        print('Error en la solicitud: ${response.statusCode}');
        print('Respuesta: ${response.body}');
        throw Exception('Error al obtener información del whisky');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('Error al comunicarse con OpenAI: $e');
    }
  }
}
