import 'package:ecommerce/common/widgets/custom_shapes/containers/primary_header_container.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:ecommerce/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce/common/widgets/products/product_cards/product_vertical_card.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/shop/screens/all_products/all_products.dart';
import 'package:ecommerce/features/shop/screens/home/widgets/home_appbar.dart';
import 'package:ecommerce/features/shop/screens/home/widgets/home_categories.dart';
import 'package:ecommerce/features/shop/screens/home/widgets/promo_silder.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            PrimaryHeaderContainer(
              child: Column(
                children: [
                  // Appbar
                  HomeAppBar(),

                  SizedBox(height: CustomSizes.spaceBtwSections,),

                  // Searchbar
                  SearchContainter(text: 'Search in Store',),
                  SizedBox(height: CustomSizes.spaceBtwSections,),

                  // Categories
                  Padding(
                    padding: EdgeInsets.only(left: CustomSizes.defaultSpace),
                    child: Column(
                      children: [
                        // Headings
                        SectionHeading(
                          title: 'Popular Categories', 
                          showActionButton: false,
                          textColor: Colors.white,
                          ),
                        SizedBox(height: CustomSizes.spaceBtwItems,),

                        // categories
                        HomeCategories()
                      ],
                    ),
                  ),
                  SizedBox(height: CustomSizes.spaceBtwSections,),
                ],
              )
            ),

            // Body
            Padding(
              padding: EdgeInsets.all(CustomSizes.defaultSpace),
              child: Column(
                children: [
                  // Promo Slider
                  PromoSlider(),
                  SizedBox(height: CustomSizes.spaceBtwSections,),

                  // Heading
                  SectionHeading(title: 'Popular Products', onPressed: () => Get.to(AllProductsScreen()),),
                  SizedBox(height: CustomSizes.spaceBtwItems,),

                  // Products
                  GridLayout(itemCount: 6, itemBuilder: (_, index) => ProductVerticalCard(),),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
