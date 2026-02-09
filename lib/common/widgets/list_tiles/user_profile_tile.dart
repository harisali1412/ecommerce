import 'package:ecommerce/common/widgets/images/circular_image.dart';
import 'package:ecommerce/features/personalization/controllers/user_controller.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class UserProfileTile extends StatelessWidget {
  const UserProfileTile({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Obx(() {
      final user = controller.user.value;

      return ListTile(
        leading: CircularImage(
          image: user.profilePicture.isNotEmpty
              ? user.profilePicture
              : CustomImageStrings.user,
          size: 50,
          isNetworkImage: user.profilePicture.isNotEmpty,
        ),
        title: Text(
          user.fullName,
          style: Theme.of(context)
              .textTheme
              .headlineSmall!
              .apply(color: CustomColors.white),
        ),
        subtitle: Text(
          user.email,
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .apply(color: CustomColors.white),
        ),
        trailing: IconButton(
          onPressed: onPressed,
          icon: Icon(Iconsax.edit, color: CustomColors.white),
        ),
      );
    });
  }
}
