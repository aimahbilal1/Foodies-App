import 'package:flutter/material.dart';
import 'package:foodies_app/core/app_colors.dart';
import 'package:foodies_app/core/size_config.dart';
import 'package:foodies_app/widgets/cta_button.dart';
import 'package:foodies_app/widgets/dots_indicator.dart';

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

        Padding(
          padding: EdgeInsets.all(w(16)),
          child: Text(
            "Hot food delivered quickly to your doorstep.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: w(14)),
          ),
        ),

        DotsIndicator(total: 3, current: page),

        const Spacer(),

        Padding(
          padding: EdgeInsets.all(w(20)),
          child: CTAButton(text: "Next", onTap: onNext),
        )
      ],
    );
  }
}
