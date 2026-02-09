import 'package:ecommerce/common/widgets/login_signup/form_divider.dart';
import 'package:ecommerce/common/widgets/login_signup/social_buttons.dart';
import 'package:ecommerce/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/extensions/string_extensions.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(CustomTextStrings.singupTitle, style: Theme.of(context).textTheme.headlineMedium,),
              SizedBox(height: CustomSizes.spaceBtwSections,),

              // Form
              SignUpForm(),

              SizedBox(height: CustomSizes.spaceBtwSections,),

              // Divider
              DividerForm(dividerText: CustomTextStrings.orSignUpWith.capitalize!),

              SizedBox(height: CustomSizes.spaceBtwSections,),
              // Footer
              SocialButtonsLogin()
            ],
          ),
        ),
      ),
    );
  }
}
