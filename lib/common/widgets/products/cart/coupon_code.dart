import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class CouponCode extends StatelessWidget {
  const CouponCode({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    
    return RoundedContainer(
      showBorder: true,
      backgroundColor: dark ? CustomColors.dark : CustomColors.white,
      padding: EdgeInsets.only(
        top: CustomSizes.sm,
        bottom: CustomSizes.sm,
        right: CustomSizes.sm,
        left: CustomSizes.md,
      ),
      child: Row(
        children: [
          // Text field
          Flexible(
            child: TextFormField(
              decoration: InputDecoration(
                hintText: 'Have a promo code? Enter here',
                border: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
              ),
            ),
          ),
    
          // Button
          SizedBox(
            width: 80,
            child: ElevatedButton(
              onPressed: (){}, 
              style: ElevatedButton.styleFrom(
                foregroundColor: dark ? CustomColors.white.withValues(alpha: 0.5) : CustomColors.dark.withValues(alpha: 0.5),
                backgroundColor: CustomColors.grey.withValues(alpha: 0.2),
                side: BorderSide(color: CustomColors.grey.withValues(alpha: 0.1)),
              ),
              child: Text('Apply')
            ),
          ),
        ],
      ),
    );
  }
}