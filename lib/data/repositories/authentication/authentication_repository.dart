import 'package:ecommerce/data/repositories/exceptions/exceptions.dart';
import 'package:ecommerce/data/repositories/user/user_repository.dart';
import 'package:ecommerce/features/authentication/screens/login/login.dart';
import 'package:ecommerce/features/authentication/screens/onboarding/onboarding.dart';
import 'package:ecommerce/features/authentication/screens/signup/widgets/verify_email.dart';
import 'package:ecommerce/navigation_menu.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  // Variables
  final deviceStorage = GetStorage();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get authenticated user
  User? get authUser => _auth.currentUser;

  @override
  void onReady() {
    FlutterNativeSplash.remove();
    screenRedirect();
  }

  // Redirect user on app start
  Future<void> screenRedirect() async {
    final user = _auth.currentUser;

    if (user != null) {
      if (user.emailVerified) {
        Get.offAll(() => NavigationMenu());
      } else {
        Get.offAll(() => VerifyEmail(email: user.email));
      }
    } else {
      if (kDebugMode) {
        print("========== GetStorage ==========");
        print(deviceStorage.read('isFirstTime'));
      }

      deviceStorage.writeIfNull('isFirstTime', true);
      deviceStorage.read('isFirstTime') != true
          ? Get.offAll(() => LoginScreen())
          : Get.offAll(() => OnboardingScreen());
    }
  }

  // Email login
  Future<UserCredential> loginWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.signInWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw CustomFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw CustomPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }

  // Email register
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      throw CustomFirebaseException(e.code).message;
    } on PlatformException catch (e) {
      throw CustomPlatformException(e.code).message;
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }

  // Re-authenticate
  Future<UserCredential> reAuthenticateWithEmailAndPassword(
      String email, String password) async {
    try {
      final credential =
          EmailAuthProvider.credential(email: email, password: password);
      return await _auth.currentUser!
          .reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }

  // Email verification
  Future<void> sendEmailVerification() async {
    try {
      await _auth.currentUser?.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    }
  }

  // Reset password
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    }
  }

  // ============================
  // Google Sign In (FIXED)
  // ============================
  Future<UserCredential?> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // Web popup flow
        final GoogleAuthProvider provider = GoogleAuthProvider();
        return await _auth.signInWithPopup(provider);
      }

      // Initialize Google Sign-In (required in v7.x)
      await GoogleSignIn.instance.initialize();

      // Authenticate the user - returns GoogleSignInAccount directly
      final GoogleSignInAccount? userAccount = await GoogleSignIn.instance.authenticate();

      if (userAccount == null) {
        return null;
      }

      final GoogleSignInAuthentication googleAuth =
          userAccount.authentication;

      final OAuthCredential credential =
          GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      return await _auth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }

  // Logout
  Future<void> logout() async {
    try {
      if (!kIsWeb) {
        await GoogleSignIn.instance.disconnect();
      }
      await _auth.signOut();
      Get.offAll(() => LoginScreen());
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }

  // Delete account
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance
          .removeUserRecord(_auth.currentUser!.uid);
      await _auth.currentUser?.delete();
    } on FirebaseAuthException catch (e) {
      throw CustomFirebaseAuthException(e.code).message;
    } catch (_) {
      throw 'Something went wrong. Please try again!';
    }
  }
}