import 'package:ecommerce/features/authentication/controllers/signup_controller.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TermsConditions extends StatelessWidget {
  const TermsConditions({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    final controller = SignupController();

    return Row(
      children: [
        SizedBox(
          height: 24,
          width: 24,
          child: Obx(() => Checkbox(
            value: controller.privacyPolicy.value, 
            onChanged: (value) => controller.privacyPolicy.value = !controller.privacyPolicy.value)
          ),
        ),
        SizedBox(width: CustomSizes.spaceBtwItems),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: '${CustomTextStrings.iAgreeTo} ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: '${CustomTextStrings.privacyPolicy} '.trim(),
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? CustomColors.white : CustomColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark
                        ? CustomColors.white
                        : CustomColors.primary,
                  ),
                ),
                TextSpan(
                  text: ' ${CustomTextStrings.and} ',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                TextSpan(
                  text: '${CustomTextStrings.termsOfUse} ',
                  style: Theme.of(context).textTheme.bodyMedium!.apply(
                    color: dark ? CustomColors.white : CustomColors.primary,
                    decoration: TextDecoration.underline,
                    decorationColor: dark
                        ? CustomColors.white
                        : CustomColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
