import 'package:ecommerce/features/authentication/controllers/signup_controller.dart';
import 'package:ecommerce/features/authentication/screens/signup/widgets/terms_condition_checkbox.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignupController());

    return Form(
      key: controller.signupFormKey,
      child: Column(
        children: [

          // FIRST + LAST NAME ROW ONLY
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: controller.firstName,
                  validator: (value) => Validation.validateEmptyText('First Name', value),
                  expands: false,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.user),
                    labelText: CustomTextStrings.firstName,
                  ),
                ),
              ),

              SizedBox(width: CustomSizes.spaceBtwInputFields),

              Expanded(
                child: TextFormField(
                  controller: controller.lastName,
                  validator: (value) => Validation.validateEmptyText('Last Name', value),
                  expands: false,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.user),
                    labelText: CustomTextStrings.lastName,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: CustomSizes.spaceBtwInputFields),

          // Username
          TextFormField(
            controller: controller.username,
            validator: (value) => Validation.validateEmptyText('Username', value),
            expands: false,
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.user_edit),
              labelText: CustomTextStrings.username,
            ),
          ),

          SizedBox(height: CustomSizes.spaceBtwInputFields),

          // Email
          TextFormField(
            controller: controller.email,
            validator: (value) => Validation.validateEmail(value),
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.direct),
              labelText: CustomTextStrings.email,
            ),
          ),

          SizedBox(height: CustomSizes.spaceBtwInputFields),

          // Phone
          TextFormField(
            controller: controller.phoneNumber,
            validator: (value) => Validation.validatePhoneNumber(value),
            decoration: InputDecoration(
              prefixIcon: Icon(Iconsax.call),
              labelText: CustomTextStrings.phoneNo,
            ),
          ),

          SizedBox(height: CustomSizes.spaceBtwInputFields),

          // Password
          Obx(
            () => TextFormField(
              controller: controller.password,
              validator: (value) => Validation.validatePassword(value),
              obscureText: controller.hidePassword.value,
              decoration: InputDecoration(
                prefixIcon: Icon(Iconsax.password_check),
                labelText: CustomTextStrings.password,
                suffixIcon: IconButton(
                  onPressed: () => controller.hidePassword.value = !controller.hidePassword.value,
                  icon: Icon(controller.hidePassword.value ? Iconsax.eye_slash : Iconsax.eye)),
              ),
            ),
          ),

          SizedBox(height: CustomSizes.spaceBtwSections),

          // Terms
          TermsConditions(),

          SizedBox(height: CustomSizes.spaceBtwSections),

          // Signup button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                controller.signup();
              },
              child: Text(CustomTextStrings.createAccount),
            ),
          ),

        ],
      ),
    );
  }
}
