# PhotoScan: Funcionalidad y Objetivos

## Objetivo Principal

La funcionalidad PhotoScan en la aplicación Whiskaner tiene como objetivo principal permitir a los usuarios capturar imágenes de etiquetas de whisky para su posterior análisis y reconocimiento. Esta característica es fundamental para la experiencia de usuario, ya que facilita la identificación y catalogación de whiskies sin necesidad de introducir manualmente los datos.

## Funciones Principales

1. **Captura de Imágenes**: Permite a los usuarios tomar fotografías de etiquetas de whisky directamente desde la aplicación.

2. **Procesamiento de Imágenes**: Prepara las imágenes capturadas para su análisis, asegurando que tengan la calidad y formato adecuados.

3. **Integración con Sistema de Reconocimiento**: Conecta con sistemas de análisis de imágenes para extraer información relevante de las etiquetas fotografiadas.

4. **Gestión de Permisos**: Maneja adecuadamente los permisos de cámara necesarios para funcionar correctamente en diferentes dispositivos.

5. **Experiencia de Usuario Fluida**: Proporciona una interfaz intuitiva que guía al usuario durante el proceso de escaneo.

## Lenguaje y Tecnologías

- **Lenguaje de Programación**: Desarrollado en Dart utilizando el framework Flutter.
- **Framework UI**: Flutter para crear una interfaz de usuario consistente en múltiples plataformas.
- **Gestión de Estado**: Utiliza el patrón de gestión de estado recomendado por FlutterFlow para mantener la coherencia de los datos.
- **Paquetes Clave**:
  - `camera`: Para acceso y control avanzado de la cámara del dispositivo
  - `permission_handler`: Para gestionar los permisos de acceso a la cámara
  - `path_provider`: Para gestionar rutas de almacenamiento de imágenes
  - `http`: Para comunicación con APIs externas

## Casos de Uso

1. **Identificación Rápida**: Usuarios que desean identificar rápidamente un whisky desconocido.
2. **Catalogación**: Coleccionistas que quieren añadir nuevos whiskies a su colección digital.
3. **Comparación de Productos**: Usuarios que desean comparar información entre diferentes whiskies.
4. **Compartir Descubrimientos**: Facilita compartir nuevos descubrimientos con otros entusiastas.

## Requisitos Funcionales

1. La función debe ser accesible desde la navegación principal de la aplicación.
2. Debe solicitar permisos de cámara de manera clara y comprensible.
3. Debe proporcionar retroalimentación visual durante el proceso de captura.
4. Debe manejar adecuadamente los errores de captura o procesamiento.
5. Debe integrarse con el resto de la aplicación para utilizar la información obtenida.

## Requisitos No Funcionales

1. **Rendimiento**: El tiempo de respuesta para la captura y procesamiento inicial debe ser inferior a 3 segundos.
2. **Compatibilidad**: Debe funcionar en diversos dispositivos Android e iOS.
3. **Usabilidad**: La interfaz debe ser intuitiva y accesible para usuarios de todas las edades.
4. **Fiabilidad**: Debe manejar adecuadamente situaciones como baja iluminación o etiquetas parcialmente visibles.

# Arquitectura Propuesta para PhotoScan

## Arquitectura General

La arquitectura propuesta para la funcionalidad PhotoScan se basa en el patrón de diseño Model-View-Controller (MVC) adaptado al contexto de Flutter, utilizando el plugin `camera` para un control avanzado de la cámara del dispositivo.

```
┌─────────────────────────────────────────────────────────────┐
│                     PhotoScan Feature                        │
├─────────────┬─────────────────────────┬─────────────────────┤
│   Models    │        Views            │     Controllers     │
├─────────────┼─────────────────────────┼─────────────────────┤
│             │                         │                     │
│ PhotoScan   │ PhotoScanPage           │ PhotoScanController │
│ Model       │ CameraPreviewWidget     │                     │
│             │ ImagePreviewWidget      │                     │
│             │ ScanResultWidget        │                     │
│             │                         │                     │
└─────────────┴─────────────────────────┴─────────────────────┘
       │                 │                       │
       │                 │                       │
       ▼                 ▼                       ▼
┌─────────────┐ ┌─────────────────────┐ ┌─────────────────────┐
│  Services   │ │     Repositories    │ │      Utilities      │
├─────────────┤ ├─────────────────────┤ ├─────────────────────┤
│             │ │                     │ │                     │
│ OpenAI      │ │ WhiskyRepository    │ │ ImageProcessor     │
│ Service     │ │                     │ │ PermissionHandler  │
│             │ │                     │ │                     │
└─────────────┘ └─────────────────────┘ └─────────────────────┘
```

