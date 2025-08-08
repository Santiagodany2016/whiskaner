import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../services/whisky_hybrid_service.dart';
import '../whiskaner_academy/whiskaner_academy_page.dart';
import '../../components/academy_app_bar_button_compact.dart';
import 'photo_scan_model.dart';
export 'photo_scan_model.dart';

class PhotoScanWidget extends StatefulWidget {
  const PhotoScanWidget({super.key});

  static String routeName = 'PhotoScan';
  static String routePath = '/photoScan';

  @override
  State<PhotoScanWidget> createState() => _PhotoScanWidgetState();
}

class _PhotoScanWidgetState extends State<PhotoScanWidget> {
  late PhotoScanModel _model;
  bool _isLoading = false;
  bool _isCameraView = false;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PhotoScanModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'PhotoScan'});

    // Initialize camera for all platforms
    _initializeCamera();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  // Method to initialize the camera
  Future<void> _initializeCamera() async {
    await _model.initCamera();
    if (mounted) {
      setState(() {});
    }
  }

  // Handle camera permission errors
  // Handle camera permission errors
  Future<void> _handleCameraPermission() async {
    if (kIsWeb) {
      // On web, try to initialize camera directly
      await _initializeCamera();
      return;
    }

    var status = await Permission.camera.status;

    if (status.isDenied) {
      status = await Permission.camera.request();
      if (status.isDenied) {
        // Show explanatory dialog
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Camera Permission Required'),
            content: const Text(
              'To scan images, we need camera access. Please grant permission in the app settings.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  openAppSettings();
                },
                child: const Text('Open Settings'),
              ),
            ],
          ),
        );
      }
    }

    if (status.isPermanentlyDenied) {
      // Show dialog to open settings
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Camera Permission Denied'),
          content: const Text(
            'Camera permission is permanently denied. Please enable it in the app settings.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                openAppSettings();
              },
              child: const Text('Open Settings'),
            ),
          ],
        ),
      );
    }
  }

  // Method to take a picture with the camera
  Future<void> _takePicture() async {
    final image = await _model.captureImage();
    if (image != null && mounted) {
      setState(() {
        _isCameraView = false;
      });
    } else if (_model.errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_model.errorMessage!),
          backgroundColor: Colors.red,
          duration: Duration(seconds: 4),
        ),
      );
    }
  }

  @override
  void dispose() {
    // Release camera resources when closing the screen
    _model.cameraController?.dispose();
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Color(0xFFFFFAFA),
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        leading: FlutterFlowIconButton(
          borderColor: Colors.transparent,
          borderRadius: 30.0,
          borderWidth: 1.0,
          buttonSize: 60.0,
          icon: Icon(Icons.arrow_back_rounded, color: Colors.white, size: 30.0),
          onPressed: () async {
            logFirebaseEvent('PHOTO_SCAN_arrow_back_rounded_ICN_ON_TAP');
            logFirebaseEvent('IconButton_navigate_to_home');
            context.pushReplacementNamed('Landing');
          },
        ),
        title: Text(
          'PhotoScan',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
                fontFamily: 'Product Sans',
                color: Colors.white,
                fontSize: 22.0,
                letterSpacing: 0.0,
              ),
        ),
        actions: [
          AcademyAppBarButtonCompact(),
        ],
        centerTitle: false,
        elevation: 2.0,
      ),
      body: SingleChildScrollView(
        child: Container(
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height -
                AppBar().preferredSize.height -
                MediaQuery.of(context).padding.top,
          ),
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: Image.asset('assets/images/Untitled_design_(7).png').image,
            ),
            gradient: LinearGradient(
              colors: [Colors.black, FlutterFlowTheme.of(context).secondary],
              stops: [0.0, 1.0],
              begin: AlignmentDirectional(0.0, -1.0),
              end: AlignmentDirectional(0, 1.0),
            ),
          ),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(color: Color(0x4F080808)),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    'assets/images/clearlogo.png',
                    width: 100.0,
                    height: 100.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        15.0,
                        0.0,
                        0.0,
                      ),
                      child: Text(
                        'Unlock the Spirit. Discover the Story',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(
                                  context,
                                ).bodyMedium.fontStyle,
                              ),
                              color: Color(0xFFF0F3F6),
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(
                                context,
                              ).bodyMedium.fontStyle,
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        7.0,
                        0.0,
                        0.0,
                      ),
                      child: Text(
                        'Explore the soul of every bottle \nfrom cask to character.',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(
                                  context,
                                ).bodyMedium.fontWeight,
                                fontStyle: FlutterFlowTheme.of(
                                  context,
                                ).bodyMedium.fontStyle,
                              ),
                              color: Color(0xFFF6F9FC),
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(
                                context,
                              ).bodyMedium.fontWeight,
                              fontStyle: FlutterFlowTheme.of(
                                context,
                              ).bodyMedium.fontStyle,
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        15.0,
                        0.0,
                        0.0,
                      ),
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.8,
                        height: MediaQuery.of(context).size.height * 0.4,
                        decoration: BoxDecoration(
                          color: Color(0xAD060606),
                          borderRadius: BorderRadius.circular(8.0),
                          border: Border.all(
                            color: Color(0xFFDA8320),
                            width: 2,
                          ),
                        ),
                        child: _isCameraView &&
                                _model.cameraController != null &&
                                _model.cameraController!.value.isInitialized
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(6.0),
                                child: CameraPreview(_model.cameraController!),
                              )
                            : _model.capturedImage != null
                                ? ClipRRect(
                                    borderRadius: BorderRadius.circular(6.0),
                                    child: kIsWeb
                                        ? Image.network(
                                            _model.capturedImage!.path,
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.contain,
                                          )
                                        : Image.file(
                                            _model.capturedImage!,
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.contain,
                                          ),
                                  )
                                : Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.camera_alt,
                                        color: Colors.white,
                                        size: 50,
                                      ),
                                      SizedBox(height: 10),
                                      Text(
                                        'The captured image will be displayed here',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              font: GoogleFonts.poppins(),
                                              color: Colors.white,
                                              letterSpacing: 0.0,
                                            ),
                                      ),
                                    ],
                                  ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        20.0,
                        0.0,
                        0.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _isCameraView
                              ? ElevatedButton.icon(
                                  icon: Icon(
                                    Icons.camera,
                                    color: Colors.white,
                                    size: 24.0,
                                  ),
                                  label: Text(
                                    'Capture',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                  ),
                                  onPressed: () async {
                                    logFirebaseEvent(
                                      'PHOTO_SCAN_CAPTURE_BTN_ON_TAP',
                                    );
                                    await _takePicture();
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFDA8320),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                )
                              : ElevatedButton.icon(
                                  icon: Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 24.0,
                                  ),
                                  label: Text(
                                    'Take a Photo',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w600,
                                          ),
                                          color: Colors.white,
                                          fontSize: 16.0,
                                        ),
                                  ),
                                  onPressed: () async {
                                    logFirebaseEvent(
                                      'PHOTO_SCAN_TAKE_PHOTO_BTN_ON_TAP',
                                    );

                                    if (kIsWeb) {
                                      // On web, try to initialize camera
                                      await _initializeCamera();
                                      if (_model.isCameraInitialized) {
                                        setState(() {
                                          _isCameraView = true;
                                        });
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              _model.errorMessage ??
                                                  'Camera not available on web. Please use mobile device.',
                                            ),
                                            backgroundColor: Colors.red,
                                            duration: Duration(seconds: 4),
                                          ),
                                        );
                                      }
                                    } else if (_model.isCameraInitialized) {
                                      // Show camera view
                                      setState(() {
                                        _isCameraView = true;
                                      });
                                    } else if (!_model
                                        .isCameraPermissionGranted) {
                                      // Handle camera permission
                                      await _handleCameraPermission();
                                      await _initializeCamera();
                                      if (_model.isCameraInitialized) {
                                        setState(() {
                                          _isCameraView = true;
                                        });
                                      }
                                    } else {
                                      // Try to initialize camera again
                                      await _initializeCamera();
                                      if (_model.isCameraInitialized) {
                                        setState(() {
                                          _isCameraView = true;
                                        });
                                      }
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0xFFDA8320),
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20,
                                      vertical: 12,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        20.0,
                        0.0,
                        0.0,
                      ),
                      child: ElevatedButton.icon(
                        icon: Icon(
                          Icons.document_scanner,
                          color: Colors.white,
                          size: 24.0,
                        ),
                        label: Text(
                          'Scan this image',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                    ),
                                    color: Colors.white,
                                    fontSize: 16.0,
                                  ),
                        ),
                        onPressed: (_model.capturedImage == null ||
                                _isLoading ||
                                _isCameraView)
                            ? null // Disabled if no image, loading, or in camera view
                            : () async {
                                logFirebaseEvent(
                                  'PHOTO_SCAN_SCAN_THIS_IMAGE_BTN_ON_TAP',
                                );

                                // Show loading indicator
                                setState(() {
                                  _isLoading = true;
                                });

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Analyzing image...'),
                                    duration: Duration(seconds: 2),
                                  ),
                                );

                                try {
                                  // HYBRID INTEGRATION: Use WhiskyHybridService instead of OpenAIService directly
                                  // EASY ROLLBACK: Change WhiskyHybridService to OpenAIService to return to original behavior
                                  final whiskyData = await WhiskyHybridService
                                      .analyzeWhiskyImage(
                                    _model.capturedImage!,
                                  );

                                  // Navigate to details page with obtained data
                                  context.pushNamed(
                                    'WhiskyDetailsPage',
                                    queryParameters: whiskyData,
                                  );
                                } catch (e) {
                                  print('Error analyzing image: $e');
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Error analyzing image. Please try again.',
                                      ),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } finally {
                                  setState(() {
                                    _isLoading = false;
                                  });
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFDA8320),
                          disabledBackgroundColor: Color(0xFF8B8B8B),
                          padding: EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          minimumSize: Size(200, 50),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        20.0,
                        20.0,
                        20.0,
                        0.0,
                      ),
                      child: Text(
                        _isLoading
                            ? 'Analyzing image...'
                            : _isCameraView
                                ? 'Point the camera at the whisky label and press "Capture"'
                                : _model.capturedImage == null
                                    ? 'Take a photo of your whisky label to get detailed information'
                                    : 'Press "Scan this image" to analyze the label and get detailed information',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FontWeight.w500,
                              ),
                              color: Color(0xFFECF0F4),
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
