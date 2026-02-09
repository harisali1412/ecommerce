import 'package:ecommerce/common/widgets/loaders/animation_loader.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class FullScreenLoader {
  static void openLoadingDialog(String text, String animation){
    showDialog(
      context: Get.overlayContext!,
      barrierDismissible: false,
      builder: (_) => PopScope(
        canPop: false,
        child: Container(
          color: HelperFunction.isDarkMode(Get.context!) ? CustomColors.dark : CustomColors.white,
          width: double.infinity, height: double.infinity,
          child: Column(
            children: [
              SizedBox(height: 250,),
              AnimationLoaderScreen(text: text, animation: animation)
            ],
          ),
        )
      )
    );
  }

  static void stopLoading(){
    Navigator.of(Get.overlayContext!).pop();
  }
}