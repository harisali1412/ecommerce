import 'package:ecommerce/common/widgets/loaders/loader.dart';
import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/data/repositories/exceptions/user_model.dart';
import 'package:ecommerce/data/repositories/user/user_repository.dart';
import 'package:ecommerce/features/authentication/connectivity/network_manager.dart';
import 'package:ecommerce/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupController extends GetxController {
  static SignupController get instance => Get.find();

  // Variables
  final hidePassword = true.obs;
  final privacyPolicy = true.obs;
  final email = TextEditingController(); // Controller for email input
  final firstName = TextEditingController(); // Controller for first name input
  final lastName = TextEditingController(); // Controller for last name input
  final username = TextEditingController(); // Controller for username input
  final password = TextEditingController(); // Controller for password input
  final phoneNumber = TextEditingController(); // Controller for phone number input
  GlobalKey<FormState> signupFormKey = GlobalKey<FormState>(); // Form key for form validation

  // Signup
  Future<void> signup() async {
    try {
      // Start loading
      FullScreenLoader.openLoadingDialog('We are processing your information', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        AppSnackBar.warningSnackBar(title: 'No Internet', message: 'Please check your connection.');
        return;
      }

      // Form validation
      if (!(signupFormKey.currentState?.validate() ?? false)) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Privacy policy check
      if (!privacyPolicy.value) {
        AppSnackBar.warningSnackBar(
          title: 'Accept Privacy Policy',
          message: 'In order to create account, you must have to read and accept the Privacy Policy & Terms of Use.'
        );
        return;
      }

      // Register user in the firebase authentication & save user data in firebase
      final userCredential = await AuthenticationRepository.instance.registerWithEmailAndPassword(email.text.trim(), password.text.trim());

      // Save authenticated user data in firebase firestore
      final newUser = UserModel(
        id: userCredential.user?.uid ?? '',
        username: username.text.trim(),
        email: email.text.trim(),
        firstName: firstName.text.trim(),
        lastName: lastName.text.trim(),
        phoneNumber: phoneNumber.text.trim(),
        profilePicture: ''
      );

      final userRepository = Get.put(UserRepository());
      await userRepository.saveUserRecord(newUser);

      FullScreenLoader.stopLoading();

      // Show success message
      AppSnackBar.successSnackBar(
        title: 'Congratulations',
        message: 'Your account has been created! Verify email to continue'
      );

      // Move to verify email address
      Get.to(VerifyEmail(email: email.text.trim()));

    } catch (e) {
      // Remove loader
      FullScreenLoader.stopLoading();
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }
}