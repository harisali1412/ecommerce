import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/products/cart/coupon_code.dart';
import 'package:ecommerce/common/widgets/success_screen/success_screen.dart';
import 'package:ecommerce/features/shop/screens/cart/widgets/cart_item.dart';
import 'package:ecommerce/features/shop/screens/checkout/widgets/billing_address_section.dart';
import 'package:ecommerce/features/shop/screens/checkout/widgets/billing_amount_section.dart';
import 'package:ecommerce/features/shop/screens/checkout/widgets/billing_payment_section.dart';
import 'package:ecommerce/navigation_menu.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: Text('Order Review', style: Theme.of(context).textTheme.headlineSmall,),
        showBackArrow: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              // Items in cart
              CartItemScreen(showAddRemoveButtons: false,),
              SizedBox(height: CustomSizes.spaceBtwSections),

              // Coupon text field
              CouponCode(),
              SizedBox(height: CustomSizes.spaceBtwSections),

              // Billing section
              RoundedContainer(
                showBorder: true,
                padding: EdgeInsets.all(CustomSizes.md),
                backgroundColor: dark ? CustomColors.black : CustomColors.white,
                child: Column(
                  children: [
                    // Pricing
                    BillingAmountSection(),
                    SizedBox(height: CustomSizes.spaceBtwItems),
                    // Divider
                    Divider(),
                    SizedBox(height: CustomSizes.spaceBtwItems),
                    // Payment methods
                    BillingPaymentSection(),
                    SizedBox(height: CustomSizes.spaceBtwItems),
                    // Address
                    BillingAddressSection(),
                    SizedBox(height: CustomSizes.spaceBtwItems),
                  ],
                ),
              )
            ],
          ),
        ),
      ),

      // Checkoout button
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(CustomSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(
            SuccessScreen(
              image: CustomImageStrings.successfulPayementIcon, 
              title: 'Payment Success!', 
              subTitle: 'Your item will be shipped soon!', 
              onPressed: () => Get.offAll(NavigationMenu()),
            )
          ), child: Text('Checkout \$255.0')
        ),
      ),
    );
  }
}
