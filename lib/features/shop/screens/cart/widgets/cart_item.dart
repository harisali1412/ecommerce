import 'package:ecommerce/common/widgets/products/cart/add_remove_button.dart';
import 'package:ecommerce/common/widgets/products/cart/cart_item.dart';
import 'package:ecommerce/common/widgets/texts/product_price_tag.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CartItemScreen extends StatelessWidget {
  const CartItemScreen({super.key, this.showAddRemoveButtons = true});

  final bool showAddRemoveButtons;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (_, __) =>
          SizedBox(height: CustomSizes.spaceBtwSections),
      itemCount: 6,
      shrinkWrap: true,
      itemBuilder: (_, index) => Column(
        children: [
          CartItem(),
          if (showAddRemoveButtons) SizedBox(height: CustomSizes.spaceBtwItems),

          if (showAddRemoveButtons)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Add remove button
                Row(
                  children: [
                    SizedBox(width: 70),
                    ProductQuantityWithAddRemoveButton(),
                  ],
                ),
                ProductPriceTag(price: '255'),
              ],
            ),
        ],
      ),
    );
  }
}
