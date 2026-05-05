import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:async';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(const FoodiesApp());
}

// ─── COLORS ─────────────────────────────────────

class AppColors {
  static const primary = Color(0xFFFF6B35);
  static const secondary = Color(0xFFE63946);
  static const tertiary = Color(0xFFFFF3E0);
  static const darkGray = Color(0xFF2D3748);
  static const white = Colors.white;
}

// ─── RESPONSIVE HELPER ──────────────────────────

class SizeConfig {
  static late double width;
  static late double height;

  void init(BuildContext context) {
    final mq = MediaQuery.of(context);
    width = mq.size.width;
    height = mq.size.height;
  }
}

double w(double input) => (input / 375) * SizeConfig.width;
double h(double input) => (input / 812) * SizeConfig.height;

// ─── APP ROOT ───────────────────────────────────

class FoodiesApp extends StatelessWidget {
  const FoodiesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Foodies',
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.tertiary,
      ),
      home: const ResponsiveWrapper(child: SplashScreen()),
    );
  }
}
class ResponsiveWrapper extends StatelessWidget {
  final Widget child;
  const ResponsiveWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // If screen is wide (web)
        if (constraints.maxWidth > 600) {
          return Center(
            child: Container(
              width: 420, // mobile-like width
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              child: child,
            ),
          );
        }

        return child; // normal mobile
      },
    );
  }
}


// ─── SPLASH SCREEN ──────────────────────────────

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(milliseconds: 4500), () {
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
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/splash_pizza.png',
                fit: BoxFit.cover,
              ),
            ),

            // Gradient
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.center,
                    colors: [
                      Colors.deepOrange.withOpacity(0.9),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Content
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.all(w(20)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const _Dots(total: 3, current: 0),
                    SizedBox(height: h(12)),
                    Text(
                      'Cravings delivered in a click.',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: w(14),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

// ─── ONBOARDING FLOW ────────────────────────────

class OnboardingFlow extends StatefulWidget {
  const OnboardingFlow({super.key});

  @override
  State<OnboardingFlow> createState() => _OnboardingFlowState();
}

class _OnboardingFlowState extends State<OnboardingFlow> {
  final PageController _controller = PageController();
  int page = 0;

  void next() {
    if (page < 2) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void skip() {
    _controller.jumpToPage(2);
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: SafeArea(
        child: PageView(
          controller: _controller,
          onPageChanged: (i) => setState(() => page = i),
          children: [
            Page1(onNext: next, onSkip: skip, page: page),
            Page2(onNext: next, onSkip: skip, page: page),
            Page3(onNext: next, onSkip: skip, page: page),
          ],
        ),
      ),
    );
  }
}

// ─── DOTS ───────────────────────────────────────

class _Dots extends StatelessWidget {
  final int total, current;
  const _Dots({required this.total, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: w(3)),
          width: i == current ? w(20) : w(8),
          height: h(8),
          decoration: BoxDecoration(
            color: i == current
                ? AppColors.primary
                : AppColors.primary.withOpacity(0.3),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}

// ─── BUTTON ─────────────────────────────────────

class _CTAButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const _CTAButton({required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: h(55),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(w(30)),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: w(16),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

// ─── PAGE 1 ─────────────────────────────────────

class Page1 extends StatelessWidget {
  final VoidCallback onNext, onSkip;
  final int page;

  const Page1(
      {super.key, required this.onNext, required this.onSkip, required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: EdgeInsets.all(w(16)),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(w(20)),
              child: Image.asset(
                'assets/images/welcome_dishes.png',
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
        ),

        Expanded(
          flex: 4,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: w(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: onSkip,
                    child: const Text("SKIP"),
                  ),
                ),

                SizedBox(height: h(10)),

                Text(
                  "Welcome to Foodies",
                  style: TextStyle(
                    fontSize: w(20),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: h(10)),

                const Text("Embark on a culinary journey. Discover the finest local restaurants and enjoy lightning-fast delivery straight to your doorstep."),

                const Spacer(),

                _Dots(total: 3, current: page),
                SizedBox(height: h(20)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─── PAGE 2 ─────────────────────────────────────

class Page2 extends StatelessWidget {
  final VoidCallback onNext, onSkip;
  final int page;

  const Page2(
      {super.key, required this.onNext, required this.onSkip, required this.page});

  @override
  Widget build(BuildContext context) {
    double size = SizeConfig.width * 0.6;

    return Column(
      children: [
        SizedBox(height: h(20)),

        Text(
          "Foodies",
          style: TextStyle(
              fontSize: w(24),
              color: AppColors.primary,
              fontWeight: FontWeight.bold),
        ),

        SizedBox(height: h(20)),

        Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: ClipOval(
            child: Image.asset(
              'assets/images/delivery_rider.png',
              fit: BoxFit.cover,
            ),
          ),
        ),

        SizedBox(height: h(20)),

        Text(
          "Fast & Reliable Delivery",
          style: TextStyle(fontSize: w(18), fontWeight: FontWeight.bold),
        ),

        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            "Hot food delivered quickly to your doorstep.",
            textAlign: TextAlign.center,
          ),
        ),

        _Dots(total: 3, current: page),

        const Spacer(),

        Padding(
          padding: EdgeInsets.all(w(20)),
          child: _CTAButton(text: "Next", onTap: onNext),
        )
      ],
    );
  }
}

// ─── PAGE 3 ─────────────────────────────────────

class Page3 extends StatelessWidget {
  final VoidCallback onNext, onSkip;
  final int page;

  const Page3(
      {super.key, required this.onNext, required this.onSkip, required this.page});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: h(20)),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w(20)),
              child: const Text("Foodies"),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w(20)),
              child: GestureDetector(
                onTap: onSkip,
                child: const Text("SKIP"),
              ),
            ),
          ],
        ),

        SizedBox(height: h(20)),

        Padding(
          padding: EdgeInsets.all(w(20)),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(w(20)),
            child: Image.asset(
              'assets/images/browse_phone.png',
              fit: BoxFit.cover,
              height: SizeConfig.height * 0.3,
              width: double.infinity,
            ),
          ),
        ),

        Text(
          "Browse & Order",
          style: TextStyle(fontSize: w(18), fontWeight: FontWeight.bold),
        ),

        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            "Explore thousands of curated menus from top-rated local kitchens with lightning-fast checkout.",
            textAlign: TextAlign.center,
          ),
        ),

        _Dots(total: 3, current: page),

        const Spacer(),

        Padding(
          padding: EdgeInsets.all(w(20)),
          child: _CTAButton(text: "Get Started", onTap: () {}),
        )
      ],
    );
  }
}