import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/shop/screens/product_details/widget/bottom_add_to_cart.dart';
import 'package:ecommerce/features/shop/screens/product_details/widget/product_attributes.dart';
import 'package:ecommerce/features/shop/screens/product_details/widget/product_image_slider.dart';
import 'package:ecommerce/features/shop/screens/product_details/widget/product_meta_data.dart';
import 'package:ecommerce/features/shop/screens/product_details/widget/rating_and_share.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/product_reviews.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class ProductDetail extends StatelessWidget {
  const ProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      bottomNavigationBar: BottomAddToCart(),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // Product image slider
            ProductImageSlider(),

            // Product image detail
            Padding(
              padding: EdgeInsetsGeometry.only(
                right: CustomSizes.defaultSpace, 
                left: CustomSizes.defaultSpace, 
                bottom: CustomSizes.defaultSpace
              ),
              child: Column(
                children: [
                  // Rating & share button
                  RatingShare(),
                  // Price, title, stock, and brand
                  ProductMetaData(),
                  SizedBox(height: CustomSizes.spaceBtwSections / 2,),
                  // Attributes
                  ProductAttributes(),
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                  // Checkout button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(onPressed: (){}, child: Text('Checkout'))
                  ),
                  
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                  // Description
                  SectionHeading(title: 'Description', showActionButton: false,),
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                  ReadMoreText(
                    'This is a Product description for Red Nike Sports Shoes. There are more tihngs that can be added but I am just practicing and nothing else.',
                    trimLines: 2,
                    trimMode: TrimMode.Line,
                    trimCollapsedText: ' Show more',
                    trimExpandedText: ' Less',
                    moreStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    lessStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.justify,
                  ),

                  Divider(),

                  // Reviews
                  SizedBox(height: CustomSizes.spaceBtwItems,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionHeading(title: 'Reviews (199)', showActionButton: false,),
                      IconButton(onPressed: (){
                        Get.to(ProductReviews());
                      }, icon: Icon(Iconsax.arrow_right_3, size: 18,)),
                    ],
                  ),
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
