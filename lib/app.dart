import 'package:flutter/material.dart';
import 'package:foodies_app/core/app_colors.dart';
import 'package:foodies_app/views/splash/splash_screen.dart';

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
        if (constraints.maxWidth > 600) {
          final mq = MediaQuery.of(context);
          return Center(
            child: MediaQuery(
              data: mq.copyWith(size: Size(420, mq.size.height)),
              child: Container(
                width: 420,
                decoration: const BoxDecoration(
                  color: Colors.white,
                ),
                child: child,
              ),
            ),
          );
        }

        return child;
      },
    );
  }
}
