import 'dart:async';
import 'package:flutter/material.dart';
import 'package:foodies_app/app.dart';
import 'package:foodies_app/core/size_config.dart';
import 'package:foodies_app/views/onboarding/onboarding_flow.dart';
import 'package:foodies_app/widgets/dots_indicator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _textController;
  late AnimationController _loadingController;

  late Animation<double> fadeAnimation;
  late Animation<double> scaleAnimation;
  late Animation<Offset> slideAnimation;
  late Animation<double> rotationAnimation;
  late Animation<double> textGlowAnimation;
  late Animation<double> loadingAnimation;

  @override
  void initState() {
    super.initState();

    // MAIN ANIMATION
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    // TEXT ANIMATION
    _textController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    // LOADING BAR ANIMATION
    _loadingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4000),
    );

    fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Curves.easeIn,
      ),
    );

    scaleAnimation = Tween<double>(
      begin: 0.7,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Curves.elasticOut,
      ),
    );

    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.4),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Curves.easeOut,
      ),
    );

    rotationAnimation = Tween<double>(
      begin: -0.08,
      end: 0,
    ).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Curves.easeOutBack,
      ),
    );

    textGlowAnimation = Tween<double>(
      begin: 0.5,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _textController,
        curve: Curves.easeInOut,
      ),
    );

    loadingAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(
      CurvedAnimation(
        parent: _loadingController,
        curve: Curves.easeInOut,
      ),
    );

    _mainController.forward();
    _textController.repeat(reverse: true);
    _loadingController.forward();

    // SPLASH DURATION
    Timer(const Duration(milliseconds: 5000), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const ResponsiveWrapper(
            child: OnboardingFlow(),
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _textController.dispose();
    _loadingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFF5A1F), // DEEP ORANGE BACKGROUND
      body: SafeArea(
        child: Stack(
          children: [
            // BACKGROUND CIRCLES
            Positioned(
              top: -80,
              right: -60,
              child: Container(
                width: w(220),
                height: w(220),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.08),
                ),
              ),
            ),

            Positioned(
              bottom: -100,
              left: -80,
              child: Container(
                width: w(260),
                height: w(260),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.05),
                ),
              ),
            ),

            // MAIN CONTENT
            Center(
              child: FadeTransition(
                opacity: fadeAnimation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: AnimatedBuilder(
                    animation: rotationAnimation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: rotationAnimation.value,
                        child: ScaleTransition(
                          scale: scaleAnimation,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // LOGO CONTAINER
                              Container(
                                padding: EdgeInsets.all(w(22)),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white.withOpacity(0.12),
                                  border: Border.all(
                                    color: Colors.white.withOpacity(0.2),
                                    width: 2,
                                  ),
                                ),
                                child: Hero(
                                  tag: "foodies_logo",
                                  child: Image.asset(
                                    'assets/images/splash_pizza.png',
                                    width: w(120),
                                    height: w(120),
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),

                              SizedBox(height: h(28)),

                              // ANIMATED BRAND NAME
                              AnimatedBuilder(
                                animation: textGlowAnimation,
                                builder: (context, child) {
                                  return Text(
                                    "FOODIES",
                                    style: TextStyle(
                                      fontSize: w(30),
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 4,
                                      color: Colors.white,
                                      shadows: [
                                        Shadow(
                                          color: Colors.white.withOpacity(
                                            textGlowAnimation.value,
                                          ),
                                          blurRadius:
                                              20 * textGlowAnimation.value,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),

                              SizedBox(height: h(10)),

                              // TAGLINE ANIMATION
                              FadeTransition(
                                opacity: fadeAnimation,
                                child: Text(
                                  "Delicious food at your doorstep",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: w(14),
                                    fontWeight: FontWeight.w500,
                                    letterSpacing: 1,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            // BOTTOM SECTION
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: w(24),
                  vertical: h(30),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const DotsIndicator(
                      total: 3,
                      current: 0,
                    ),

                    SizedBox(height: h(18)),

                    Text(
                      "Cravings delivered in a click.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.95),
                        fontSize: w(15),
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    SizedBox(height: h(24)),

                    // LOADING BAR
                    AnimatedBuilder(
                      animation: loadingAnimation,
                      builder: (context, child) {
                        return Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                width: double.infinity,
                                height: h(8),
                                color: Colors.white.withOpacity(0.2),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Container(
                                    width: MediaQuery.of(context).size.width *
                                        0.75 *
                                        loadingAnimation.value,
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: h(10)),

                            Text(
                              "Loading delicious experience...",
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: w(12),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}