import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

class CloudinaryService {
  static const String cloudName = "dpcp6ntkg";
  static const String uploadPreset = "ecommerce";

  // EXISTING METHOD (FILE upload) — KEEP
  static Future<String?> uploadImage(File image) async {
    final uri = Uri.parse(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
    );

    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = uploadPreset
      ..files.add(
        await http.MultipartFile.fromPath('file', image.path),
      );

    final response = await request.send();

    if (response.statusCode == 200) {
      final res = await response.stream.bytesToString();
      return jsonDecode(res)['secure_url'];
    }
    return null;
  }

  // Load image bytes from assets
  Future<Uint8List> getImageDataFromAssets(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    return byteData.buffer.asUint8List();
  }

  // Upload image bytes (Assets → Cloudinary)
  Future<String> uploadImageData(
    String folder,
    Uint8List imageData,
    String fileName,
  ) async {
    final uri = Uri.parse(
      "https://api.cloudinary.com/v1_1/$cloudName/image/upload",
    );

    final request = http.MultipartRequest('POST', uri)
      ..fields['upload_preset'] = uploadPreset
      ..fields['folder'] = folder
      ..files.add(
        http.MultipartFile.fromBytes(
          'file',
          imageData,
          filename: '$fileName.jpg',
        ),
      );

    final response = await request.send();
    final resStr = await response.stream.bytesToString();
    final data = jsonDecode(resStr);

    if (response.statusCode == 200) {
      return data['secure_url'];
    } else {
      throw 'Cloudinary upload failed';
    }
  }
}
