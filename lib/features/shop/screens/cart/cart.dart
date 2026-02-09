import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/features/shop/screens/cart/widgets/cart_item.dart';
import 'package:ecommerce/features/shop/screens/checkout/checkout.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: CustomAppBar(
        title: Text('Cart', style: Theme.of(context).textTheme.headlineSmall,),
        showBackArrow: true,
      ),

      body: Padding(
        padding: EdgeInsets.all(CustomSizes.defaultSpace),
        child: CartItemScreen(),
      ),

      // Checkoout button
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(CustomSizes.defaultSpace),
        child: ElevatedButton(onPressed: () => Get.to(CheckoutScreen()), child: Text('Checkout \$255.0')),
      ),
    );
  }
}
