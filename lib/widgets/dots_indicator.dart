import 'package:flutter/material.dart';
import 'package:foodies_app/core/app_colors.dart';
import 'package:foodies_app/core/size_config.dart';

class DotsIndicator extends StatelessWidget {
  final int total, current;
  const DotsIndicator({super.key, required this.total, required this.current});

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
                : AppColors.primary.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}
