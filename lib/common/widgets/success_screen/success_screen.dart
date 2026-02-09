import 'package:ecommerce/common/styles/spacing_styles.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.image, required this.title, required this.subTitle, required this.onPressed});

  final String image, title, subTitle;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(padding: SpacingStyles.paddingWithAppBarHeight * 2,
        child: Column(
          children: [
              // Image
              Image(image: 
              AssetImage(CustomImageStrings.staticSuccessIllustration),
              width: HelperFunction.screenWidth() * 0.6,
              ),
              SizedBox(height: CustomSizes.spaceBtwSections,),
              
              // Title & Subtitle
              Text(
                title, style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center,
              ),

              SizedBox(height: CustomSizes.spaceBtwItems,),

              Text(
                subTitle, style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center,
              ),

              SizedBox(height: CustomSizes.spaceBtwSections,),
              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: onPressed, child: Text(CustomTextStrings.econtinue)),
              ),
          ],
        ),
        ),
      ),
    );
  }
}