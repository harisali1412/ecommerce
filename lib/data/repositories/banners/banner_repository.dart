import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce/data/repositories/exceptions/exceptions.dart';
import 'package:ecommerce/features/shop/models/banner_model.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class BannerRepository extends GetxController {
  static BannerRepository get instance => Get.find();

  // Variables
  final _db = FirebaseFirestore.instance;

  // Get all order related to current user
  Future<List<BannerModel>> fetchBanners() async{
    try{
      final result = await _db.collection('Banners').where('Active', isEqualTo: true).get();
      return result.docs.map((DocumentSnapshot) => BannerModel.fromSnapshot(DocumentSnapshot)).toList();
    } on FirebaseException catch (e){
      throw CustomFirebaseException(e.code).message;
    } on FormatException catch (_){
      throw CustomFormatException();
    } on PlatformException catch (e){
      throw CustomPlatformException(e.code).message;
    } catch (e){
      throw 'Something went wrong. Please try again!';
    }
  }
  // Upload banners to the cloud firestore
}