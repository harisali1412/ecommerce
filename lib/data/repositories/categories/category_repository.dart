import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/data/repositories/exceptions/exceptions.dart';
import 'package:ecommerce/data/services/cloudinary_service.dart';
import 'package:ecommerce/features/shop/models/category_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class CategoryRepository extends GetxController {
  static CategoryRepository get instance => Get.find();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Get all categories
  Future<List<CategoryModel>> getAllCategories() async{
    try{
      final snapshot = await _db.collection('Categories').get();
      final list = snapshot.docs.map((document) => CategoryModel.fromSnapshot(document)).toList();
      return list;
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on PlatformException catch (e){
      throw CustomPlatformException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }

  // Get sub categories

  // Upload categories to the cloud firebase
  Future<void> uploadDummyData(List<CategoryModel> categories) async{
    try{
      // Upload all the categories along with their images
      final storage = Get.put(CloudinaryService());

      // Loop through each category
      for (var category in categories){
        // Get image data link fro the local assets
        final file = await storage.getImageDataFromAssets(category.image);

        // Upload image and get its url
        final url = await storage.uploadImageData('Categories', file, category.name);

        // Assign url to category image attribute
        category.image = url;

        // Store category in firestore
        await _db.collection('Categories').doc(category.id).set(category.toJson());
      }
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on PlatformException catch (e){
      throw CustomPlatformException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  } 
}