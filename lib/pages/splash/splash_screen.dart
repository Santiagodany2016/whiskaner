import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _backgroundController;
  late AnimationController _textController;
  late AnimationController _particlesController;

  late Animation<double> _logoScale;
  late Animation<double> _logoOpacity;
  late Animation<double> _logoRotation;
  late Animation<double> _backgroundOpacity;
  late Animation<double> _textOpacity;
  late Animation<Offset> _textSlide;
  late Animation<double> _particlesAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize animation controllers
    _logoController = AnimationController(
      duration: Duration(milliseconds: 2000),
      vsync: this,
    );

    _backgroundController = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    );

    _textController = AnimationController(
      duration: Duration(milliseconds: 1800),
      vsync: this,
    );

    _particlesController = AnimationController(
      duration: Duration(milliseconds: 3000),
      vsync: this,
    );

    // Logo animations
    _logoScale = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Interval(0.0, 0.6, curve: Curves.elasticOut),
    ));

    _logoOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Interval(0.0, 0.4, curve: Curves.easeIn),
    ));

    _logoRotation = Tween<double>(
      begin: -0.5,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Interval(0.2, 0.8, curve: Curves.easeOutBack),
    ));

    // Background animation
    _backgroundOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _backgroundController,
      curve: Curves.easeIn,
    ));

    // Text animations
    _textOpacity = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Interval(0.3, 0.8, curve: Curves.easeIn),
    ));

    _textSlide = Tween<Offset>(
      begin: Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _textController,
      curve: Interval(0.3, 0.9, curve: Curves.easeOutCubic),
    ));

    // Particles animation
    _particlesAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _particlesController,
      curve: Curves.easeInOut,
    ));

    // Start animations sequence
    _startAnimationSequence();
  }

  void _startAnimationSequence() async {
    // Start background
    _backgroundController.forward();

    // Wait a bit, then start logo
    await Future.delayed(Duration(milliseconds: 300));
    _logoController.forward();

    // Start particles
    await Future.delayed(Duration(milliseconds: 500));
    _particlesController.repeat();

    // Start text
    await Future.delayed(Duration(milliseconds: 800));
    _textController.forward();

    // Navigate to main app after animations
    await Future.delayed(Duration(milliseconds: 3500));
    if (mounted) {
      context.pushReplacementNamed('Landing');
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _backgroundController.dispose();
    _textController.dispose();
    _particlesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedBuilder(
        animation: Listenable.merge([
          _logoController,
          _backgroundController,
          _textController,
          _particlesController,
        ]),
        builder: (context, child) {
          return Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/display view.png'),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: FadeTransition(
                opacity: _textOpacity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.65),
                    // App name with gradient
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [
                          Color(0xFFDA8320),
                          Color(0xFFEDEE16),
                          Color(0xFFDA8320),
                        ],
                      ).createShader(bounds),
                      child: Text(
                        'WHISKANER',
                        style: GoogleFonts.playfairDisplay(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 3,
                        ),
                      ),
                    ),

                    SizedBox(height: 12),

                    // Tagline
                    Text(
                      'Welcome to Whisky World',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        color: Color(0xFFDA8320),
                        fontStyle: FontStyle.italic,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    SizedBox(height: 12),

                    // Subtitle
                    Text(
                      'Discover the soul of every bottle\nwith professional precision',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: Colors.white.withOpacity(0.8),
                        letterSpacing: 0.8,
                        height: 1.4,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildElegantParticle(int index) {
    final random = (index * 0.1) % 1.0;
    final size = 1.5 + (random * 2.5);
    final left = (index * 60.0) % MediaQuery.of(context).size.width;
    final animationOffset = (index * 0.15) % 1.0;

    return Positioned(
      left: left,
      top: 80 + (index * 40.0) % (MediaQuery.of(context).size.height - 160),
      child: AnimatedBuilder(
        animation: _particlesController,
        builder: (context, child) {
          final animValue =
              (_particlesController.value + animationOffset) % 1.0;
          final opacity = (0.1 + (animValue * 0.4)) * _backgroundOpacity.value;

          return Opacity(
            opacity: opacity,
            child: Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Color(0xFFDA8320).withOpacity(0.6),
                    Color(0xFFB8860B).withOpacity(0.3),
                    Colors.transparent,
                  ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: Color(0xFFDA8320).withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
