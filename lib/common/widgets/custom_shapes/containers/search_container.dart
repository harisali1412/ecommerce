import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/device/device_utility.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SearchContainter extends StatelessWidget {
  const SearchContainter({
    super.key, 
    required this.text, 
    this.icon = Iconsax.search_normal, 
    this.showBackground = true, 
    this.showBorder = true, 
    this.onTap, 
    this.padding = const EdgeInsets.symmetric(horizontal: 24.0),
  });

  final String text;
  final IconData? icon;
  final bool showBackground, showBorder;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: padding,
        child: Container(
          width: DeviceUtils.getScreenWidth(context),
          decoration: BoxDecoration(
            color: showBackground ? dark ? CustomColors.dark : CustomColors.light : Colors.transparent,
            borderRadius: BorderRadius.circular(CustomSizes.cardRadiusLg),
            border: showBorder ? Border.all(color: CustomColors.grey) : null
          ),
      
          child: Row(
            children: [
              SizedBox(width: CustomSizes.spaceBtwItems,),
              Icon(icon, color: CustomColors.darkerGrey,),
              SizedBox(width: CustomSizes.spaceBtwItems,),
              SizedBox(height: CustomSizes.spaceBtwItems * 3,),
              Text(text, style: Theme.of(context).textTheme.bodySmall,)
            ],
          ),
        ),
      ),
    );
  }
}
