import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/circular_container.dart';
import 'package:ecommerce/common/widgets/images/rounded_image.dart';
import 'package:ecommerce/common/widgets/loaders/shimmer.dart';
import 'package:ecommerce/features/shop/controllers/banner_controller.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PromoSlider extends StatelessWidget {
  const PromoSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BannerController());

    return Obx((){
      // Loader
      if(controller.isLoading.value) return ShimmerEffect(width: double.infinity, height: 190);

      // No data found
      if(controller.banners.isEmpty){
        return Center(child: Text("No Data Found"));
      }

      else{
        return Column(
          children: [
            CarouselSlider(
              items: controller.banners.map((banner) => RoundedImage(imageUrl: banner.imageUrl, isNetworkImage: true, onPressed: () => Get.toNamed(banner.targetScreen),)).toList(),
              options: CarouselOptions(
                viewportFraction: 1,
                onPageChanged: (index, _) => controller.updatePageIndicator(index),
              ),
            ),

            SizedBox(height: CustomSizes.spaceBtwItems),
            Center(
              child: Obx(
                () => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (int i = 0; i < controller.banners.length; i++)
                      CircularContainer(
                        height: 4,
                        width: 20,
                        margin: EdgeInsets.only(right: 10),
                        backgroundColor: controller.carouselCurrentIndex.value == i ? 
                        CustomColors.primary : CustomColors.grey,
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      }
    });
  }
}
