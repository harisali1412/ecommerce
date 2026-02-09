import 'package:ecommerce/data/repositories/authentication/authentication_repository.dart';
import 'package:ecommerce/features/authentication/controllers/verify_email_controller.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VerifyEmail extends StatelessWidget {
  const VerifyEmail({super.key, this.email});

  final String? email;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(VerifyEmailController());

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(onPressed: () => AuthenticationRepository.instance.logout(), icon: Icon(Icons.clear))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              // Image
              Image(image: 
              AssetImage(CustomImageStrings.deliveredEmailIllustration),
              width: HelperFunction.screenWidth() * 0.6,
              ),
              SizedBox(height: CustomSizes.spaceBtwSections,),
              
              // Title & Subtitle
              Text(
                CustomTextStrings.confirmEmailTitle, 
                style: Theme.of(context).textTheme.headlineMedium, 
                textAlign: TextAlign.center,
              ),

              SizedBox(height: CustomSizes.spaceBtwItems,),

              Text(
                email ?? '',
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: CustomSizes.spaceBtwItems,),

              Text(
                CustomTextStrings.confirmEmailSubTitle,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),

              SizedBox(height: CustomSizes.spaceBtwSections,),

              // Buttons
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(onPressed: () => controller.checkEmailVerificationStatus(), 
                child: Text(CustomTextStrings.econtinue)),
              ),

              SizedBox(height: CustomSizes.spaceBtwItems,),

              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => controller.sendEmailVerification(), 
                  child: Text(CustomTextStrings.resendEmail)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}