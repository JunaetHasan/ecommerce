
import 'package:ecommerce_app_yt/on_boarding_controlle/on_boarding_controller.dart';
import 'package:ecommerce_app_yt/path_etc/image_path.dart';
import 'package:ecommerce_app_yt/path_etc/onbroddin_text.dart';

import 'package:ecommerce_app_yt/widgets/on_boarding_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/on_boarding_dot_navigator.dart';
import '../../widgets/on_boarding_next_botton.dart';
import '../../widgets/on_boarding_skip_botton.dart';


class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1> {
  final OnBoardingController controller = Get.put(OnBoardingController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Stack(
          children: [
            PageView(
              controller: controller.pageController,
              onPageChanged: controller.updatePageIndicator,
              children: const [
                OnBoardingPage(
                  image: ImageUrl.screen1,
                  title:OnbroddingText.onboardingTitle1,
                  subTitle: OnbroddingText.onboardingSubtitle1
                ),
                OnBoardingPage(
                  image: ImageUrl.screen2,
                  title: OnbroddingText.onboardingTitle2,
                  subTitle: OnbroddingText.onboardingSubtitle2
                ),
                OnBoardingPage(
                  image:ImageUrl.screen3,
                  title: OnbroddingText.onboardingTitle3,
                  subTitle:OnbroddingText.onboardingSubtitle3
                ),
              ],
            ),

            OnBoardingDotNavigator(),

            OnBoardingNextBotton(),

            OnBoardingSkipBotton(),
          ],
        ),
      ),
    );
  }
}