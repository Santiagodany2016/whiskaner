import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'whisky_details_page_model.dart';
export 'whisky_details_page_model.dart';

class WhiskyDetailsPageWidget extends StatefulWidget {
  const WhiskyDetailsPageWidget({
    super.key,
    required this.whiskyName,
    required this.globalRating,
    required this.whiskyClass,
    required this.country,
    required this.officialLink,
    required this.distilleryFounded,
    required this.type,
    required this.abv,
    required this.productionYear,
    required this.distillationMethod,
    required this.barrelType,
    required this.agingTime,
    required this.tastingNotes,
    required this.flavorProfile,
    required this.finish,
    required this.nose,
    required this.palate,
    required this.aiReview,
    required this.availability,
    required this.recommendedPairing,
    required this.interestingFacts,
    required this.history,
    this.distillery,
    this.region,
    this.price,
  });

  final String? whiskyName;
  final String? globalRating;
  final String? whiskyClass;
  final String? country;
  final String? officialLink;
  final String? distilleryFounded;
  final String? type;
  final String? abv;
  final String? productionYear;
  final String? distillationMethod;
  final String? barrelType;
  final String? agingTime;
  final String? tastingNotes;
  final String? flavorProfile;
  final String? finish;
  final String? nose;
  final String? palate;
  final String? aiReview;
  final String? availability;
  final String? recommendedPairing;
  final String? interestingFacts;
  final String? history;
  final String? distillery;
  final String? region;
  final String? price;

  static String routeName = 'WhiskyDetailsPage';
  static String routePath = '/whiskyDetailsPage';

  @override
  State<WhiskyDetailsPageWidget> createState() =>
      _WhiskyDetailsPageWidgetState();
}