## Componentes Principales

### 1. Modelos

- **PhotoScanModel**: Almacena el estado de la sesión de escaneo, incluyendo:
  - Estado de la cámara
  - Imagen capturada
  - Resultado del análisis
  - Estado de carga

### 2. Vistas

- **PhotoScanPage**: Página principal que contiene la interfaz de usuario completa.
- **CameraPreviewWidget**: Widget que muestra la vista previa de la cámara en tiempo real.
- **ImagePreviewWidget**: Widget que muestra la imagen capturada para su revisión.
- **ScanResultWidget**: Widget que muestra el resultado del análisis de la imagen.

### 3. Controladores

- **PhotoScanController**: Gestiona la lógica de negocio, incluyendo:
  - Inicialización y control de la cámara
  - Captura de imágenes
  - Procesamiento de imágenes
  - Comunicación con el servicio OpenAI
  - Navegación entre estados

### 4. Servicios

- **OpenAIService**: Gestiona la comunicación con la API de OpenAI para el análisis de imágenes.

### 5. Repositorios

- **WhiskyRepository**: Gestiona el almacenamiento y recuperación de datos de whiskies.

### 6. Utilidades

- **ImageProcessor**: Proporciona funciones para procesar y optimizar imágenes.
- **PermissionHandler**: Gestiona los permisos de cámara y almacenamiento.

## Estructura de Archivos

```
lib/
├── pages/
│   └── photo_scan/
│       ├── photo_scan_page.dart
│       ├── photo_scan_model.dart
│       ├── photo_scan_controller.dart
│       └── widgets/
│           ├── camera_preview_widget.dart
│           ├── image_preview_widget.dart
│           └── scan_result_widget.dart
├── services/
│   └── openai_service.dart
├── repositories/
│   └── whisky_repository.dart
└── utils/
    ├── image_processor.dart
    └── permission_handler.dart
```

# Flujo de Usuario

El flujo de usuario para la funcionalidad PhotoScan se divide en las siguientes etapas:

## 1. Acceso a la Funcionalidad

El usuario accede a la funcionalidad PhotoScan desde la navegación principal de la aplicación.

## 2. Solicitud de Permisos

Si es la primera vez que el usuario utiliza la funcionalidad, la aplicación solicita los permisos necesarios (cámara y posiblemente almacenamiento).

## 3. Vista Previa de la Cámara

Una vez concedidos los permisos, se muestra la vista previa de la cámara en tiempo real, con las siguientes características:
- Enfoque automático
- Control de flash
- Guía visual para alinear la etiqueta
- Botón de captura prominente

## 4. Captura de Imagen

El usuario captura la imagen de la etiqueta del whisky. La aplicación proporciona retroalimentación visual durante este proceso.

## 5. Revisión de la Imagen

Se muestra la imagen capturada para que el usuario pueda revisarla. El usuario puede:
- Aceptar la imagen y continuar con el análisis
- Rechazar la imagen y volver a capturar

## 6. Análisis de la Imagen

Una vez aceptada la imagen, la aplicación:
- Muestra un indicador de carga
- Procesa la imagen para optimizarla
- Envía la imagen al servicio OpenAI para su análisis
- Recibe y procesa la respuesta

## 7. Presentación de Resultados

Se muestran los resultados del análisis, incluyendo:
- Nombre del whisky
- Marca
- Tipo
- Edad
- Región de origen
- Notas de cata
- Otros detalles relevantes

## 8. Acciones Posteriores

El usuario puede realizar diversas acciones con los resultados:
- Guardar en su colección
- Compartir con otros usuarios
- Ver detalles adicionales
- Volver a escanear otra etiqueta

# Implementación del Plugin Camera

## Configuración Inicial

### 1. Agregar Dependencias

Añadir las siguientes dependencias al archivo `pubspec.yaml`:

```yaml
dependencies:
  camera: ^0.10.5+5
  path_provider: ^2.1.1
  permission_handler: ^11.0.1
```

### 2. Configuración de Permisos

#### Android

