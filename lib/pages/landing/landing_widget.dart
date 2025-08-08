import '/flutter_flow/flutter_flow_util.dart';
import '/pages/photo_scan/photo_scan_widget.dart';
import '/pages/whibot/whibot_widget.dart';
import '/pages/write_name/write_name_widget.dart';
import '/components/academy_app_bar_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'landing_model.dart';
export 'landing_model.dart';

class LandingWidget extends StatefulWidget {
  const LandingWidget({super.key});

  static String routeName = 'Landing';
  static String routePath = '/landing';

  @override
  State<LandingWidget> createState() => _LandingWidgetState();
}

class _LandingWidgetState extends State<LandingWidget>
    with TickerProviderStateMixin {
  late LandingModel _model;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LandingModel());

    // Initialize animations
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: Duration(milliseconds: 1200),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));

    // Start animations
    _fadeController.forward();
    _slideController.forward();

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'Landing'});
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.black,
        body: SingleChildScrollView(
          child: Column(
            children: [
              // Hero Section
              _buildHeroSection(),

              // Why Choose Whiskaner Section
              _buildWhyChooseSection(),

              // Statistics Section
              _buildStatisticsSection(),

              // Features Section
              _buildFeaturesSection(),

              // How It Works Section
              _buildHowItWorksSection(),

              // Pairing Guide Section
              _buildPairingGuideSection(),

              // CTA Section
              _buildCTASection(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Color(0xFF1A1A1A), Colors.black],
        ),
      ),
      child: Stack(
        children: [
          // Background pattern
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage('assets/images/Untitled_design_(7).png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // Academy Button - Positioned in top right corner
          Positioned(
            top: 40.0,
            right: 24.0,
            child: AcademyAppBarButton(),
          ),

          // Content
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _fadeAnimation,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Column(
                      children: [
                        // Logo
                        Image.asset(
                          'assets/images/clearlogo.png',
                          width: 160,
                          height: 160,
                        ),

                        SizedBox(height: 32),

                        // Main Title
                        ShaderMask(
                          shaderCallback: (bounds) => LinearGradient(
                            colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
                          ).createShader(bounds),
                          child: Text(
                            'Uncork the Legacy',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1.2,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),

                        SizedBox(height: 16),

                        // Subtitle
                        RichText(
                          textAlign: TextAlign.center,
                          text: TextSpan(
                            style: GoogleFonts.poppins(
                              fontSize: 18,
                              color: Colors.white.withOpacity(0.9),
                              height: 1.5,
                            ),
                            children: [
                              TextSpan(
                                text:
                                    'Discover the soul of every bottle with Whiskaner ',
                              ),
                              TextSpan(
                                text: 'faster',
                                style: TextStyle(
                                  color: Color(0xFFEDEE16),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 12),

                        // Description
                        Text(
                          '...where history, flavor, and community converge in your whiskey journey.',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.7),
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 40),

                        // CTA Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildPrimaryButton('Start Free', () {
                              // Navigate to PhotoScan
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PhotoScanWidget(),
                                ),
                              );
                            }),
                            SizedBox(width: 16),
                            _buildSecondaryButton('Explore APPS', () {
                              // Navigate to Whibot
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WhibotWidget(),
                                ),
                              );
                            }),
                          ],
                        ),

                        SizedBox(height: 32),

                        // Trust Badges
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildTrustBadge('🔒', 'No Credit Card\nRequired'),
                            _buildTrustBadge('⚡', 'Instant\nSetup'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWhyChooseSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.black, Color(0xFF0A0A0A)],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Why Choose Whiskaner?',
            style: GoogleFonts.playfairDisplay(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 16),

          Text(
            'Embark on a journey of discovery, flavor, and fellowship—where every label scan unlocks a story, every sip reveals hidden tasting notes, and every shared recommendation brings you closer to kindred spirits',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 48),

          // Feature Cards
          Column(
            children: [
              _buildFeatureCard(
                  '✨',
                  'Scan & Identify',
                  [
                    'Instant recognition of any whisky bottle with a quick scan of the label in 3 modes (photo-upload-write).',
                    'Save each scan directly to your personal tasting archive',
                    'Share discoveries with friends or keep them private for later exploration',
                    'Automatic retrieval of distillery history and tasting specifications. Pairings for unique experiences.',
                  ],
                  Color(0xFFDA8320).withOpacity(0.1)),
              SizedBox(height: 24),
              _buildFeatureCard(
                  '📚',
                  'Explore Stories',
                  [
                    'Dive into detailed tasting notes and the origins of rare distilleries',
                    'Uncover historical anecdotes and limited-edition releases from around the globe',
                    'Read user-submitted reviews and honest experiences from fellow enthusiasts',
                    'Bookmark favorite tales and build a custom "must-try" list for future tastings',
                  ],
                  Color(0xFFEDEE16).withOpacity(0.1)),
              SizedBox(height: 24),
              _buildFeatureCard(
                  '🤝',
                  'Join the Journey',
                  [
                    'Connect with fellow explorers to exchange live tasting notes and recommendations',
                    'Follow curated "whiskey trails" that unlock exclusive events and tastings',
                    'Track your personal whiskey map as you collect rare bottles and earn badges',
                    'Level up your status by contributing reviews, photos, and community ratings',
                  ],
                  Color(0xFF8B4513).withOpacity(0.1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatisticsSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A0A0A), Color(0xFF1A1A1A)],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Whiskey by the Numbers',
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStatCard(
                '💰',
                '\$84.06B',
                'Global whiskey\nmarket value in 2024',
              ),
              _buildStatCard(
                '📅',
                '1494',
                'Year of the earliest\nrecorded production\nin Scotland',
              ),
              _buildStatCard(
                '📈',
                '3,384',
                'World\'s largest\nScotch whisky\ncollection',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF1A1A1A), Colors.black]),
      ),
      child: Column(
        children: [
          Text(
            'Features Tailored for Whiskey Enthusiasts',
            style: GoogleFonts.playfairDisplay(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text(
            'Start your adventure in this world of passion and flavor',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Industry First',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 48),
          Column(
            children: [
              _buildAppCard(
                Icons.camera_alt,
                'Label Recognition',
                'Free',
                [
                  'Point, scan, and unlock a world of whiskey knowledge in seconds.',
                  'Our AI-powered technology instantly identifies any label, revealing age, origin, rarity, and value.',
                  'Never wonder about a bottle again – whether you\'re shopping, dining, or exploring a friend\'s collection.',
                ],
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PhotoScanWidget()),
                ),
              ),
              SizedBox(height: 24),
              _buildAppCard(
                Icons.storage,
                'Dynamic Database',
                'Free',
                [
                  'Access the world\'s most comprehensive whiskey knowledge base, featuring over 10,000 bottles.',
                  'Our database, filter by flavor profile, price range, distillery history. Adding value to collectors who want to find their perfect match.',
                  'High-value professional data.',
                ],
                () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => WhibotWidget()),
                ),
              ),
              SizedBox(height: 24),
              _buildAppCard(
                Icons.history,
                'Historical Insights',
                'Free',
                [
                  'Every bottle tells a story – from centuries-old distillery secrets to modern crafting innovations.',
                  'Discover the fascinating people, places and traditions that make each whisky\'s world.',
                  'Centuries of tradition and passion to discover.',
                ],
                () => context.pushNamed('Blog'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildHowItWorksSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.black, Color(0xFF0A0A0A)]),
      ),
      child: Column(
        children: [
          Text(
            'Get Started in Minutes',
            style: GoogleFonts.playfairDisplay(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text(
            'No complex setup. No learning curve. Just results',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 48),
          Column(
            children: [
              _buildStepCard(
                1,
                'Label Recognition',
                'Point, scan, and unlock a world of whiskey knowledge in seconds.',
                Icons.camera_alt,
              ),
              SizedBox(height: 32),
              _buildStepCard(
                2,
                'Dynamic Database',
                'Access the world\'s most comprehensive whiskey knowledge base.',
                Icons.storage,
              ),
              SizedBox(height: 32),
              _buildStepCard(
                3,
                'Get Results',
                'Whisky Name, Global Rating, Class, Country, Type, and much more.',
                Icons.check_circle,
              ),
            ],
          ),
          SizedBox(height: 48),
          Container(
            padding: EdgeInsets.all(32),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFDA8320).withOpacity(0.2),
                  Color(0xFFEDEE16).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Color(0xFFDA8320).withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                Text(
                  'Ready to Scan with Whiskaner?',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8),
                Text(
                  'Join thousands of successful whisky lovers today',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.8),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 4),
                Text(
                  'No Credit Card Required',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Color(0xFFEDEE16),
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                _buildPrimaryButton('Start Now - It\'s Free', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WriteNameWidget()),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPairingGuideSection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0A0A0A), Color(0xFF1A1A1A)],
        ),
      ),
      child: Column(
        children: [
          Text(
            'Pairing Guide',
            style: GoogleFonts.playfairDisplay(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 16),
          Text(
            'Find the perfect companion for each whiskey style',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 48),
          Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _buildPairingCard(
                        'Bourbon',
                        [
                          'Dark chocolate',
                          'Pecan nuts',
                          'BBQ ribs',
                          'Apple pie',
                        ],
                        Color(0xFFB8860B)),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildPairingCard(
                        'Scotch',
                        [
                          'Smoked salmon',
                          'Dark chocolate',
                          'Aged cheese',
                          'Shortbread',
                        ],
                        Color(0xFFCD853F)),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildPairingCard(
                        'Irish',
                        [
                          'Oysters',
                          'Soda bread',
                          'Lamb stew',
                          'Irish coffee',
                        ],
                        Color(0xFF228B22)),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _buildPairingCard(
                        'Japanese',
                        [
                          'Sushi',
                          'Wagyu beef',
                          'Miso soup',
                          'Green tea',
                        ],
                        Color(0xFFDC143C)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCTASection() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF1A1A1A), Colors.black]),
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Coming Soon',
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'More Powerful Tools in Development',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          Text(
            'Our team is crafting new tools to help you acquire and retain more clients',
            style: GoogleFonts.poppins(
              fontSize: 16,
              color: Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 40),
          Text(
            '© 2025 Whiskaner. All rights reserved.',
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Helper Widgets
  Widget _buildPrimaryButton(String text, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Color(0xFFDA8320).withOpacity(0.3),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
        ),
        child: Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildSecondaryButton(String text, VoidCallback onPressed) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Color(0xFFDA8320), width: 2),
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Color(0xFFDA8320),
        ),
      ),
    );
  }

  Widget _buildTrustBadge(String icon, String text) {
    return Column(
      children: [
        Text(icon, style: TextStyle(fontSize: 24)),
        SizedBox(height: 8),
        Text(
          text,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: Colors.white.withOpacity(0.7),
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildFeatureCard(
    String icon,
    String title,
    List<String> features,
    Color backgroundColor,
  ) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFDA8320).withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
                  ),
                  shape: BoxShape.circle,
                ),
                child: Text(icon, style: TextStyle(fontSize: 24)),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          ...features
              .map(
                (feature) => Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 6, right: 12),
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Color(0xFFEDEE16),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          feature,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }

  Widget _buildStatCard(String icon, String number, String description) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color(0xFF2A2A2A),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Color(0xFFDA8320).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          children: [
            Text(icon, style: TextStyle(fontSize: 32)),
            SizedBox(height: 12),
            Text(
              number,
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFFEDEE16),
              ),
            ),
            SizedBox(height: 8),
            Text(
              description,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: Colors.white.withOpacity(0.8),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppCard(
    IconData icon,
    String title,
    String status,
    List<String> features,
    VoidCallback onTap,
  ) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFDA8320).withOpacity(0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: Colors.black, size: 24),
              ),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF4CAF50),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  status,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 12),
          ...features
              .map(
                (feature) => Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 6, right: 12),
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Color(0xFFEDEE16),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Expanded(
                        child: Text(
                          feature,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            color: Colors.white.withOpacity(0.9),
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFDA8320),
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Try Now',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepCard(
    int step,
    String title,
    String description,
    IconData icon,
  ) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(0xFFDA8320).withOpacity(0.2), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFDA8320), Color(0xFFEDEE16)],
              ),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                step.toString(),
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.8),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          Icon(icon, color: Color(0xFFDA8320), size: 32),
        ],
      ),
    );
  }

  Widget _buildPairingCard(
    String title,
    List<String> pairings,
    Color accentColor,
  ) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF1A1A1A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withOpacity(0.3), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: accentColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              title,
              style: GoogleFonts.playfairDisplay(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 16),
          ...pairings
              .map(
                (pairing) => Padding(
                  padding: EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 4,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          pairing,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            color: Colors.white.withOpacity(0.9),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