class _WhiskyDetailsPageWidgetState extends State<WhiskyDetailsPageWidget> {
  late WhiskyDetailsPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => WhiskyDetailsPageModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'WhiskyDetailsPage'});
    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      logFirebaseEvent('WHISKY_DETAILS_WhiskyDetailsPage_ON_INIT');
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  // Helper method to clean non-ASCII characters
  String cleanText(String? text, String defaultValue) {
    if (text == null) return defaultValue;
    return text.replaceAll(RegExp(r'[^\x00-\x7F]+'), '');
  }

  // Helper method to build uniform info boxes
  Widget _buildInfoBox(BuildContext context, String title, String content) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xE3121111),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x40C2801B),
            offset: Offset(0.0, 2.0),
            spreadRadius: 0.0,
          )
        ],
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(20.0, 18.0, 20.0, 18.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Poppins',
                    color: Color(0xFFF5F7FA),
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 6.0),
            Text(
              content,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Poppins',
                    color: Color(0xFFF5F7FA),
                    fontSize: 12.0,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build full width info boxes
  Widget _buildFullWidthInfoBox(
      BuildContext context, String title, String content) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xE3121111),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            blurRadius: 4.0,
            color: Color(0x40C2801B),
            offset: Offset(0.0, 2.0),
            spreadRadius: 0.0,
          )
        ],
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Poppins',
                    color: Color(0xFFF5F7FA),
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 8.0),
            Text(
              content,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Poppins',
                    color: Color(0xFFF5F7FA),
                    fontSize: 12.0,
                    fontStyle: FontStyle.italic,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
            size: 24.0,
          ),
          onPressed: () {
            logFirebaseEvent('BACK_BUTTON_PRESSED');
            context.pushNamed('WriteName');
          },
        ),
        title: Text(
          'Whisky Details',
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
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: Image.asset(
              'assets/images/Untitled_design_(7).png',
            ).image,
            opacity: 0.8,
          ),
          color: Colors.black,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with logo and whisky name
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color(0x80000000),
                    borderRadius: BorderRadius.circular(12.0),
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8.0,
                        color: Color(0x33000000),
                        offset: Offset(0.0, 2.0),
                        spreadRadius: 1.0,
                      )
                    ],
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.asset(
                            'assets/images/clearlogo.png',
                            width: 150.0,
                            height: 60.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SizedBox(height: 20.0),
                        Text(
                          valueOrDefault<String>(
                            widget.whiskyName,
                            'Ardbeg Uigeadail',
                          ),
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'Product Sans',
                                color: Color(0xFFF5F7FA),
                                fontSize: 24.0,
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 20.0),

                // First row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🌐 Global Rating',
                        valueOrDefault<String>(
                          widget.globalRating,
                          '4.7 / 5',
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '✨ Class',
                        valueOrDefault<String>(
                          widget.whiskyClass,
                          'Single Malt',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.0),

                // Second row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🗺️ Country',
                        valueOrDefault<String>(
                          widget.country,
                          'Scotland',
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🔗 Official Link',
                        valueOrDefault<String>(
                          widget.officialLink,
                          'https://www.ardbeg.com',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.0),

                // Third row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '⌛️ Distillery Founded',
                        valueOrDefault<String>(
                          widget.distilleryFounded,
                          '1815',
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🌾 Type',
                        valueOrDefault<String>(
                          widget.type,
                          'Peated Scotch',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.0),

                // Fourth row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🔔 ABV',
                        valueOrDefault<String>(
                          widget.abv,
                          '54.2%',
                        ),
                      ),
                    ),
                    SizedBox(width: 20.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '📅 Production Year',
                        valueOrDefault<String>(
                          cleanText(widget.productionYear, '2022'),
                          '2022',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.0),

                // Fifth row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '⚗️ Distillation Method',
                        valueOrDefault<String>(
                          cleanText(widget.distillationMethod, 'Pot Still'),
                          'Pot Still',
                        ),
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🪚 Barrel Type',
                        valueOrDefault<String>(
                          widget.barrelType,
                          'Ex-Bourbon Cask',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.0),

                // Sixth row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🧊 Aging Time',
                        valueOrDefault<String>(
                          widget.agingTime,
                          '10 Years',
                        ),
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🥃 Tasting Notes',
                        valueOrDefault<String>(
                          cleanText(widget.tastingNotes,
                              'Smoky, peaty, hints of chocolate and spice'),
                          'Smoky, peaty, hints of chocolate and spice',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.0),

                // Seventh row of info boxes
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🍯 Finish',
                        valueOrDefault<String>(
                          widget.finish,
                          'Long, spicy, and dry',
                        ),
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🔮 Nose',
                        valueOrDefault<String>(
                          widget.nose,
                          'Smoke, vanilla, dried fruits',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.0),

                // Eighth row - Distillery and Region
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🏭 Distillery',
                        valueOrDefault<String>(
                          widget.distillery,
                          'Ardbeg',
                        ),
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      child: _buildInfoBox(
                        context,
                        '🗺️ Region',
                        valueOrDefault<String>(
                          widget.region,
                          'Islay',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.0),

                // Ninth row - Palate and Price
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      flex: 2,
                      child: _buildInfoBox(
                        context,
                        '🧭 Palate',
                        valueOrDefault<String>(
                          widget.palate,
                          'Peat smoke, espresso, black pepper',
                        ),
                      ),
                    ),
                    SizedBox(width: 16.0),
                    Expanded(
                      flex: 1,
                      child: _buildInfoBox(
                        context,
                        '💰 Price',
                        valueOrDefault<String>(
                          widget.price,
                          '\$80-120',
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.0),

                _buildFullWidthInfoBox(
                  context,
                  '🍽 Recommended Pairing',
                  valueOrDefault<String>(
                    widget.recommendedPairing,
                    'Dark chocolate or smoked meats',
                  ),
                ),

                SizedBox(height: 16.0),

                // Combine interesting facts and history
                _buildFullWidthInfoBox(
                  context,
                  '📖 Interesting Facts and History',
                  valueOrDefault<String>(
                    _combineTexts([
                      cleanText(widget.interestingFacts, ''),
                      cleanText(widget.history, '')
                    ]),
                    'Often called the "Ultimate Islay Malt". Ardbeg has produced whisky since 1815.',
                  ),
                ),

                // Add extra padding at the bottom to ensure all content is visible
                SizedBox(
                  height: 50.0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper method to combine multiple texts with line breaks
  String _combineTexts(List<String> texts) {
    return texts.where((text) => text.isNotEmpty).join('\n\n');
  }
}
