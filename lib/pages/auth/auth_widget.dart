import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'auth_model.dart';
export 'auth_model.dart';

class AuthWidget extends StatefulWidget {
  const AuthWidget({super.key});

  static const String routeName = '/auth';
  static const String routePath = '/auth';

  @override
  State<AuthWidget> createState() => _AuthWidgetState();
}

class _AuthWidgetState extends State<AuthWidget> {
  late AuthModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AuthModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Auth'});
    _model.emailAddressTextController ??= TextEditingController();
    _model.emailAddressFocusNode ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();

    _model.passwordConfirmTextController ??= TextEditingController();
    _model.passwordConfirmFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  void _toggleAuthMode() {
    setState(() {
      _model.isSignUp = !_model.isSignUp;
    });
  }

  Future<void> _handleSignUp() async {
    logFirebaseEvent('AUTH_PAGE_Button_ON_TAP');
    logFirebaseEvent('Button_auth');
    final user = await authManager.createAccountWithEmail(
      context,
      _model.emailAddressTextController.text,
      _model.passwordTextController.text,
    );
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error creating account'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    logFirebaseEvent('Button_backend_call');
    // Navigate after successful signup

    await UsersRecord.collection
        .doc(user.uid)
        .update(
          createUsersRecordData(
            email: _model.emailAddressTextController.text,
            displayName: _model.emailAddressTextController.text,
            createdTime: getCurrentTimestamp,
          ),
        );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Account created successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _handleSignIn() async {
    logFirebaseEvent('AUTH_PAGE_Button_ON_TAP');
    // Navigate after successful signin
    final user = await authManager.signInWithEmail(
      context,
      _model.emailAddressTextController.text,
      _model.passwordTextController.text,
    );
    if (user == null) {
      return;
    }

    logFirebaseEvent('Button_navigate_to');
    context.pushNamed('Landing');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
        leading: FlutterFlowIconButton(
          borderColor: Colors.transparent,
          borderRadius: 30,
          borderWidth: 1,
          buttonSize: 60,
          icon: Icon(Icons.arrow_back_rounded, color: Colors.white, size: 30),
          onPressed: () async {
            logFirebaseEvent('AUTH_PAGE_arrow_back_rounded_ICN_ON_TAP');
            logFirebaseEvent('IconButton_navigate_to');
            context.pushNamed('Landing');
          },
        ),
        title: Text(
          'Authentication',
          style: FlutterFlowTheme.of(context).headlineMedium.override(
            fontFamily: 'Outfit',
            color: Colors.white,
            fontSize: 22,
          ),
        ),
        actions: [],
        centerTitle: false,
        elevation: 0,
      ),
      body: Container(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height * 1,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A1A), Color(0xFF2D1810), Color(0xFF000000)],
            stops: [0, 0.5, 1],
            begin: AlignmentDirectional(0, -1),
            end: AlignmentDirectional(0, 1),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Align(
                alignment: AlignmentDirectional(0, 0),
                child: Container(
                  width: double.infinity,
                  height: double.infinity,
                  constraints: BoxConstraints(maxWidth: 670),
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: Image.asset(
                        'assets/images/Untitled_design_(7).png',
                      ).image,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0, 70, 0, 0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                              0,
                              0,
                              0,
                              50,
                            ),
                            child: Container(
                              width: double.infinity,
                              height: double.infinity,
                              constraints: BoxConstraints(maxWidth: 770),
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    blurRadius: 4,
                                    color: Color(0x33000000),
                                    offset: Offset(0, 2),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(12),
                                shape: BoxShape.rectangle,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: SafeArea(
                                      child: Container(
                                        width: double.infinity,
                                        height: double.infinity,
                                        constraints: BoxConstraints(
                                          maxWidth: 570,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xE6000000),
                                          boxShadow: [
                                            BoxShadow(
                                              blurRadius: 3,
                                              color: Color(0x33000000),
                                              offset: Offset(0, 1),
                                            ),
                                          ],
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          shape: BoxShape.rectangle,
                                        ),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      32,
                                                      32,
                                                      32,
                                                      32,
                                                    ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    // Logo
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            0,
                                                            0,
                                                            0,
                                                            24,
                                                          ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              8,
                                                            ),
                                                        child: Image.asset(
                                                          'assets/images/clearlogo.png',
                                                          width: 120,
                                                          height: 120,
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    ),

                                                    // Toggle buttons
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            0,
                                                            0,
                                                            0,
                                                            32,
                                                          ),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          GestureDetector(
                                                            onTap: () {
                                                              if (_model
                                                                  .isSignUp)
                                                                _toggleAuthMode();
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        24,
                                                                    vertical:
                                                                        12,
                                                                  ),
                                                              decoration: BoxDecoration(
                                                                color:
                                                                    !_model
                                                                        .isSignUp
                                                                    ? Color(
                                                                        0xFFDA8320,
                                                                      )
                                                                    : Colors
                                                                          .transparent,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      25,
                                                                    ),
                                                                border: Border.all(
                                                                  color: Color(
                                                                    0xFFDA8320,
                                                                  ),
                                                                  width: 2,
                                                                ),
                                                              ),
                                                              child: Text(
                                                                'Sign In',
                                                                style: GoogleFonts.poppins(
                                                                  fontSize: 16,
                                                                  color:
                                                                      !_model
                                                                          .isSignUp
                                                                      ? Colors
                                                                            .black
                                                                      : Color(
                                                                          0xFFDA8320,
                                                                        ),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(width: 16),
                                                          GestureDetector(
                                                            onTap: () {
                                                              if (!_model
                                                                  .isSignUp)
                                                                _toggleAuthMode();
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  EdgeInsets.symmetric(
                                                                    horizontal:
                                                                        24,
                                                                    vertical:
                                                                        12,
                                                                  ),
                                                              decoration: BoxDecoration(
                                                                color:
                                                                    _model
                                                                        .isSignUp
                                                                    ? Color(
                                                                        0xFFDA8320,
                                                                      )
                                                                    : Colors
                                                                          .transparent,
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      25,
                                                                    ),
                                                                border: Border.all(
                                                                  color: Color(
                                                                    0xFFDA8320,
                                                                  ),
                                                                  width: 2,
                                                                ),
                                                              ),
                                                              child: Text(
                                                                'Sign Up',
                                                                style: GoogleFonts.poppins(
                                                                  fontSize: 16,
                                                                  color:
                                                                      _model
                                                                          .isSignUp
                                                                      ? Colors
                                                                            .black
                                                                      : Color(
                                                                          0xFFDA8320,
                                                                        ),
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),

                                                    // Form
                                                    Form(
                                                      key: _model.formKey,
                                                      autovalidateMode:
                                                          AutovalidateMode
                                                              .disabled,
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: [
                                                          // Email field
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  0,
                                                                  0,
                                                                  0,
                                                                  16,
                                                                ),
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: 60,
                                                              constraints:
                                                                  BoxConstraints(
                                                                    maxWidth:
                                                                        570,
                                                                  ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      0,
                                                                      0,
                                                                      0,
                                                                      16,
                                                                    ),
                                                                child: TextFormField(
                                                                  controller: _model
                                                                      .emailAddressTextController,
                                                                  focusNode: _model
                                                                      .emailAddressFocusNode,
                                                                  autofocus:
                                                                      true,
                                                                  autofillHints: [
                                                                    AutofillHints
                                                                        .email,
                                                                  ],
                                                                  obscureText:
                                                                      false,
                                                                  decoration: InputDecoration(
                                                                    labelText:
                                                                        'Email',
                                                                    labelStyle: GoogleFonts.poppins(
                                                                      fontSize:
                                                                          16,
                                                                      color: Color(
                                                                        0xFF95A1AC,
                                                                      ),
                                                                    ),
                                                                    enabledBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Color(
                                                                          0xFFE0E3E7,
                                                                        ),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    focusedBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Color(
                                                                          0xFFDA8320,
                                                                        ),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    errorBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Colors
                                                                            .red,
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    focusedErrorBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Colors
                                                                            .red,
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    filled:
                                                                        true,
                                                                    fillColor:
                                                                        Color(
                                                                          0xFFF1F4F8,
                                                                        ),
                                                                    contentPadding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                          16,
                                                                          24,
                                                                          0,
                                                                          24,
                                                                        ),
                                                                  ),
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize:
                                                                        16,
                                                                    color: Color(
                                                                      0xFF14181B,
                                                                    ),
                                                                  ),
                                                                  keyboardType:
                                                                      TextInputType
                                                                          .emailAddress,
                                                                  validator: _model
                                                                      .emailAddressTextControllerValidator
                                                                      .asValidator(
                                                                        context,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),

                                                          // Password field
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  0,
                                                                  0,
                                                                  0,
                                                                  16,
                                                                ),
                                                            child: Container(
                                                              width: double
                                                                  .infinity,
                                                              height: 60,
                                                              constraints:
                                                                  BoxConstraints(
                                                                    maxWidth:
                                                                        570,
                                                                  ),
                                                              child: Padding(
                                                                padding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      0,
                                                                      0,
                                                                      0,
                                                                      16,
                                                                    ),
                                                                child: TextFormField(
                                                                  controller: _model
                                                                      .passwordTextController,
                                                                  focusNode: _model
                                                                      .passwordFocusNode,
                                                                  autofocus:
                                                                      false,
                                                                  autofillHints: [
                                                                    AutofillHints
                                                                        .password,
                                                                  ],
                                                                  obscureText:
                                                                      !_model
                                                                          .passwordVisibility,
                                                                  decoration: InputDecoration(
                                                                    labelText:
                                                                        'Password',
                                                                    labelStyle: GoogleFonts.poppins(
                                                                      fontSize:
                                                                          16,
                                                                      color: Color(
                                                                        0xFF95A1AC,
                                                                      ),
                                                                    ),
                                                                    enabledBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Color(
                                                                          0xFFE0E3E7,
                                                                        ),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    focusedBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Color(
                                                                          0xFFDA8320,
                                                                        ),
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    errorBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Colors
                                                                            .red,
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    focusedErrorBorder: OutlineInputBorder(
                                                                      borderSide: BorderSide(
                                                                        color: Colors
                                                                            .red,
                                                                        width:
                                                                            2,
                                                                      ),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            8,
                                                                          ),
                                                                    ),
                                                                    filled:
                                                                        true,
                                                                    fillColor:
                                                                        Color(
                                                                          0xFFF1F4F8,
                                                                        ),
                                                                    contentPadding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                          16,
                                                                          24,
                                                                          24,
                                                                          24,
                                                                        ),
                                                                    suffixIcon: InkWell(
                                                                      onTap: () => safeSetState(
                                                                        () => _model.passwordVisibility =
                                                                            !_model.passwordVisibility,
                                                                      ),
                                                                      focusNode: FocusNode(
                                                                        skipTraversal:
                                                                            true,
                                                                      ),
                                                                      child: Icon(
                                                                        _model.passwordVisibility
                                                                            ? Icons.visibility_outlined
                                                                            : Icons.visibility_off_outlined,
                                                                        color: Color(
                                                                          0xFF95A1AC,
                                                                        ),
                                                                        size:
                                                                            24,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  style: GoogleFonts.poppins(
                                                                    fontSize:
                                                                        16,
                                                                    color: Color(
                                                                      0xFF14181B,
                                                                    ),
                                                                  ),
                                                                  validator: _model
                                                                      .passwordTextControllerValidator
                                                                      .asValidator(
                                                                        context,
                                                                      ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),

                                                          // Confirm Password field (only for sign up)
                                                          if (_model.isSignUp)
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional.fromSTEB(
                                                                    0,
                                                                    0,
                                                                    0,
                                                                    16,
                                                                  ),
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 60,
                                                                constraints:
                                                                    BoxConstraints(
                                                                      maxWidth:
                                                                          570,
                                                                    ),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsetsDirectional.fromSTEB(
                                                                        0,
                                                                        0,
                                                                        0,
                                                                        16,
                                                                      ),
                                                                  child: TextFormField(
                                                                    controller:
                                                                        _model
                                                                            .passwordConfirmTextController,
                                                                    focusNode:
                                                                        _model
                                                                            .passwordConfirmFocusNode,
                                                                    autofocus:
                                                                        false,
                                                                    autofillHints: [
                                                                      AutofillHints
                                                                          .password,
                                                                    ],
                                                                    obscureText:
                                                                        !_model
                                                                            .passwordConfirmVisibility,
                                                                    decoration: InputDecoration(
                                                                      labelText:
                                                                          'Confirm Password',
                                                                      labelStyle: GoogleFonts.poppins(
                                                                        fontSize:
                                                                            16,
                                                                        color: Color(
                                                                          0xFF95A1AC,
                                                                        ),
                                                                      ),
                                                                      enabledBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(
                                                                          color: Color(
                                                                            0xFFE0E3E7,
                                                                          ),
                                                                          width:
                                                                              2,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              8,
                                                                            ),
                                                                      ),
                                                                      focusedBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(
                                                                          color: Color(
                                                                            0xFFDA8320,
                                                                          ),
                                                                          width:
                                                                              2,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              8,
                                                                            ),
                                                                      ),
                                                                      errorBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(
                                                                          color:
                                                                              Colors.red,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              8,
                                                                            ),
                                                                      ),
                                                                      focusedErrorBorder: OutlineInputBorder(
                                                                        borderSide: BorderSide(
                                                                          color:
                                                                              Colors.red,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                        borderRadius:
                                                                            BorderRadius.circular(
                                                                              8,
                                                                            ),
                                                                      ),
                                                                      filled:
                                                                          true,
                                                                      fillColor:
                                                                          Color(
                                                                            0xFFF1F4F8,
                                                                          ),
                                                                      contentPadding:
                                                                          EdgeInsetsDirectional.fromSTEB(
                                                                            16,
                                                                            24,
                                                                            24,
                                                                            24,
                                                                          ),
                                                                      suffixIcon: InkWell(
                                                                        onTap: () => safeSetState(
                                                                          () => _model.passwordConfirmVisibility =
                                                                              !_model.passwordConfirmVisibility,
                                                                        ),
                                                                        focusNode: FocusNode(
                                                                          skipTraversal:
                                                                              true,
                                                                        ),
                                                                        child: Icon(
                                                                          _model.passwordConfirmVisibility
                                                                              ? Icons.visibility_outlined
                                                                              : Icons.visibility_off_outlined,
                                                                          color: Color(
                                                                            0xFF95A1AC,
                                                                          ),
                                                                          size:
                                                                              24,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    style: GoogleFonts.poppins(
                                                                      fontSize:
                                                                          16,
                                                                      color: Color(
                                                                        0xFF14181B,
                                                                      ),
                                                                    ),
                                                                    validator: _model
                                                                        .passwordConfirmTextControllerValidator
                                                                        .asValidator(
                                                                          context,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),

                                                          // Submit button
                                                          Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  0,
                                                                  0,
                                                                  0,
                                                                  16,
                                                                ),
                                                            child: FFButtonWidget(
                                                              onPressed: () async {
                                                                if (_model
                                                                    .isSignUp) {
                                                                  await _handleSignUp();
                                                                } else {
                                                                  await _handleSignIn();
                                                                }
                                                              },
                                                              text:
                                                                  _model
                                                                      .isSignUp
                                                                  ? 'Create Account'
                                                                  : 'Sign In',
                                                              options: FFButtonOptions(
                                                                width: double
                                                                    .infinity,
                                                                height: 44,
                                                                padding:
                                                                    EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          0,
                                                                    ),
                                                                iconPadding:
                                                                    EdgeInsetsDirectional.fromSTEB(
                                                                      0,
                                                                      0,
                                                                      0,
                                                                      0,
                                                                    ),
                                                                color: Color(
                                                                  0xFFDA8320,
                                                                ),
                                                                textStyle: GoogleFonts.poppins(
                                                                  color: Colors
                                                                      .white,
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                                borderSide:
                                                                    BorderSide(
                                                                      color: Color(
                                                                        0xFFDA8320,
                                                                      ),
                                                                      width: 2,
                                                                    ),
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      8,
                                                                    ),
                                                                hoverColor:
                                                                    Color(
                                                                      0xFFB8860B,
                                                                    ),
                                                                hoverTextColor:
                                                                    Colors
                                                                        .white,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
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
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
