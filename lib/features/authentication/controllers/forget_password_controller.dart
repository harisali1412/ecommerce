import 'package:ecommerce/common/widgets/loaders/loader.dart';
import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/features/authentication/connectivity/network_manager.dart';
import 'package:ecommerce/features/authentication/screens/password_configuration/reset_password.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgetPasswordController extends GetxController {
  static ForgetPasswordController get instance => Get.find();

  // Variables
  final email = TextEditingController();
  GlobalKey<FormState> forgetPasswordFormKey = GlobalKey<FormState>();

  // Send password reset email
  Future<void> sendPasswordResetEmail() async{
    try{
      // Start loading
      FullScreenLoader.openLoadingDialog('Processing your request...', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Form validation
      if(!forgetPasswordFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendPasswordResetEmail(email.text.trim());

      // Remove loader
      FullScreenLoader.stopLoading();

      // Show success message
      AppSnackBar.successSnackBar(
        title: 'Email sent', 
        message: 'Email link sent to Reset our password'.tr
      );

      Get.to(() => ResetPassword(email: email.text.trim(),));

    }catch(e){
      // Remove loader
      FullScreenLoader.stopLoading();
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  Future<void> resendPasswordResetEmail(String email) async{
    try{
      // Start loading
      FullScreenLoader.openLoadingDialog('Processing your request...', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance.sendPasswordResetEmail(email);

      // Remove loader
      FullScreenLoader.stopLoading();

      // Show success message
      AppSnackBar.successSnackBar(
        title: 'Email sent', 
        message: 'Email link sent to Reset our password'.tr
      );

    }catch(e){
      // Remove loader
      FullScreenLoader.stopLoading();
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}