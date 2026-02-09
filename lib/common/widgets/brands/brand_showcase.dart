import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/brands/brand_card.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class BrandShowcase extends StatelessWidget {
  const BrandShowcase({
    super.key, required this.images,
  });

  final List<String> images;

  @override
  Widget build(BuildContext context) {
    return RoundedContainer(
      borderColor: CustomColors.darkGrey,
      backgroundColor: Colors.transparent,
      showBorder: true,
      margin: EdgeInsets.only(bottom: CustomSizes.spaceBtwItems),
      padding: EdgeInsets.all(CustomSizes.md),
      child: Column(
        children: [
          // Brand with products count
          BrandCard(showBorder: false),
          SizedBox(height: CustomSizes.spaceBtwItems),
          // Brand top 3 product images
          Row(
            children: images.map((image) => brandTopProductImageWidget(image, context)).toList(),
          ),
        ],
      ),
    );
  }

  Widget brandTopProductImageWidget(String image, context){
    final dark = HelperFunction.isDarkMode(context);

    return Expanded(
      child: RoundedContainer(
        height: 100,
        backgroundColor: dark ? CustomColors.darkerGrey : CustomColors.light,
        margin: EdgeInsets.only(right: CustomSizes.sm),
        padding: EdgeInsets.all(CustomSizes.md),
        child: Image(fit: BoxFit.contain, image: AssetImage(image),),
      )
    );
  }
}
