import 'package:flutter/material.dart';
import 'package:ecommerce/data/services/cloudinary_service.dart';

class CloudinaryTestScreen extends StatelessWidget {
  const CloudinaryTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cloudinary Test')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // CATEGORY IMAGE UPLOAD
            ElevatedButton(
              onPressed: () async {
                final cloudinary = CloudinaryService();

                final imageData =
                    await cloudinary.getImageDataFromAssets(
                  'assets/images/categories/shoes.jpg',
                );

                final imageUrl =
                    await cloudinary.uploadImageData(
                  'categories',
                  imageData,
                  'shoes',
                );

                print('CATEGORY IMAGE URL => $imageUrl');
              },
              child: const Text('Upload Category Image'),
            ),

            const SizedBox(height: 20),

            // BANNER IMAGE UPLOAD
            ElevatedButton(
              onPressed: () async {
                final cloudinary = CloudinaryService();

                final imageData =
                    await cloudinary.getImageDataFromAssets(
                  'assets/images/banners/banner1.jpg',
                );

                final imageUrl =
                    await cloudinary.uploadImageData(
                  'banners',
                  imageData,
                  'banner1',
                );

                print('BANNER IMAGE URL => $imageUrl');
              },
              child: const Text('Upload Banner Image'),
            ),
          ],
        ),
      ),
    );
  }
}
