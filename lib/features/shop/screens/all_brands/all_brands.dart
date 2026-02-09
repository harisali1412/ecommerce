import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/brands/brand_card.dart';
import 'package:ecommerce/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/features/shop/screens/all_brands/brand_products.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllBrandsScreen extends StatelessWidget {
  const AllBrandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Text('Brands'),
        showBackArrow: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            children: [
              //Heading
              SectionHeading(title: 'Brands', showActionButton: false,),
              SizedBox(height: CustomSizes.spaceBtwItems,),

              // Brands
              GridLayout(
                mainAxisExtent: 80,
                itemCount: 10, 
                itemBuilder: (_, index) => BrandCard(showBorder: true, onTap: () => Get.to(BrandProductsScreen()),)
              ),
            ],
          ),
        ),
      ),
    );
  }
}