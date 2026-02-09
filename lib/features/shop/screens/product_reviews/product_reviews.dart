import 'package:ecommerce/common/widgets/appbar/appbar.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/widgets/overall_product_rating.dart';
import 'package:ecommerce/common/widgets/products/ratings/rating_progress_bar.dart';
import 'package:ecommerce/features/shop/screens/product_reviews/widgets/user_reviews_card.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class ProductReviews extends StatelessWidget {
  const ProductReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: Text('Rating and Reviews'), showBackArrow: true,),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(CustomSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Ratings and reviews are verified and are from people who use the same type of device that you use.'),
              SizedBox(height: CustomSizes.spaceBtwItems,),

              // Overall product rating
              OverallProductRating(),
              RatingProgressBar(rating: 4.5,),
              Text('12089', style: Theme.of(context).textTheme.bodySmall,),

              SizedBox(height: CustomSizes.spaceBtwSections,),

              // User reviews list
              UserReviewsCard(),
              UserReviewsCard(),
              UserReviewsCard(),
              UserReviewsCard(),
            ],
          ),
        ),
      ),
    );
  }
}