Añadir los siguientes permisos al archivo `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-feature android:name="android.hardware.camera" />
<uses-feature android:name="android.hardware.camera.autofocus" />
```

#### iOS

Añadir las siguientes descripciones al archivo `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Esta aplicación necesita acceso a la cámara para escanear etiquetas de whisky</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Esta aplicación necesita acceso a la galería para guardar las imágenes escaneadas</string>
```

## Implementación del Controlador de Cámara

```dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class PhotoScanController {
  CameraController? cameraController;
  List<CameraDescription> cameras = [];
  bool isInitialized = false;
  bool hasPermission = false;

  // Inicializar cámara
  Future<void> initCamera() async {
    // Verificar permisos
    hasPermission = await _checkPermissions();
    if (!hasPermission) return;

    // Obtener cámaras disponibles
    cameras = await availableCameras();
    if (cameras.isEmpty) return;

    // Inicializar controlador con la cámara trasera
    cameraController = CameraController(
      cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    // Inicializar controlador
    await cameraController!.initialize();
    isInitialized = true;
  }

  // Verificar y solicitar permisos
  Future<bool> _checkPermissions() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      status = await Permission.camera.request();
    }
    return status.isGranted;
  }

  // Capturar imagen
  Future<XFile?> captureImage() async {
    if (!isInitialized || cameraController == null) return null;
    
    try {
      // Configurar flash si es necesario
      await cameraController!.setFlashMode(FlashMode.auto);
      
      // Capturar imagen
      final XFile image = await cameraController!.takePicture();
      return image;
    } catch (e) {
      print('Error al capturar imagen: $e');
      return null;
    }
  }

  // Liberar recursos
  void dispose() {
    cameraController?.dispose();
  }
}
```

## Implementación de la Vista de Cámara

```dart
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../photo_scan_controller.dart';

class CameraPreviewWidget extends StatelessWidget {
  final PhotoScanController controller;
  final Function(XFile) onImageCaptured;

  const CameraPreviewWidget({
    Key? key,
    required this.controller,
    required this.onImageCaptured,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!controller.isInitialized || controller.cameraController == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Stack(
      children: [
        // Vista previa de la cámara
        CameraPreview(controller.cameraController!),
        
        // Guía para alinear la etiqueta
        Center(
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.width * 0.5,
            decoration: BoxDecoration(
              border: Border.all(
                color: Colors.white,
                width: 2.0,
              ),
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
        ),
        
        // Botón de captura
        Positioned(
          bottom: 30.0,
          left: 0,
          right: 0,
          child: Center(
            child: ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text('Capturar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFDA8320),
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              onPressed: () async {
                final image = await controller.captureImage();
                if (image != null) {
                  onImageCaptured(image);
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
```

# Integración con OpenAI para Reconocimiento de Etiquetas

## Servicio OpenAI

```dart
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class OpenAIService {
  static const String apiUrl = 'https://api.openai.com/v1/chat/completions';
  static const String apiKey = 'YOUR_OPENAI_API_KEY'; // Usar variables de entorno en producción

  // Analizar imagen de whisky
  static Future<Map<String, String>> analyzeWhiskyImage(File imageFile) async {
    try {
      // Convertir imagen a base64
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);
      
      // Preparar solicitud a OpenAI
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-4-vision-preview',
          'messages': [
            {
              'role': 'user',
              'content': [
                {
                  'type': 'text',
                  'text': 'Analiza esta etiqueta de whisky y extrae la siguiente información: nombre, marca, tipo, edad, región de origen, notas de cata y cualquier otra información relevante. Responde en formato JSON.'
                },
                {
                  'type': 'image_url',
                  'image_url': {
                    'url': 'data:image/jpeg;base64,$base64Image'
                  }
                }
              ]
            }
          ],
          'max_tokens': 1000,
        }),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        
        // Parsear respuesta JSON
        final whiskyData = jsonDecode(content);
        
        // Convertir a Map<String, String> para pasar como queryParameters
        final Map<String, String> queryParams = {};
        whiskyData.forEach((key, value) {
          queryParams[key] = value.toString();
        });
        
        return queryParams;
      } else {
        throw Exception('Error en la respuesta de OpenAI: ${response.statusCode}');
      }
    } catch (e) {
      print('Error al analizar la imagen: $e');
      throw Exception('Error al analizar la imagen: $e');
    }
  }
}
```

# Manejo de Errores y Casos Extremos

