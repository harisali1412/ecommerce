import 'package:ecommerce/common/widgets/chips/choice_chip.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/texts/product_price_tag.dart';
import 'package:ecommerce/common/widgets/texts/product_title_text.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class ProductAttributes extends StatelessWidget {
  const ProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    
    return Column(
      children: [
        // Selected attribute pricing and description
        RoundedContainer(
          padding: EdgeInsets.all(CustomSizes.md),
          backgroundColor: dark ? CustomColors.dark : CustomColors.light,
          child: Column(
            children: [
              // Title, price and stock status
              Row(
                children: [
                  SectionHeading(title: 'Variation', showActionButton: false,),
                  SizedBox(width: CustomSizes.spaceBtwItems,),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ProductTitleText(title: 'Price : ', smallSize: true,),
                      
                          // Actual price
                          Text(
                            '\$25', 
                            style: Theme.of(context).textTheme.titleSmall!.apply(
                              decoration: TextDecoration.lineThrough
                            ),
                          ),
                      
                          SizedBox(width: CustomSizes.spaceBtwItems,),
                          // Sale price
                          ProductPriceTag(price: '20')
                        ],
                      ),

                      // Stock
                      Row(
                        children: [
                          ProductTitleText(title: 'Stock : ', smallSize: true,),
                          Text('In Stock', style: Theme.of(context).textTheme.titleMedium,)
                        ],
                      ),
                    ],
                  ),
                ],
              ),

              // Variation description
              ProductTitleText(
                title: 'This is the Description of the Product and it can go up to max 4 lines.',
                maxLines: 4,
                smallSize: true,
              ),
            ],
          ),
        ),

        SizedBox(height: CustomSizes.spaceBtwItems,),

        // Attributes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(title: 'Colors', showActionButton: false,),
            SizedBox(height: CustomSizes.spaceBtwItems / 2,),
            Wrap(
              spacing: 8,
              children: [
                CustomChoiceChip(text: 'Green', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'Blue', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'Yellow', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'Red', selected: true, onSelected: (value){},),
                CustomChoiceChip(text: 'Pink', selected: false, onSelected: (value){},),
              ],
            )
          ],
        ),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeading(title: 'Size', showActionButton: false,),
            SizedBox(height: CustomSizes.spaceBtwItems / 2,),
            Wrap(
              spacing: 8,
              children: [   
                CustomChoiceChip(text: 'EU 30', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'EU 32', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'EU 34', selected: false, onSelected: (value){},),
                CustomChoiceChip(text: 'EU 36', selected: true, onSelected: (value){},),
                CustomChoiceChip(text: 'EU 38', selected: false, onSelected: (value){},),
              ],
            )
          ],
        ),
      ],
    );
  }
}
