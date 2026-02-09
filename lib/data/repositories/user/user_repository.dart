import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/data/repositories/exceptions/exceptions.dart';
import 'package:ecommerce/data/repositories/exceptions/user_model.dart';
import 'package:ecommerce/data/services/cloudinary_service.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function to save user data to firestore
  Future<void> saveUserRecord(UserModel user) async {
    try{
      await _db.collection("Users").doc(user.id).set(user.toJson());
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // Function to fetch user details based on user id
  Future<UserModel> fetchUserDetails() async {
    try{
      final documentSnapshot = await _db.collection("Users").doc(AuthenticationRepository.instance.authUser?.uid).get();
      if(documentSnapshot.exists){
        return UserModel.fromSnapshot(documentSnapshot);
      } else{
        return UserModel.empty();
      }
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // Function to tupdate user data in firestore
  Future<void> updateUserDetails(UserModel updateUser) async {
    try{
      await _db.collection("Users").doc(updateUser.id).set(updateUser.toJson());
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // Update any field in specific user collection
  Future<void> updateSingleField(Map<String, dynamic> json) async {
    try{
      await _db.collection("Users").doc(AuthenticationRepository.instance.authUser?.uid).update(json);
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // function to remove user data from firestore
  Future<void> removeUserRecord(String userId) async {
    try{
      await _db.collection("Users").doc(userId).delete();
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // Upload any image
  Future<String> uploadImage(String path, XFile image) async {
    try {
      final imageUrl = await CloudinaryService.uploadImage(File(image.path),);

    if (imageUrl == null) {
      throw 'Image upload failed';
    }

    return imageUrl;
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on CustomPlatformException catch (e){
      throw CustomFirebaseException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }
}