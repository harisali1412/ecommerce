import 'package:ecommerce/common/widgets/icons/circular_icon.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class ProductQuantityWithAddRemoveButton extends StatelessWidget {
  const ProductQuantityWithAddRemoveButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircularIcon(
          icon: Iconsax.minus,
          width: 32,
          height: 32,
          size: CustomSizes.md,
          color: dark ? CustomColors.white : CustomColors.black,
          backgroundColor: dark ? CustomColors.darkerGrey : CustomColors.light,
        ),
    
        SizedBox(width: CustomSizes.spaceBtwItems,),
        Text('2', style: Theme.of(context).textTheme.titleSmall,),
        SizedBox(width: CustomSizes.spaceBtwItems,),
    
        CircularIcon(
          icon: Iconsax.add,
          width: 32,
          height: 32,
          size: CustomSizes.md,
          color: CustomColors.white,
          backgroundColor: CustomColors.primary,
        ),
      ],
    );
  }
}
