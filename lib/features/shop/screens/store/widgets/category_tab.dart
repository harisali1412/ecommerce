import 'package:ecommerce/common/widgets/brands/brand_showcase.dart';
import 'package:ecommerce/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce/common/widgets/products/product_cards/product_vertical_card.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/shop/models/category_model.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class CategoryTab extends StatelessWidget {
  const CategoryTab({super.key, required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      children: [
        Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              // Brands
              BrandShowcase(images: [
                CustomImageStrings.productImage1,
                CustomImageStrings.productImage2,
                CustomImageStrings.productImage3,
              ]),
              SizedBox(height: CustomSizes.spaceBtwItems,),

              BrandShowcase(images: [
                CustomImageStrings.productImage5,
                CustomImageStrings.productImage6,
                CustomImageStrings.productImage7,
              ]),
              SizedBox(height: CustomSizes.spaceBtwItems,),
        
              // Products
              SectionHeading(title: 'You might like', onPressed: (){},),
              SizedBox(height: CustomSizes.spaceBtwItems,),
              GridLayout(itemCount: 6, itemBuilder: (_, index) => ProductVerticalCard()),
              SizedBox(height: CustomSizes.spaceBtwSections,),
            ],
          ),
        ),
      ],
    );
  }
}
