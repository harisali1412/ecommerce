import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class VerticalImageText extends StatelessWidget {
  const VerticalImageText({
    super.key, 
    required this.image, 
    required this.title, 
    this.textColor = Colors.white, 
    this.backgroundColor, 
    this.onTap,
  });

  final String image, title;
  final Color textColor;
  final Color? backgroundColor;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(right: CustomSizes.spaceBtwItems),
        child: Column(
          children: [
            // Circular icon
            Container(
              width: 56,
              height: 56,
              padding: EdgeInsets.all(CustomSizes.md),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                color: backgroundColor ?? (dark ? CustomColors.black : CustomColors.white)
              ),
              child: Center(child: Image(image: AssetImage(image),
              fit: BoxFit.cover,
              color: (dark ? CustomColors.light : CustomColors.dark),
              )),
            ),
        
            SizedBox(height: CustomSizes.spaceBtwItems / 2,),
        
            // Text
            SizedBox(
              width: 55,
              child: Text(title, 
              style: Theme.of(context).textTheme.labelMedium!.apply(
                color: textColor),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
