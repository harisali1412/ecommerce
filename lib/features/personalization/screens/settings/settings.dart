import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:ecommerce/common/widgets/list_tiles/user_profile_tile.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/authentication/screens/login/login.dart';
import 'package:ecommerce/features/personalization/screens/address/address.dart';
import 'package:ecommerce/features/personalization/screens/profile/profile.dart';
import 'package:ecommerce/features/personalization/screens/settings/settings_menu_tile.dart';
import 'package:ecommerce/features/shop/screens/order/order.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            PrimaryHeaderContainer(child: Column(
              children: [
                // Appbar
                CustomAppBar(
                  title: Text(
                    'Account', style: Theme.of(context).textTheme.headlineMedium!.apply(
                      color: CustomColors.white
                    ),
                  ),
                ),
 
                // User profile card
                UserProfileTile(onPressed: () => Get.to(() => ProfileScreen())),
                SizedBox(height: CustomSizes.spaceBtwSections,),
              ],
            )),
            // Body
            Padding(
              padding: EdgeInsets.all(CustomSizes.defaultSpace),
              child: Column(
                children: [
                  // Account settings
                  SectionHeading(title: 'Account Settings', showActionButton: false,),
                  SizedBox(height: CustomSizes.spaceBtwItems,),

                  SettingsMenuTile(
                    icon: Iconsax.safe_home, 
                    title: 'My Address', 
                    subtitle: 'Set shopping delivery address',
                    onTap: () => Get.to(AddressScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.shopping_cart, 
                    title: 'My Cart', 
                    subtitle: 'Add, remove products and move to checkout', 
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bag_tick, 
                    title: 'My Orders', 
                    subtitle: 'In progreess and Completed orders', 
                    onTap: () => Get.to(OrderScreen()),
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.bank, 
                    title: 'Bank Account', 
                    subtitle: 'Withdraw balance to registered bank account', 
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.discount_shape, 
                    title: 'My Coupons', 
                    subtitle: 'List of all the discounted coupons', 
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.notification, 
                    title: 'Notifications', 
                    subtitle: 'Set and kind of notification message', 
                  ),
                  SettingsMenuTile(
                    icon: Iconsax.security_card, 
                    title: 'Account Privace', 
                    subtitle: 'Manage data usage and connected accounts', 
                  ),

                  // App settings
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                  SectionHeading(title: 'App Settings', showActionButton: false,),
                  SizedBox(height: CustomSizes.spaceBtwItems,),
                  SettingsMenuTile(
                    icon: Iconsax.document_upload, 
                    title: 'Upload Data', 
                    subtitle: 'Upload data to yoor cloud'
                  ),

                  SettingsMenuTile(
                    icon: Iconsax.location, 
                    title: 'Geolocation', 
                    subtitle: 'Set recommendation based on location',
                    trailing: Switch(value: true, onChanged: (value){}),
                  ),

                  SettingsMenuTile(
                    icon: Iconsax.security_user, 
                    title: 'Safe Mode', 
                    subtitle: 'Search result is safe for all ages',
                    trailing: Switch(value: false, onChanged: (value){}),
                  ),

                  SettingsMenuTile(
                    icon: Iconsax.image, 
                    title: 'HD Image Quality', 
                    subtitle: 'Set image quality to be seen',
                    trailing: Switch(value: false, onChanged: (value){}),
                  ),

                  // Logout button
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(onPressed: () => Get.offAll(() => LoginScreen()), child: Text('Logout'))
                  ),
                  SizedBox(height: CustomSizes.spaceBtwSections * 2.5,),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
