import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/features/personalization/controllers/update_name_controller.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/constants/text_strings.dart';
import 'package:ecommerce/utils/validators/validation.dart';
import 'package:flutter/material.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:get/route_manager.dart';
import 'package:iconsax/iconsax.dart';

class ChangeNameScreen extends StatelessWidget {
  const ChangeNameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UpdateNameController());

    return Scaffold(
      appBar: CustomAppBar(
        title: Text(
          'Change Name',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        showBackArrow: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Use real name for easy verification.',
                style: Theme.of(context).textTheme.labelMedium,
              ),

              SizedBox(height: CustomSizes.spaceBtwSections),

              Form(
                key: controller.updateUserNameFormKey,
                child: Column(
                  children: [
                    /// FIRST NAME
                    TextFormField(
                      controller: controller.firstName,
                      validator: (value) =>
                          Validation.validateEmptyText('First Name', value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.user),
                        labelText: CustomTextStrings.firstName,
                      ),
                    ),

                    SizedBox(height: CustomSizes.spaceBtwInputFields),

                    /// LAST NAME
                    TextFormField(
                      controller: controller.lastName,
                      validator: (value) =>
                          Validation.validateEmptyText('Last Name', value),
                      decoration: InputDecoration(
                        prefixIcon: Icon(Iconsax.user),
                        labelText: CustomTextStrings.lastName,
                      ),
                    ),

                    SizedBox(height: CustomSizes.spaceBtwSections),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: controller.updateUserName,
                        child: Text('Save'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
