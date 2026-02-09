import 'package:ecommerce/common/widgets/custom_shapes/containers/rounded_container.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:readmore/readmore.dart';

class SingleAddressScreen extends StatelessWidget {
  const SingleAddressScreen({super.key, required this.selectedAddress});

  final bool selectedAddress;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);
    return RoundedContainer(
      width: double.infinity,
      padding: EdgeInsets.all(CustomSizes.md),
      showBorder: true,
      backgroundColor: selectedAddress
          ? CustomColors.primary.withValues(alpha: 0.5)
          : Colors.transparent,
      borderColor: selectedAddress
          ? Colors.transparent
          : dark
          ? CustomColors.darkerGrey
          : CustomColors.grey,
      margin: EdgeInsets.only(bottom: CustomSizes.spaceBtwItems),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              selectedAddress ? Iconsax.tick_circle5 : null,
              color: selectedAddress
                  ? dark
                        ? CustomColors.light
                        : CustomColors.dark
                  : null,
            ),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Haris Ali Safder',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: CustomSizes.sm / 2),
              Text(
                '+92-303-0258495',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: CustomSizes.sm / 2),
              ReadMoreText(
                '182-D Block Punjab Government Employement Cooperative Housing Society Phase II, Lahore, Pakistan',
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
        ],
      ),
    );
  }
}
