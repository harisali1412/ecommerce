import 'package:ecommerce/common/widgets/loaders/loader.dart';
import 'package:ecommerce/data/repositories/user/user_repository.dart';
import 'package:ecommerce/features/authentication/connectivity/network_manager.dart';
import 'package:ecommerce/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce/features/personalization/screens/profile/profile.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/popups/full_screen_loader.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateNameController extends GetxController {
  static UpdateNameController get instace => Get.find();

   // Variables
  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final userController = UserController.instance;
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> updateUserNameFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    // TODO: implement onInit
    initializeNames();
    super.onInit();
  }
  
  // Fetch user record
  void initializeNames() async{
    firstName.text = userController.user.value.firstName;
    lastName.text = userController.user.value.lastName;
  }

  // Update user name
  Future<void> updateUserName() async{
    try{
      // Start loading
      FullScreenLoader.openLoadingDialog('We are updateing your information', CustomImageStrings.docerAnimation);

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if(!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Form validation
      if(!updateUserNameFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Update user first and last name in firebase firstore
      Map<String, dynamic> name = {'FirstName': firstName.text.trim(), 'LastName': lastName.text.trim()};
      await userRepository.updateSingleField(name);

      // Update Rx user value
      userController.user.value.firstName = firstName.text.trim();
      userController.user.value.lastName = lastName.text.trim();

      FullScreenLoader.stopLoading();

      // Show success message
      AppSnackBar.successSnackBar(
        title: 'Congratulations', 
        message: 'Your name has been updated'
      );

      // Move to previous screen
      Get.off(() => ProfileScreen());

    }catch (e){
      // Remove loader
      FullScreenLoader.stopLoading();

      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());    
    }
  }
}