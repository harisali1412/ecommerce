import 'package:ecommerce/common/widgets/images/rounded_image.dart';
import 'package:ecommerce/common/widgets/texts/brand_title_with_verified_icon.dart';
import 'package:ecommerce/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class CartItem extends StatelessWidget {
  const CartItem({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Row(
      children: [
        // Image
        RoundedImage(
          imageUrl: CustomImageStrings.productImage11,
          width: 60, height: 60,
          padding: EdgeInsets.all(CustomSizes.sm),
          backgroundColor: dark ? CustomColors.darkerGrey : CustomColors.light,
        ),
        SizedBox(width: CustomSizes.spaceBtwItems,),
    
        // Title, price and size
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              BrandTitleTextWithVerifiedIcon(title: 'Nike',),
              Flexible(child: ProductTitleText(title: 'Black Sports Shoes', maxLines: 1,)),
              Text.rich(
                TextSpan(children: [
                  TextSpan(text: 'Color ', style: Theme.of(context).textTheme.bodySmall),
                  TextSpan(text: 'Green ', style: Theme.of(context).textTheme.bodyLarge),
                  TextSpan(text: 'Size ', style: Theme.of(context).textTheme.bodySmall),
                  TextSpan(text: 'UK 08 ', style: Theme.of(context).textTheme.bodyLarge),
                ])
              )
            ],
          ),
        )
      ],
    );
  }
}