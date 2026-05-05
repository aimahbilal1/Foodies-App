import 'package:flutter/material.dart';
import 'package:foodies_app/core/size_config.dart';
import 'package:foodies_app/widgets/dots_indicator.dart';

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

                Text(
                  "Embark on a culinary journey. Discover the finest local restaurants and enjoy lightning-fast delivery straight to your doorstep.",
                  style: TextStyle(fontSize: w(14)),
                ),

                const Spacer(),

                DotsIndicator(total: 3, current: page),
                SizedBox(height: h(20)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
