import 'package:ecommerce/features/authentication/controllers/forget_password_controller.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ForgetPasswordController());

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(CustomSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headings
            Text(CustomTextStrings.forgetPasswordTitle, style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: CustomSizes.spaceBtwItems,),
            Text(CustomTextStrings.forgetPasswordSubTitle, style: Theme.of(context).textTheme.labelMedium,),
            SizedBox(height: CustomSizes.spaceBtwSections * 2,),

            // Text field
            Form(
              key: controller.forgetPasswordFormKey,
              child: TextFormField(
                controller: controller.email,
                decoration: InputDecoration(
                  prefixIcon: Icon(Iconsax.direct_right1),
                  labelText: CustomTextStrings.email,
                ),
              ),
            ),
            SizedBox(height: CustomSizes.spaceBtwSections,),

            // Submit buton
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => controller.sendPasswordResetEmail(), 
                child: Text(CustomTextStrings.submit)
              )
            ),
          ],
        ),
      ),
    );
  }
}