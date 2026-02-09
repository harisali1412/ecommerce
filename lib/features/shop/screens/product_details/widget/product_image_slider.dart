import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/custom_shapes/curved_edges/curved_edge_widget.dart';
import 'package:ecommerce/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce/common/widgets/images/rounded_image.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProductImageSlider extends StatelessWidget {
  const ProductImageSlider({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
 
    return CurveEdgeWidget(child: Container(
      color: dark ? CustomColors.darkerGrey : CustomColors.light,
      child: Stack(
        children: [
          // Main large image
          SizedBox(
            height: 400,
            child: Padding(
              padding: EdgeInsets.all(CustomSizes.productImageRadius * 2),
              child: Center(child: Image(image: AssetImage(CustomImageStrings.productImage10))),
            ),
          ),
    
          // Image slider
          Positioned(
            bottom: 30,
            right: 0,
            left: CustomSizes.defaultSpace,
            child: SizedBox(
              height: 80,
              child: ListView.separated(
                itemCount: 6,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                physics: AlwaysScrollableScrollPhysics(),
                separatorBuilder: (_, __) => SizedBox(width: CustomSizes.spaceBtwItems,),
                itemBuilder: (_, index) => RoundedImage(
                  width: 80,
                  backgroundColor: dark ? CustomColors.dark : CustomColors.white,
                  border: Border.all(color: CustomColors.primary),
                  padding: EdgeInsets.all(CustomSizes.sm),
                  imageUrl: CustomImageStrings.productImage10
                ),
              ),
            ),
          ),
    
          CustomAppBar(
            showBackArrow: true,
            actions: [CircularIcon(icon: Iconsax.heart5, color: Colors.red,)],
          ),
        ],
      ),
    ),);
  }
}