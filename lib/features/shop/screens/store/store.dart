import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/common/widgets/appbar/tabbar.dart';
import 'package:ecommerce/common/widgets/custom_shapes/containers/search_container.dart';
import 'package:ecommerce/common/widgets/layouts/grid_layout.dart';
import 'package:ecommerce/common/widgets/products/cart/cart_menu_icon.dart';
import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/common/widgets/brands/brand_card.dart';
import 'package:ecommerce/features/shop/controllers/category_controller.dart';
import 'package:ecommerce/features/shop/screens/all_brands/all_brands.dart';
import 'package:ecommerce/features/shop/screens/store/widgets/category_tab.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    final categories = CategoryController.instance.featuredCategories;

    return DefaultTabController(
      length: categories.length,
      child: Scaffold(
        appBar: CustomAppBar(
          title: Text('Store', style: Theme.of(context).textTheme.headlineMedium,),
          actions: [
            CartCounterIcon(onPressed: (){}, iconColor: dark ? CustomColors.white : CustomColors.black)
          ],
        ),
        body: NestedScrollView(headerSliverBuilder: (_, innerBoxIsScrolled){
          return [
            SliverAppBar(
              automaticallyImplyLeading: false,
              pinned: true,
              floating: true,
              backgroundColor: dark ? CustomColors.black : CustomColors.white,
              expandedHeight: 420,
      
              flexibleSpace: Padding(
                padding: EdgeInsets.all(CustomSizes.defaultSpace),
                child: ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    // Search bar
                    SizedBox(height: CustomSizes.spaceBtwItems,),
                    SearchContainter(
                      text: 'Search in Store', 
                      showBorder: true, 
                      showBackground: false,
                      padding: EdgeInsets.zero,
                    ),
                    SizedBox(height: CustomSizes.spaceBtwSections,),
      
                    // Feature brands
                    SectionHeading(title: 'Featured Brands', onPressed: () => Get.to(AllBrandsScreen()),),
                    SizedBox(height: CustomSizes.spaceBtwItems / 1.5,),
      
                    GridLayout(itemCount: 6, mainAxisExtent: 80, itemBuilder: (_, index){
                      return BrandCard(showBorder: false,);
                    }),
                  ],
                ),
              ),
      
              // Tabs
              bottom: CustomTabBar(
                tabs: categories.map((category) => Tab(child: Text(category.name),)).toList(),
              ),
            ),
          ];
        }, 
        body: TabBarView(
          children: categories.map((category) => CategoryTab(category: category,)).toList(),
        ),
      ),),
    );
  }
}