## Estrategia de Manejo de Errores

La implementación debe incluir un manejo robusto de errores para garantizar una experiencia de usuario fluida incluso cuando ocurren problemas:

### 1. Errores de Permisos

```dart
Future<void> handleCameraPermission(BuildContext context) async {
  var status = await Permission.camera.status;
  
  if (status.isDenied) {
    status = await Permission.camera.request();
    if (status.isDenied) {
      // Mostrar diálogo explicativo
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Permiso de cámara requerido'),
          content: const Text('Para escanear etiquetas de whisky, necesitamos acceso a la cámara. Por favor, concede el permiso en la configuración de la aplicación.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                openAppSettings();
              },
              child: const Text('Abrir configuración'),
            ),
          ],
        ),
      );
    }
  }
  
  if (status.isPermanentlyDenied) {
    // Mostrar diálogo para abrir configuración
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Permiso de cámara denegado'),
        content: const Text('El permiso de cámara está permanentemente denegado. Por favor, habilítalo en la configuración de la aplicación.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              openAppSettings();
            },
            child: const Text('Abrir configuración'),
          ),
        ],
      ),
    );
  }
}
```

### 2. Errores de Cámara

```dart
void handleCameraError(BuildContext context, String error) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('Error de cámara: $error'),
      backgroundColor: Colors.red,
      action: SnackBarAction(
        label: 'Reintentar',
        onPressed: () {
          // Reiniciar cámara
          initCamera();
        },
      ),
    ),
  );
}
```

### 3. Errores de Análisis

```dart
void handleAnalysisError(BuildContext context, String error) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Error de análisis'),
      content: Text('No se pudo analizar la imagen: $error\n\n¿Deseas intentar nuevamente?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            // Volver a la vista de cámara
            setState(() {
              _model.capturedImage = null;
            });
          },
          child: const Text('Reintentar'),
        ),
      ],
    ),
  );
}
```

### 4. Manejo de Condiciones de Iluminación

```dart
void checkLightingConditions() {
  if (cameraController != null && cameraController!.value.isInitialized) {
    cameraController!.getExposureOffset().then((value) {
      if (value < -1.0) {
        // Condiciones de poca luz
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Poca luz detectada. Considera usar el flash para mejores resultados.'),
            duration: Duration(seconds: 3),
          ),
        );
        
        // Activar flash automáticamente
        cameraController!.setFlashMode(FlashMode.torch);
      }
    });
  }
}
```

# Pasos para la Implementación

1. **Configuración del Entorno**:
   - Añadir las dependencias necesarias al archivo `pubspec.yaml`
   - Configurar los permisos en Android e iOS

2. **Creación de la Estructura de Archivos**:
   - Crear los directorios y archivos según la estructura propuesta

3. **Implementación del Modelo**:
   - Desarrollar el `PhotoScanModel` para gestionar el estado

4. **Implementación del Controlador**:
   - Desarrollar el `PhotoScanController` para gestionar la lógica de negocio

5. **Implementación de las Vistas**:
   - Desarrollar los widgets para la interfaz de usuario

6. **Integración con OpenAI**:
   - Implementar el servicio para comunicarse con la API de OpenAI

7. **Implementación del Manejo de Errores**:
   - Añadir el código para manejar los diferentes tipos de errores

8. **Pruebas**:
   - Probar la funcionalidad en diferentes dispositivos y condiciones

9. **Optimización**:
   - Mejorar el rendimiento y la experiencia de usuario según sea necesario

# Conclusión

La arquitectura propuesta para la funcionalidad PhotoScan en la aplicación Whiskaner proporciona una solución robusta y escalable para la captura y análisis de etiquetas de whisky. Utilizando el plugin `camera` en lugar de `image_picker`, se logra un mayor control sobre la cámara, lo que resulta en una mejor calidad de imagen y una experiencia de usuario más fluida.

La implementación sigue las mejores prácticas de desarrollo en Flutter, utilizando un patrón de diseño claro y una estructura de archivos organizada. Además, se ha prestado especial atención al manejo de errores y casos extremos para garantizar una experiencia de usuario consistente en todas las situaciones.

Con esta arquitectura, la aplicación Whiskaner podrá ofrecer a sus usuarios una forma eficiente y confiable de identificar y catalogar whiskies a través de sus etiquetas, cumpliendo con todos los requisitos funcionales y no funcionales especificados.