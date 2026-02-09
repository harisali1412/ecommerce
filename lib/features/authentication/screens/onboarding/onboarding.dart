import 'package:ecommerce/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding_dot_navigation.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding_next_button.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding_page.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding_skip.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(OnBoardingController());

    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: controller.pageController,
            onPageChanged: controller.updatePageIndicator,
            children: [
              // Horizontal scroll page
              OnBoardingPage(
                image: CustomImageStrings.onBoardingImage1,
                title: CustomTextStrings.onBoardingTitle1,
                subTitle: CustomTextStrings.onBoardingSubTitle1,
              ),
              OnBoardingPage(
                image: CustomImageStrings.onBoardingImage2,
                title: CustomTextStrings.onBoardingTitle2,
                subTitle: CustomTextStrings.onBoardingSubTitle2,
              ),
              OnBoardingPage(
                image: CustomImageStrings.onBoardingImage3,
                title: CustomTextStrings.onBoardingTitle3,
                subTitle: CustomTextStrings.onBoardingSubTitle3,
              ),
            ],
          ),
                
          // Skip button
          OnBoardingSkip(),

          // Dot navigation smoothpage indicator
          OnBoardingDotNavigation(),

          // Circular button
          OnBoardingNextButton(),
        ],
      ),
    );
  }
}
