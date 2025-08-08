import '/flutter_flow/flutter_flow_util.dart';
import 'photo_scan_widget.dart' show PhotoScanWidget;
import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;

class PhotoScanModel extends FlutterFlowModel<PhotoScanWidget> {
  // State to store captured image
  File? capturedImage;

  // Properties for camera package
  List<CameraDescription> cameras = [];
  CameraController? cameraController;
  bool isCameraInitialized = false;
  bool isCameraPermissionGranted = false;
  String? errorMessage;
  bool isProcessing = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    // Release camera resources when closing the screen
    cameraController?.dispose();
  }

  /// Initialize camera
  /// Initialize camera
  Future<void> initCamera() async {
    try {
      // Check permissions first
      isCameraPermissionGranted = await _checkPermissions();
      if (!isCameraPermissionGranted && !kIsWeb) {
        errorMessage = 'Camera permission denied';
        return;
      }

      // Get available cameras
      cameras = await availableCameras();
      if (cameras.isEmpty) {
        errorMessage = 'No cameras found';
        return;
      }

      // Initialize controller with rear camera
      final rearCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back,
        orElse: () => cameras.first,
      );

      cameraController = CameraController(
        rearCamera,
        ResolutionPreset.high,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.jpeg,
      );

      // Initialize controller - this will trigger permission request on web
      await cameraController!.initialize();
      isCameraInitialized = true;
      isCameraPermissionGranted = true;
      errorMessage = null;
    } catch (e) {
      errorMessage = 'Error initializing camera: $e';
      isCameraInitialized = false;
      isCameraPermissionGranted = false;

      // Handle specific permission errors
      if (e.toString().contains('Permission') ||
          e.toString().contains('NotAllowed')) {
        errorMessage = 'Camera permission denied. Please allow camera access.';
      }
    }
  }

  // Check and request permissions
  Future<bool> _checkPermissions() async {
    // On web, browser handles permissions
    if (kIsWeb) {
      try {
        // On web, permissions are requested when trying to access camera
        // We'll let the camera initialization handle the permission request
        return true;
      } catch (e) {
        errorMessage = 'Error requesting camera permissions: $e';
        return false;
      }
    } else {
      // On mobile devices, use permission_handler
      var status = await Permission.camera.status;
      if (!status.isGranted) {
        status = await Permission.camera.request();
      }
      return status.isGranted;
    }
  }

  // Capture image
  Future<XFile?> captureImage() async {
    if (!isCameraInitialized || cameraController == null) return null;

    try {
      // Set flash if needed (not on web)
      if (!kIsWeb) {
        await cameraController!.setFlashMode(FlashMode.auto);
      }

      // Capture image
      final XFile image = await cameraController!.takePicture();

      // Handle captured image based on platform
      if (!kIsWeb) {
        capturedImage = File(image.path);
      }

      return image;
    } catch (e) {
      errorMessage = 'Error capturing image: $e';
      return null;
    }
  }

  // Reset camera
  void resetCamera() {
    capturedImage = null;
    errorMessage = null;
  }
}
