import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/common/widgets/products/ratings/rating_progress_bar.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/image_strings.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class UserReviewsCard extends StatelessWidget {
  const UserReviewsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(
                    CustomImageStrings.userProfileImage1,
                  ),
                ),
                SizedBox(width: CustomSizes.spaceBtwItems),
                Text(
                  'Maria Ali',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            IconButton(onPressed: () {}, icon: Icon(Icons.more_vert)),
          ],
        ),

        SizedBox(height: CustomSizes.spaceBtwItems),

        // Reviews
        Row(
          children: [
            RatingProgressBar(rating: 4),
            SizedBox(width: CustomSizes.spaceBtwItems),
            Text(
              '02 June, 2023',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
        SizedBox(height: CustomSizes.spaceBtwItems),

        ReadMoreText(
          'The user interface of the app is quite intutive. I was able to navigate and make purchases seamlessy. Great job!',
          trimLines: 2,
          trimMode: TrimMode.Line,
          trimExpandedText: ' show less',
          trimCollapsedText: ' show more',
          textAlign: TextAlign.justify,
          moreStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: CustomColors.primary,
          ),
          lessStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: CustomColors.primary,
          ),
        ),

        SizedBox(height: CustomSizes.spaceBtwItems),

        // Company review
        RoundedContainer(
          backgroundColor: dark ? CustomColors.dark : CustomColors.light,
          child: Padding(
            padding: EdgeInsets.all(CustomSizes.md),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      'Haris Mart',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    SizedBox(width: CustomSizes.spaceBtwItems),
                    Text(
                      '03 June, 2023',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),

                SizedBox(height: CustomSizes.spaceBtwItems),

                ReadMoreText(
                  'The user interface of the app is quite intutive. I was able to navigate and make purchases seamlessy. Great job!',
                  trimLines: 2,
                  trimMode: TrimMode.Line,
                  trimExpandedText: ' show less',
                  trimCollapsedText: ' show more',
                  textAlign: TextAlign.justify,
                  moreStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: CustomColors.primary,
                  ),
                  lessStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: CustomColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: CustomSizes.spaceBtwSections),
      ],
    );
  }
}
