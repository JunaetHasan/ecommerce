import 'package:ecommerce_app_yt/model/home_banner_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    show SmoothPageIndicator, ExpandingDotsEffect;

class BannerDotNavigation extends StatelessWidget {
  const BannerDotNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = HomeBannerController.instance;
    return Obx(
      () => SmoothPageIndicator(
        controller: PageController(
          initialPage: controller.currentIndex.value,
        ),
        count: 6,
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
