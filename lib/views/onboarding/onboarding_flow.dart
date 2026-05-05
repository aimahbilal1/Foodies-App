import 'package:flutter/material.dart';
import 'package:foodies_app/core/size_config.dart';
import 'package:foodies_app/views/onboarding/onboarding_page_1.dart';
import 'package:foodies_app/views/onboarding/onboarding_page_2.dart';
import 'package:foodies_app/views/onboarding/onboarding_page_3.dart';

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
