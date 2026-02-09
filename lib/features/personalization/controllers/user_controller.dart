import 'package:ecommerce/common/widgets/loaders/loader.dart';
import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/data/repositories/exceptions/user_model.dart';
import 'package:ecommerce/data/repositories/user/user_repository.dart';
import 'package:ecommerce/features/authentication/connectivity/network_manager.dart';
import 'package:ecommerce/features/authentication/screens/login/login.dart';
import 'package:ecommerce/features/personalization/screens/profile/widgets/reauthenticate_user_login_form.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/popups/full_screen_loader.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  Rx<UserModel> user = UserModel.empty().obs;
  final hidePassword = false.obs;
  final profileLoading = false.obs;
  final imageUploading = false.obs;
  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchUserRecord();
  }

  Future<void> fetchUserRecord() async {
    try {
      profileLoading.value = true;
      final user = await userRepository.fetchUserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileLoading.value = false;
    }
  }

  Future<void> saveUserRecord(UserCredential? userCredentials) async {
    try {
      // First update Rx user and then check if user is already stored
      await fetchUserRecord();
      // If no record already stored
      if (user.value.id.isEmpty) {
        if (userCredentials != null) {
          // Convert fullname to first and last names
          final nameParts = UserModel.nameParts(
            userCredentials.user!.displayName ?? '',
          );
          final username = UserModel.generateUsername(
            userCredentials.user!.displayName ?? '',
          );

          // Map data
          final user = UserModel(
            id: userCredentials.user!.uid,
            username: username,
            email: userCredentials.user!.email ?? '',
            firstName: nameParts[0],
            lastName: nameParts.length > 1
                ? nameParts.sublist(1).join(' ')
                : '',
            phoneNumber: userCredentials.user!.phoneNumber ?? '',
            profilePicture: userCredentials.user!.photoURL ?? '',
          );

          // Save user data
          await userRepository.saveUserRecord(user);
        }
      }
    } catch (e) {
      AppSnackBar.warningSnackBar(
        title: 'Data not saved',
        message:
            'Something went wrong while saving your information. You can re-save your information in your Profile.',
      );
    }
  }

  // Delete acount warning
  void deleteAccountWarningPopup() {
    Get.defaultDialog(
      contentPadding: EdgeInsets.all(CustomSizes.md),
      title: 'Delete Account',
      middleText:
          'Are you sure you want to delete your account permanently? This action is not reversible and all of your data will be removed permanently.',
      confirm: ElevatedButton(
        onPressed: () async => deleteUserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: const BorderSide(color: Colors.red),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: CustomSizes.lg),
          child: Text('Delete'),
        ),
      ),
      cancel: OutlinedButton(
        child: const Text('Cancel'),
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
      ),
    );
  }

  // Delete user account
  void deleteUserAccount() async {
    try {
      FullScreenLoader.openLoadingDialog(
        'Processing',
        CustomImageStrings.docerAnimation,
      );

      // First reauthenticate user
      final auth = AuthenticationRepository.instance;
      final provider = auth.authUser?.providerData.isNotEmpty == true
          ? auth.authUser!.providerData.first.providerId
          : '';
      if (provider == 'google.com') {
        await auth.signInWithGoogle();
        await auth.deleteAccount();
        FullScreenLoader.stopLoading();
        Get.off(() => LoginScreen());
      } else if (provider == 'password') {
        FullScreenLoader.stopLoading();
        Get.to(() => ReAuthLoginForm());
      } else {
        // Unknown provider or not logged in
        FullScreenLoader.stopLoading();
        AppSnackBar.errorSnackBar(title: 'Error', message: 'Unknown authentication provider.');
      }
    } catch (e) {
      // Remove loader
      FullScreenLoader.stopLoading();
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  Future<void> reAuthenticateEmailAndPasswordUser() async {
    try {
      // Start loading
      FullScreenLoader.openLoadingDialog(
        'Processing...',
        CustomImageStrings.docerAnimation,
      );

      // Check internet connectivity
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Form validation
      if (!reAuthFormKey.currentState!.validate()) {
        FullScreenLoader.stopLoading();
        return;
      }

      // Update user first and last name in firebase firstore
      await AuthenticationRepository.instance
          .reAuthenticateWithEmailAndPassword(
            verifyEmail.text.trim(),
            verifyPassword.text.trim(),
          );
      await AuthenticationRepository.instance.deleteAccount();

      FullScreenLoader.stopLoading();

      // Move to previous screen
      Get.offAll(() => LoginScreen());
    } catch (e) {
      // Remove loader
      FullScreenLoader.stopLoading();

      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    }
  }

  // Upload profile image
  Future<void> uploadUserProfilePicture() async{
    try{
      imageUploading.value = true;
      final image = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70, maxHeight: 512, maxWidth: 512);
      if(image != null){
        // Upload image
        final imageUrl = await userRepository.uploadImage('Users/Images/Profile/', image);
        // Update user image record
        Map<String, dynamic> json = {'ProfilePicture': imageUrl};
        await userRepository.updateSingleField(json);

        user.value.profilePicture = imageUrl;
        user.refresh();

        AppSnackBar.successSnackBar(
        title: 'Congratulations',
        message:
            'Your profile Image has been updated!',
      );
      }
    } catch(e){
      // Show some generic error to the user
      AppSnackBar.errorSnackBar(title: 'Oh Snap!', message: e.toString());
    } finally{
      imageUploading.value = false;
    }
  }
}
