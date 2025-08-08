import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';
import 'ima_scan_model.dart';
export 'ima_scan_model.dart';

class ImaScanWidget extends StatefulWidget {
  const ImaScanWidget({Key? key}) : super(key: key);

  static const String routeName = 'ImaScan';
  static const String routePath = '/imaScan';

  @override
  _ImaScanWidgetState createState() => _ImaScanWidgetState();
}

class _ImaScanWidgetState extends State<ImaScanWidget> {
  late ImaScanModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ImaScanModel());

    _model.textController ??= TextEditingController();

    // Inicializar cámara
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    await _model.initCamera();
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  // Manejar errores de permisos
  Future<void> _handleCameraPermission() async {
    var status = await Permission.camera.status;

    if (status.isDenied) {
      status = await Permission.camera.request();
      if (status.isDenied) {
        // Mostrar diálogo explicativo
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Camera Permission Required'),
            content: const Text(
              'To scan images, we need access to the camera. Please grant permission in the app settings.',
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
      // Mostrar diálogo para abrir configuración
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

  // Capturar imagen
  Future<void> _captureImage() async {
    final image = await _model.captureImage();
    if (image != null && mounted) {
      setState(() {
        _model.isProcessing = true;
      });

      // Aquí iría la lógica para procesar la imagen y enviarla a OpenAI
      // Por ahora, simulamos un resultado después de un breve retraso
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        setState(() {
          _model.isProcessing = false;
          _model.analysisResult = {
            'nombre': 'Ejemplo de Whisky',
            'marca': 'Marca de Ejemplo',
            'tipo': 'Single Malt',
            'edad': '12 años',
            'region': 'Escocia',
            'notas': 'Notas de vainilla, caramelo y roble',
          };
        });
      }
    }
  }

  // Reiniciar el proceso
  void _resetScan() {
    setState(() {
      _model.resetCamera();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(_model.unfocusNode),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFFFFFAFA),
        appBar: AppBar(
          backgroundColor: Colors.black,
          automaticallyImplyLeading: false,
          title: Text(
            'Ima Scan',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'Product Sans',
              color: Colors.white,
              fontSize: 22.0,
              letterSpacing: 0.0,
            ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SingleChildScrollView(
          child: Container(
            width: MediaQuery.of(context).size.width,
            constraints: BoxConstraints(
              minHeight:
                  MediaQuery.of(context).size.height -
                  AppBar().preferredSize.height -
                  MediaQuery.of(context).padding.top,
            ),
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: Image.asset(
                  'assets/images/Untitled_design_(7).png',
                ).image,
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
                          style: FlutterFlowTheme.of(context).bodyMedium
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                ),
                                color: Color(0xFFF0F3F6),
                                fontSize: 18.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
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
                          style: FlutterFlowTheme.of(context).bodyMedium
                              .override(
                                font: GoogleFonts.poppins(),
                                color: Color(0xFFF6F9FC),
                                fontSize: 12.0,
                                letterSpacing: 0.0,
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
                          child: _buildMainContent(),
                        ),
                      ),
                      // Botones debajo del contenedor
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          0.0,
                          20.0,
                          0.0,
                          0.0,
                        ),
                        child: ElevatedButton.icon(
                          icon: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 24.0,
                          ),
                          label: Text(
                            'Take a Photo',
                            style: FlutterFlowTheme.of(context).bodyMedium
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                ),
                          ),
                          onPressed: () async {
                            if (!_model.hasPermission) {
                              await _handleCameraPermission();
                              await _initializeCamera();
                            } else if (_model.isInitialized &&
                                _model.cameraController != null) {
                              // Si la cámara está lista, capturar imagen
                              await _captureImage();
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
                      ),
                      // Botón "Scan this image" SIEMPRE visible
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          0.0,
                          10.0,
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
                            style: FlutterFlowTheme.of(context).bodyMedium
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                ),
                          ),
                          onPressed: _model.capturedImage == null
                              ? null
                              : () async {
                                  // Aquí iría la navegación a WhiskyDetailsPage
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Analyzing image...'),
                                      duration: Duration(seconds: 2),
                                    ),
                                  );

                                  // Simular navegación a detalles
                                  await Future.delayed(Duration(seconds: 2));

                                  // Aquí iría: context.pushNamed('WhiskyDetailsPage', queryParameters: whiskyData);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Would navigate to WhiskyDetailsPage',
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _model.capturedImage == null
                                ? Color(0xFF8B8B8B)
                                : Color(0xFFDA8320),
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
                      // Texto descriptivo
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          20.0,
                          20.0,
                          20.0,
                          0.0,
                        ),
                        child: Text(
                          'Take a photo of your whisky label to get detailed information',
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context).bodyMedium
                              .override(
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
      ),
    );
  }

  Widget _buildMainContent() {
    // Si hay un error, mostrar mensaje de error
    if (_model.errorMessage != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, color: Colors.red, size: 60),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                _model.errorMessage!,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ),
            ElevatedButton(
              onPressed: _initializeCamera,
              child: Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFDA8320),
              ),
            ),
          ],
        ),
      );
    }

    // Si no tiene permisos, mostrar solicitud de permisos
    if (!_model.hasPermission) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, color: Colors.white, size: 50),
            SizedBox(height: 10),
            Text(
              'Camera access is required to scan images',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    // Si está procesando, mostrar indicador de carga
    if (_model.isProcessing) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Color(0xFFDA8320)),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                'Analyzing image...',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }

    // Si hay una imagen capturada, mostrarla
    if (_model.capturedImage != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(6.0),
        child: Image.file(
          File(_model.capturedImage!.path),
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.contain,
        ),
      );
    }

    // Vista por defecto: vista previa de la cámara
    if (!_model.isInitialized || _model.cameraController == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, color: Colors.white, size: 50),
            SizedBox(height: 10),
            Text(
              'The captured image will be displayed here',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      );
    }

    // Solo la vista previa de la cámara sin botones
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.0),
      child: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: CameraPreview(_model.cameraController!),
      ),
    );
  }
}
