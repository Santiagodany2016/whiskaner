import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import '../../services/whisky_hybrid_service.dart';
import '../whiskaner_academy/whiskaner_academy_page.dart';
import '../../components/academy_app_bar_button_compact.dart';
import 'write_name_model.dart';
export 'write_name_model.dart';

class WriteNameWidget extends StatefulWidget {
  const WriteNameWidget({super.key});

  static String routeName = 'WriteName';
  static String routePath = '/WriteName';

  @override
  State<WriteNameWidget> createState() => _WriteNameWidgetState();
}

class _WriteNameWidgetState extends State<WriteNameWidget> {
  late WriteNameModel _model;
  bool _isLoading = false;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WriteNameModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'WriteName'});
    _model.writNameTextController ??= TextEditingController(text: '');
    _model.writNameFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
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
            logFirebaseEvent('WRITE_NAME_arrow_back_rounded_ICN_ON_TAP');
            logFirebaseEvent('IconButton_navigate_to_home');
            context.pushReplacementNamed('Landing');
          },
        ),
        title: Text(
          'Write Name',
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
          height: double.infinity,
          decoration: BoxDecoration(color: Color(0x7D080808)),
          child: SingleChildScrollView(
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
                              fontFamily: 'Poppins',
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
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Poppins',
                              color: Color(0xFFF6F9FC),
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        10.0,
                        0.0,
                        0.0,
                      ),
                      child: Text(
                        'Write the name of your favorite whisky.',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Poppins',
                              color: Color(0xFFF0D80E),
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        0.0,
                        5.0,
                        0.0,
                        0.0,
                      ),
                      child: Text(
                        'Position the label clearly in the frame and tap the button',
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Poppins',
                              color: Color(0xFFECF0F4),
                              fontSize: 10.0,
                              letterSpacing: 0.0,
                            ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(maxWidth: 600.0),
                    decoration: BoxDecoration(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            20.0,
                            0.0,
                            0.0,
                            5.0,
                          ),
                          child: Text(
                            'Write Name Here',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  color: Color(0xFFA5AAB4),
                                  fontSize: 12.0,
                                ),
                          ),
                        ),
                        Row(
                          children: [
                            // Text field
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                  15.0,
                                  0.0,
                                  5.0,
                                  0.0,
                                ),
                                child: TextFormField(
                                  controller: _model.writNameTextController,
                                  focusNode: _model.writNameFocusNode,
                                  autofocus: true,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: true,
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          color: Color(0xFFA5AAB4),
                                          fontSize: 11.0,
                                          letterSpacing: 0.0,
                                        ),
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          fontFamily: 'Poppins',
                                          color: Color(0xFFA5AAB4),
                                          fontSize: 11.0,
                                          letterSpacing: 0.0,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 0.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Colors.transparent,
                                        width: 0.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).error,
                                        width: 0.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: FlutterFlowTheme.of(
                                          context,
                                        ).error,
                                        width: 0.0,
                                      ),
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                    filled: true,
                                    fillColor: Color(0x0FFFFFFF),
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                      20.0,
                                      15.0,
                                      20.0,
                                      15.0,
                                    ),
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        fontFamily: 'Poppins',
                                        color: Color(0xFFA5AAB4),
                                        fontSize: 11.0,
                                        letterSpacing: 0.0,
                                      ),
                                  keyboardType: TextInputType.text,
                                  validator: _model
                                      .writNameTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),

                            // Send button
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                5.0,
                                0.0,
                                15.0,
                                0.0,
                              ),
                              child: ElevatedButton(
                                onPressed: _isLoading
                                    ? null // Disabled if loading
                                    : () async {
                                        logFirebaseEvent(
                                          'WRITE_NAME_SEND_BTN_ON_TAP',
                                        );

                                        // Get the whisky name
                                        final whiskyName =
                                            _model.writNameTextController.text;

                                        // Verify it's not empty
                                        if (whiskyName.isEmpty) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Please enter a whisky name',
                                              ),
                                              backgroundColor: Colors.red,
                                            ),
                                          );
                                          return;
                                        }

                                        // Show loading indicator
                                        setState(() {
                                          _isLoading = true;
                                        });

                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Getting information about the whisky...',
                                            ),
                                            duration: Duration(seconds: 2),
                                          ),
                                        );

                                        try {
                                          // Update application state
                                          logFirebaseEvent(
                                            'Button_update_app_state',
                                          );
                                          FFAppState().awaitingReply = true;
                                          FFAppState().prompt = whiskyName;
                                          FFAppState().update(() {});

                                          // INTEGRACIÓN HÍBRIDA: Usar WhiskyHybridService en lugar de OpenAIService directamente
                                          // FÁCIL ROLLBACK: Cambiar WhiskyHybridService por OpenAIService para volver al comportamiento original
                                          final whiskyData =
                                              await WhiskyHybridService
                                                  .getWhiskyInfoByName(
                                            whiskyName,
                                          );

                                          // Navigate to details page with the obtained data
                                          logFirebaseEvent(
                                            'Button_navigate_to',
                                          );
                                          context.pushNamed(
                                            WhiskyDetailsPageWidget.routeName,
                                            queryParameters: whiskyData,
                                          );
                                        } catch (e) {
                                          print(
                                            'Error getting whisky information: $e',
                                          );
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Error getting whisky information. Please try again.',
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
                                    horizontal: 15,
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                child: _isLoading
                                    ? SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : Icon(
                                        Icons.send,
                                        color: Colors.white,
                                        size: 20.0,
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                  child: GradientText(
                    'Did you know that...',
                    textAlign: TextAlign.start,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Poppins',
                          color: Color(0xFFF0D80E),
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                        ),
                    colors: [
                      Color(0xFFDBD244),
                      FlutterFlowTheme.of(context).secondary,
                    ],
                    gradientDirection: GradientDirection.ltr,
                    gradientType: GradientType.linear,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0, 0.0),
                  child: Card(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    color: Color(0xA0000000),
                    elevation: 12.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        GradientText(
                          'The Origin of Liquid Fire',
                          textAlign: TextAlign.start,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF0D80E),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                          colors: [
                            Color(0xFFF0D80E),
                            FlutterFlowTheme.of(context).secondary,
                          ],
                          gradientDirection: GradientDirection.ltr,
                          gradientType: GradientType.linear,
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            5.0,
                            0.0,
                            0.0,
                          ),
                          child: Text(
                            '* Whisky dates back to the 15th century in Scotland and Ireland.\n  \n* Monks distilled it for medicinal purposes.\n\n* Its original name was \"uisce beatha\", meaning \"water of life.\"',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  color: Colors.white,
                                  fontSize: 10.0,
                                  letterSpacing: 0.0,
                                  lineHeight: 1.0,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 0.0),
                  child: Card(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    color: Color(0xA0000000),
                    elevation: 12.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        GradientText(
                          'Banned but Not Forgotten',
                          textAlign: TextAlign.start,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF0D80E),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                          colors: [
                            Color(0xFFF0D80E),
                            FlutterFlowTheme.of(context).secondary,
                          ],
                          gradientDirection: GradientDirection.ltr,
                          gradientType: GradientType.linear,
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            5.0,
                            0.0,
                            0.0,
                          ),
                          child: Text(
                            '*  During U.S. Prohibition (1920–1933), whisky was sold as medicine.\n\n*  Only six distilleries were licensed to produce it legally.\n\n*  Doctors prescribed \"one ounce every three hours.\"',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  color: Colors.white,
                                  fontSize: 10.0,
                                  letterSpacing: 0.0,
                                  lineHeight: 1.0,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 15.0),
                  child: Card(
                    clipBehavior: Clip.antiAliasWithSaveLayer,
                    color: Color(0xA0000000),
                    elevation: 12.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        GradientText(
                          'The First Legal Distillery',
                          textAlign: TextAlign.start,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF0D80E),
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                  ),
                          colors: [
                            Color(0xFFF0D80E),
                            FlutterFlowTheme.of(context).secondary,
                          ],
                          gradientDirection: GradientDirection.ltr,
                          gradientType: GradientType.linear,
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                            0.0,
                            5.0,
                            0.0,
                            0.0,
                          ),
                          child: Text(
                            '*  Bushmills in Ireland received its license in 1608.\n\n*  It\'s the world\'s oldest distillery still in operation.\n\n*  Its legacy has survived wars, prohibition, and centuries of change.',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  color: Colors.white,
                                  fontSize: 10.0,
                                  letterSpacing: 0.0,
                                  lineHeight: 1.0,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
