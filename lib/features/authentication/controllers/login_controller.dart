import 'package:ecommerce/common/widgets/loaders/loader.dart';
import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/features/authentication/connectivity/network_manager.dart';
import 'package:ecommerce/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  static LoginController get instance => Get.find();

  // Variables
  final hidePassword = true.obs;
  final rememberMe = true.obs;
  final localStorage = GetStorage();
  final email = TextEditingController();
  final password = TextEditingController();
  GlobalKey<FormState> loginFormKey = GlobalKey<FormState>();
  final userController = Get.put(UserController());

  static const String rememberMeEmailKey = 'REMEMBER_ME_EMAIL';
  static const String rememberMePasswordKey = 'REMEMBER_ME_PASSWORD';

  @override
  void onInit() {
    email.text = localStorage.read(rememberMeEmailKey) ?? '';
    password.text = localStorage.read(rememberMePasswordKey) ?? '';
    super.onInit();
  }

  // Login
  Future<void> login() async {
    try {
      // Start loading
      FullScreenLoader.openLoadingDialog('Logging in...', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        AppSnackBar.warningSnackBar(title: 'No Internet', message: 'Please check your connection.');
        return;
      }

      // Form validation
      if (!(loginFormKey.currentState?.validate() ?? false)) {
        FullScreenLoader.stopLoading();
        return;
      }

      if (rememberMe.value) {
        localStorage.write(rememberMeEmailKey, email.text.trim());
        localStorage.write(rememberMePasswordKey, password.text.trim());
      }

      // Login user with email and password authentication
      await AuthenticationRepository.instance.loginWithEmailAndPassword(email.text.trim(), password.text.trim());

      FullScreenLoader.stopLoading();
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Remove loader
      FullScreenLoader.stopLoading();
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  // Google signin
  void googleSignin() async {
    try {
      // Start loading
      FullScreenLoader.openLoadingDialog('Logging in...', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        AppSnackBar.warningSnackBar(title: 'No Internet', message: 'Please check your connection.');
        return;
      }

      // Google authentication
      final userCredential = await AuthenticationRepository.instance.signInWithGoogle();
      if (userCredential == null) {
        FullScreenLoader.stopLoading();
        AppSnackBar.warningSnackBar(title: 'Cancelled', message: 'Google sign-in was cancelled.');
        return;
      }

      // Save record
      await userController.saveUserRecord(userCredential);

      // Remove loader
      FullScreenLoader.stopLoading();
      AuthenticationRepository.instance.screenRedirect();
    } catch (e) {
      // Remove loader
      FullScreenLoader.stopLoading();
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}