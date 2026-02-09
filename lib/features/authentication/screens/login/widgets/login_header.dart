import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image(
          height: 150,
          image: AssetImage(
            dark ? CustomImageStrings.lightAppLogo : CustomImageStrings.darkAppLogo
          ),
        ),
        Text(CustomTextStrings.loginTitle, style: Theme.of(context).textTheme.headlineMedium,),
        SizedBox(height: CustomSizes.sm,),
        Text(CustomTextStrings.loginSubTitle, style: Theme.of(context).textTheme.bodyMedium,),
      ],
    );
  }
}