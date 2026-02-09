import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/images/rounded_image.dart';
import 'package:ecommerce/common/widgets/products/product_cards/product_horizontal_card.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SubCategoriesScreen extends StatelessWidget {
  const SubCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: Text('Sports'), showBackArrow: true,),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              // Banners
              RoundedImage(
                width: double.infinity,
                imageUrl: CustomImageStrings.promoBanner1,
                applyImageRadius: true,
              ),
              SizedBox(height: CustomSizes.spaceBtwSections,),

              // Sub categories
              Column(
                children: [
                  // Heading
                  SectionHeading(title: 'Sports shirts', onPressed: (){},),
                  SizedBox(height: CustomSizes.spaceBtwItems / 2,),

                  SizedBox(
                    height: 120,
                    child: ListView.separated(
                      itemCount: 6,
                      scrollDirection: Axis.horizontal,
                      separatorBuilder: (context, index) => SizedBox(width: CustomSizes.spaceBtwItems,),
                      itemBuilder: (context, index) => ProductHorizontalCard()
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}