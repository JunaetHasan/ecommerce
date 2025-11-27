import 'package:ecommerce_app_yt/on_boarding_controlle/on_boarding_controller.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingDotNavigator extends StatelessWidget {
  OnBoardingDotNavigator({super.key});

  final OnBoardingController controller = OnBoardingController.instance;
  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 150,
      left: 150,

      child: SmoothPageIndicator(
        controller: controller.pageController,
        onDotClicked: controller.dotNavigationClick,
        count: 3,
        effect: const ExpandingDotsEffect(
          spacing: 10,
          dotHeight: 6,
          dotColor: Colors.black,
          dotWidth: 20,
        ),
      ),
    );
  }
}