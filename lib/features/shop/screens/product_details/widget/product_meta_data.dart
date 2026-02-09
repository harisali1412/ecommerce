import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/images/circular_image.dart';
import 'package:ecommerce/common/widgets/texts/brand_title_with_verified_icon.dart';
import 'package:ecommerce/common/widgets/texts/product_price_tag.dart';
import 'package:ecommerce/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/enums.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class ProductMetaData extends StatelessWidget {
  const ProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price and sale
        Row(
          children: [
            // Sale tag
            RoundedContainer(
              radius: CustomSizes.sm,
              backgroundColor: CustomColors.secondary.withValues(alpha: 0.8),
              padding: EdgeInsets.symmetric(
                horizontal: CustomSizes.sm,
                vertical: CustomSizes.xs,
              ),
              child: Text(
                '25%',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.apply(color: CustomColors.black),
              ),
            ),

            SizedBox(width: CustomSizes.spaceBtwItems,),

            // Price
            Text('\$250', style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough),),
            SizedBox(width: CustomSizes.spaceBtwItems,),
            ProductPriceTag(price: '175', isLarge: true,),
          ],
        ),

        SizedBox(height: CustomSizes.spaceBtwItems / 1.5,),

        // Title
        ProductTitleText(title: 'Red Nike Sports Shirt'),
        SizedBox(height: CustomSizes.spaceBtwItems / 1.5,),

        // Stock status
        Row(
          children: [
            ProductTitleText(title: 'Stock'),
            SizedBox(width: CustomSizes.spaceBtwItems,),
            Text('In Stock', style: Theme.of(context).textTheme.titleMedium,),
          ],
        ),
        SizedBox(height: CustomSizes.spaceBtwItems / 1.5,),
        // Brand
        Row(
          children: [
            CircularImage(
              image: CustomImageStrings.shoeIcon,
              size: 32,
              overlayColor: dark ? CustomColors.white : CustomColors.black,
            ), 
            SizedBox(width: CustomSizes.spaceBtwItems,),
            BrandTitleTextWithVerifiedIcon(title: 'Nike', brandTextSize: TextSizes.medium,)
          ],
        )
      ],
    );
  }
}
