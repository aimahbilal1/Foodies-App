import 'package:flutter/material.dart';
import 'package:foodies_app/core/app_colors.dart';
import 'package:foodies_app/core/size_config.dart';

class CTAButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;

  const CTAButton({super.key, required this.text, required this.onTap});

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
