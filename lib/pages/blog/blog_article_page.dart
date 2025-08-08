import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/blog_article.dart';
import '../whiskaner_academy/whiskaner_academy_page.dart';
import '../../components/academy_app_bar_button_compact.dart';

class BlogArticlePage extends StatefulWidget {
  final BlogArticle article;

  const BlogArticlePage({
    Key? key,
    required this.article,
  }) : super(key: key);

  @override
  _BlogArticlePageState createState() => _BlogArticlePageState();
}

class _BlogArticlePageState extends State<BlogArticlePage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    logFirebaseEvent('screen_view', parameters: {'screen_name': 'BlogArticle'});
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
            context.pushReplacementNamed('Landing');
          },
        ),
        title: Text(
          'Article',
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
            image: Image.asset(
              'assets/images/Untitled_design_(7).png',
            ).image,
            opacity: 0.8,
          ),
          color: Colors.black,
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(24.0, 24.0, 24.0, 24.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Article header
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
                        EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category
                        Container(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              8.0, 4.0, 8.0, 4.0),
                          decoration: BoxDecoration(
                            color: Color(0x33FFD700),
                            borderRadius: BorderRadius.circular(4.0),
                          ),
                          child: Text(
                            widget.article.category,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Poppins',
                                  color: Color(0xFFFFD700),
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        SizedBox(height: 16.0),

                        // Title
                        Text(
                          widget.article.title,
                          style: FlutterFlowTheme.of(context)
                              .headlineMedium
                              .override(
                                fontFamily: 'Product Sans',
                                color: Color(0xFFF5F7FA),
                                fontSize: 28.0,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        SizedBox(height: 16.0),

                        // Author and date
                        Row(
                          children: [
                            Icon(
                              Icons.person,
                              color: Color(0xFFF5F7FA),
                              size: 16.0,
                            ),
                            SizedBox(width: 4.0),
                            Text(
                              widget.article.author,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 14.0,
                                  ),
                            ),
                            SizedBox(width: 16.0),
                            Icon(
                              Icons.calendar_today,
                              color: Color(0xFFF5F7FA),
                              size: 16.0,
                            ),
                            SizedBox(width: 4.0),
                            Text(
                              widget.article.date,
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Poppins',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 14.0,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 24.0),

                // Featured image
                ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: Image.asset(
                    widget.article.imageUrl,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: double.infinity,
                        height: 200,
                        color: Colors.grey[800],
                        child: Center(
                          child: Icon(
                            Icons.image_not_supported,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24.0),

                // Article content
                Container(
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
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                    child: Text(
                      widget.article.content,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Poppins',
                            color: Color(0xFFF5F7FA),
                            fontSize: 16.0,
                          ),
                    ),
                  ),
                ),

                SizedBox(height: 24.0),

                // Tags
                Container(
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
                    padding:
                        EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tags',
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    fontFamily: 'Product Sans',
                                    color: Color(0xFFF5F7FA),
                                    fontSize: 18.0,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        SizedBox(height: 12.0),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 8.0,
                          children: widget.article.tags.map((tag) {
                            return Container(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 6.0, 12.0, 6.0),
                              decoration: BoxDecoration(
                                color: Color(0x33FFD700),
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                              child: Text(
                                tag,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: 'Poppins',
                                      color: Color(0xFFFFD700),
                                      fontSize: 12.0,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 80.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
