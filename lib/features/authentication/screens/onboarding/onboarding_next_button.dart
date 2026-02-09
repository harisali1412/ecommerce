import 'package:ecommerce/features/authentication/controllers/onboarding_controller.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/device/device_utility.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class OnBoardingNextButton extends StatelessWidget {
  const OnBoardingNextButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Positioned(
      bottom: DeviceUtils.getBottomNavigationBarHeight(),
      right: CustomSizes.defaultSpace,
      child: ElevatedButton(
        onPressed: (){
          OnBoardingController.instance.nextPage();
        }, 
        style: ElevatedButton.styleFrom(
          shape: CircleBorder(), 
          backgroundColor: dark ? CustomColors.primary : Colors.black
        ),
        child: Icon(Icons.arrow_forward_outlined)
      ),
    );
  }
}
