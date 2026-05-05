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
                      Colors.deepOrange.withValues(alpha: 0.9),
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
                    const DotsIndicator(total: 3, current: 0),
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
