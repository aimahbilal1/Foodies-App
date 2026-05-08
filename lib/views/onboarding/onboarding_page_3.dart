import 'package:flutter/material.dart';
import 'package:foodies_app/core/size_config.dart';
import 'package:foodies_app/core/app_colors.dart';
import 'package:foodies_app/widgets/cta_button.dart';
import 'package:foodies_app/widgets/dots_indicator.dart';
import 'package:foodies_app/views/auth/sign_up.dart';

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
              child: Text(
          "Foodies",
          style: TextStyle(
              fontSize: w(24),
              color: AppColors.primary,
              fontWeight: FontWeight.bold),
        ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w(20)),
              child: GestureDetector(
                onTap: onSkip,
                child: Text(
                  "SKIP",
                  style: TextStyle(
                    fontSize: w(14),
                    color: AppColors.darkGray,
                    fontWeight: FontWeight.bold,
                  ),
                ),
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

        Padding(
          padding: EdgeInsets.all(w(16)),
          child: Text(
            "Explore thousands of curated menus from top-rated local kitchens with lightning-fast checkout.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: w(14)),
          ),
        ),

        DotsIndicator(total: 3, current: page),

        const Spacer(),

        Padding(
          padding: EdgeInsets.all(w(20)),
          child: CTAButton(
  text: "Get Started",
  onTap: () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const SignupScreen(),
      ),
    );
  },
)
        )
      ],
    );
  }
}
