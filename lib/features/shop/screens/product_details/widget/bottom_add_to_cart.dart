import 'package:ecommerce/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class BottomAddToCart extends StatelessWidget {
  const BottomAddToCart({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: CustomSizes.defaultSpace, vertical: CustomSizes.defaultSpace / 2
      ),
      decoration: BoxDecoration(
        color: dark ? CustomColors.darkerGrey : CustomColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(CustomSizes.cardRadiusLg),
          topRight: Radius.circular(CustomSizes.cardRadiusLg),
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircularIcon(
                icon: Iconsax.minus,
                backgroundColor: CustomColors.darkGrey,
                width: 40, height: 40,
                color: CustomColors.white,
              ),
              SizedBox(width: CustomSizes.spaceBtwItems,),
              Text('2', style: Theme.of(context).textTheme.titleSmall,),
              SizedBox(width: CustomSizes.spaceBtwItems,),
              CircularIcon(
                icon: Iconsax.add,
                backgroundColor: CustomColors.black,
                width: 40, height: 40,
                color: CustomColors.white,
              ),
            ],
          ),

          ElevatedButton(
            onPressed: (){}, 
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.all(CustomSizes.md),
              backgroundColor: CustomColors.black,
              side: BorderSide(color: CustomColors.black)
            ),
            child: Text('Add to cart')
          ),
        ],
      ),
    );
  }
}