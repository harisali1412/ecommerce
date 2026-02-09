import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/images/circular_image.dart';
import 'package:ecommerce/common/widgets/loaders/shimmer.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce/features/personalization/screens/profile/widgets/change_name.dart';
import 'package:ecommerce/features/personalization/screens/profile/widgets/profile_menu.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Scaffold(
      appBar: CustomAppBar(title: Text('Profile'), showBackArrow: true),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              // Profile picture
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Obx(() {
                      final networkImage = controller.user.value.profilePicture;
                      final image = networkImage.isNotEmpty
                          ? networkImage
                          : CustomImageStrings.user;
                      return controller.imageUploading.value
                          ? ShimmerEffect(width: 80, height: 80, radius: 80)
                          : CircularImage(
                              image: image,
                              size: 80,
                              isNetworkImage: networkImage.isNotEmpty,
                            );
                    }),
                    TextButton(
                      onPressed: () => controller.uploadUserProfilePicture(),
                      child: Text('Change Profile Picture'),
                    ),
                  ],
                ),
              ),

              // Details
              SizedBox(height: CustomSizes.spaceBtwItems / 2),
              Divider(),
              SizedBox(height: CustomSizes.spaceBtwItems),

              // Heading profile info
              SectionHeading(
                title: 'Profile Information',
                showActionButton: false,
              ),
              SizedBox(height: CustomSizes.spaceBtwItems),

              ProfileMenu(
                title: 'Name',
                value: controller.user.value.fullName,
                onPressed: () => Get.to(() => ChangeNameScreen()),
              ),
              ProfileMenu(
                title: 'Username',
                value: controller.user.value.username,
                onPressed: () {},
              ),

              SizedBox(height: CustomSizes.spaceBtwItems),
              Divider(),
              SizedBox(height: CustomSizes.spaceBtwItems),

              // Heading profile info
              SectionHeading(
                title: 'Personal Information',
                showActionButton: false,
              ),
              SizedBox(height: CustomSizes.spaceBtwItems),

              ProfileMenu(
                title: 'User ID',
                value: controller.user.value.id,
                icon: Icons.copy,
                onPressed: () {},
              ),
              ProfileMenu(
                title: 'Email',
                value: controller.user.value.email,
                onPressed: () {},
              ),
              ProfileMenu(
                title: 'Phone Number',
                value: controller.user.value.phoneNumber,
                onPressed: () {},
              ),
              ProfileMenu(title: 'Gender', value: 'Male', onPressed: () {}),
              ProfileMenu(
                title: 'Date of Birth',
                value: '14 Dec, 2000',
                onPressed: () {},
              ),

              Divider(),
              SizedBox(height: CustomSizes.spaceBtwItems),
              Center(
                child: TextButton(
                  onPressed: () => controller.deleteAccountWarningPopup(),
                  child: Text(
                    'Delete Account',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
