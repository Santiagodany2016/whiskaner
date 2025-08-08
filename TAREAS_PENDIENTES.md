# Tareas Pendientes - Whiskaner PWA

Este documento resume los problemas actuales y las tareas pendientes para completar la implementación de la PWA de Whiskaner.

## Problemas Identificados

### 1. Problemas con la Cámara
- ❌ La cámara no se activa en modo web
- ❌ No existen solicitudes de permisos de cámara
- ❌ Necesario implementar manejo específico para plataforma web

### 2. Problemas con el Sistema de Noticias
- ❌ Las noticias no se visualizan correctamente
- ❌ Se producen errores al cargar las noticias
- ❌ Posible problema de conexión con el backend en Railway

### 3. Problemas con la Funcionalidad PWA
- ❌ No tiene la funcionalidad de instalación como PWA
- ❌ Configuración incompleta en manifest.json o service worker

## Plan de Acción

### 1. Solucionar Problemas de Cámara

#### Implementar solicitud de permisos de cámara
```dart
Future<bool> requestCameraPermission() async {
  if (kIsWeb) {
    // En web, los permisos se solicitan automáticamente al intentar acceder a la cámara
    // pero podemos verificar si están disponibles
    try {
      final devices = await availableCameras();
      return devices.isNotEmpty;
    } catch (e) {
      print('Error al verificar permisos de cámara: $e');
      return false;
    }
  } else {
    // En móvil, solicitamos permisos explícitamente
    final status = await Permission.camera.request();
    return status.isGranted;
  }
}
```

#### Corregir inicialización de cámara para web
```dart
Future<void> initializeCamera() async {
  try {
    // Solicitar permisos primero
    final hasPermission = await requestCameraPermission();
    if (!hasPermission) {
      errorMessage = 'Camera permission denied';
      return;
    }
    
    // Obtener cámaras disponibles
    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      errorMessage = 'No cameras available';
      return;
    }
    
    // Inicializar controlador
    cameraController = CameraController(
      cameras[0],
      ResolutionPreset.medium,
      enableAudio: false,
    );
    
    await cameraController!.initialize();
    isCameraInitialized = true;
    
    // Notificar cambios
    if (mounted) setState(() {});
  } catch (e) {
    errorMessage = 'Error initializing camera: $e';
    print('Camera initialization error: $e');
  }
}
```

### 2. Solucionar Sistema de Noticias

#### Verificar conexión con el backend
- Implementar un sistema de verificación de conectividad
- Añadir reintentos automáticos en caso de fallo
- Mejorar mensajes de error para el usuario

#### Implementar manejo de errores robusto
```dart
Future<List<NewsItem>> getAllNews({
  String? type,
  String? region,
  bool? breaking,
  int limit = 50,
}) async {
  try {
    // Verificar conectividad primero
    final hasConnection = await checkConnectivity();
    if (!hasConnection) {
      throw Exception('No internet connection available');
    }
    
    // Construir URL con parámetros
    String url = '${ApiConfig.newsUrl}';
    // ... resto del código ...
    
    // Implementar reintentos
    int retryCount = 0;
    const maxRetries = 3;
    
    while (retryCount < maxRetries) {
      try {
        final response = await http
            .get(
              Uri.parse(url),
              headers: _headers,
            )
            .timeout(const Duration(seconds: 10));
            
        // Procesar respuesta...
        
        return newsList;
      } catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) rethrow;
        await Future.delayed(Duration(seconds: 2 * retryCount));
      }
    }
    
    throw Exception('Failed after multiple retries');
  } catch (e) {
    print('❌ Error fetching news: $e');
    throw Exception('Failed to load news: $e');
  }
}
```

### 3. Implementar Funcionalidad PWA Completa

#### Actualizar manifest.json
- Verificar que todos los campos necesarios estén presentes
- Asegurar que los iconos estén correctamente configurados
- Añadir configuraciones para la instalación

#### Implementar service worker adecuado
- Configurar correctamente el service worker para cacheo
- Implementar estrategias offline-first
- Asegurar que se registre correctamente

#### Añadir banner de instalación personalizado
```dart
Widget buildInstallPrompt() {
  // Solo mostrar en web y si no está ya instalado
  if (!kIsWeb || window.matchMedia('(display-mode: standalone)').matches) {
    return SizedBox();
  }
  
  return Container(
    padding: EdgeInsets.all(16),
    color: Colors.amber.shade100,
    child: Row(
      children: [
        Icon(Icons.add_to_home_screen),
        SizedBox(width: 16),
        Expanded(
          child: Text(
            'Install Whiskaner on your device for the best experience!',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        TextButton(
          onPressed: () {
            // Lógica para mostrar instrucciones de instalación
            showInstallInstructions();
          },
          child: Text('INSTALL'),
        ),
      ],
    ),
  );
}
```

## Priorización de Tareas

1. **ALTA**: Solucionar problemas de cámara - Es crítico para la funcionalidad principal de escaneo
2. **ALTA**: Corregir sistema de noticias - Funcionalidad clave recién implementada
3. **MEDIA**: Implementar funcionalidad PWA completa - Mejora la experiencia pero no bloquea funcionalidad

## Próximos Pasos

1. Implementar y probar las soluciones para la cámara
2. Verificar y corregir la conexión con el backend de noticias
3. Completar la configuración PWA y probar la instalación
4. Realizar pruebas exhaustivas en dispositivos móviles
5. Generar una nueva build de producción con todas las correcciones

---

Una vez completadas estas tareas, la aplicación Whiskaner PWA debería funcionar correctamente en dispositivos móviles, permitiendo tanto el escaneo de whiskies como la visualización de noticias, y ofreciendo una experiencia de instalación como aplicación nativa.