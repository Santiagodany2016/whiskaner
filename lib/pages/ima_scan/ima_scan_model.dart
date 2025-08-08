import '/flutter_flow/flutter_flow_model.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class ImaScanModel extends FlutterFlowModel {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();

  // State field(s) for Camera
  bool hasPermission = false;
  bool isInitialized = false;
  CameraController? cameraController;
  List<CameraDescription> cameras = [];

  // Getters for compatibility with PhotoScan
  bool get isCameraInitialized => isInitialized;
  bool get isCameraPermissionGranted => hasPermission;

  // State field(s) for Image Capture
  XFile? capturedImage;
  bool isProcessing = false;

  // State field(s) for Analysis
  Map<String, String>? analysisResult;
  String? errorMessage;

  // State field(s) for TextField widget.
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  /// Initialization and disposal methods.

  void initState(BuildContext context) {}

  void dispose() {
    unfocusNode.dispose();
    textController?.dispose();
    cameraController?.dispose();
  }

  /// Action blocks are added here.

  /// Initialize camera
  Future<void> initCamera() async {
    // Verificar permisos
    hasPermission = await _checkPermissions();
    if (!hasPermission) return;

    // Obtener cámaras disponibles
    cameras = await availableCameras();
    if (cameras.isEmpty) {
      errorMessage = 'No se encontraron cámaras disponibles';
      return;
    }

    // Inicializar controlador con la cámara trasera
    cameraController = CameraController(
      cameras.first,
      ResolutionPreset.high,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.jpeg,
    );

    try {
      // Inicializar controlador
      await cameraController!.initialize();
      isInitialized = true;
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Error al inicializar la cámara: $e';
      isInitialized = false;
    }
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
      capturedImage = image;
      return image;
    } catch (e) {
      errorMessage = 'Error al capturar imagen: $e';
      return null;
    }
  }

  // Reiniciar cámara
  void resetCamera() {
    capturedImage = null;
    analysisResult = null;
    errorMessage = null;
  }

  /// Additional helper methods are added here.
}
