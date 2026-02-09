import 'package:ecommerce/common/styles/shadows.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce/common/widgets/images/rounded_image.dart';
import 'package:ecommerce/common/widgets/texts/brand_title_with_verified_icon.dart';
import 'package:ecommerce/common/widgets/texts/product_price_tag.dart';
import 'package:ecommerce/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce/features/shop/screens/product_details/product_detail.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ProductVerticalCard extends StatelessWidget {
  const ProductVerticalCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    // Container with side paddings, color, edges, radius and shadow
    return GestureDetector(
      onTap: () => Get.to(ProductDetail()),
      child: Container(
        width: 180,
        padding: EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [ShadowStyle.verticalProductShadow],
          borderRadius: BorderRadius.circular(CustomSizes.productImageRadius),
          color: dark ? CustomColors.darkerGrey : CustomColors.white,
        ),

        child: Column(
          children: [
            // Thumbnail, wishlist button, discount tag
            RoundedContainer(
              height: 180,
              padding: EdgeInsets.all(CustomSizes.sm),
              backgroundColor: dark ? CustomColors.dark : CustomColors.light,
              child: Stack(
                children: [
                  // Thumbnail images
                  RoundedImage(
                    imageUrl: CustomImageStrings.productImage1,
                    applyImageRadius: true,
                  ),
                  // Sale tag
                  Positioned(
                    top: 10,
                    child: RoundedContainer(
                      radius: CustomSizes.sm,
                      backgroundColor: CustomColors.secondary.withValues(alpha: 0.8),
                      padding: EdgeInsets.symmetric(
                        horizontal: CustomSizes.sm,
                        vertical: CustomSizes.xs,
                      ),
                      child: Text(
                        '25%',
                        style: Theme.of(context).textTheme.labelLarge!.apply(
                          color: CustomColors.black,
                        ),
                      ),
                    ),
                  ),

                  // Fav icon button
                  Positioned(
                    top: 0,
                    right: 0,
                    child: CircularIcon(
                      icon: Iconsax.heart5,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: CustomSizes.spaceBtwItems / 2),

            // Details
            Padding(
              padding: EdgeInsets.only(left: CustomSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductTitleText(title: 'Green Nike Air Shoes', smallSize: true,),
                  SizedBox(height: CustomSizes.spaceBtwItems / 2),
                  BrandTitleTextWithVerifiedIcon(title: 'Nike',),
                ],
              ),
            ),
            Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: CustomSizes.sm),
                  child: ProductPriceTag(price: '35.0'),
                ),

                Container(
                  decoration: BoxDecoration(
                    color: CustomColors.dark,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(CustomSizes.cardRadiusMd),
                      bottomRight: Radius.circular(
                        CustomSizes.productImageRadius,
                      ),
                    ),
                  ),

                  child: SizedBox(
                    width: CustomSizes.iconLg * 1.2,
                    height: CustomSizes.iconLg * 1.2,
                    child: Icon(Iconsax.add, color: CustomColors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

