import 'package:ecommerce/common/widgets/texts/section_heading.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class BillingAddressSection extends StatelessWidget {
  const BillingAddressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(title: 'Shipping Address', buttonTitle: 'Change', onPressed: (){},),
        Text('Haris Mart', style: Theme.of(context).textTheme.bodyLarge,),
        SizedBox(height: CustomSizes.spaceBtwItems / 2,),

        Row(
          children: [
            Icon(Icons.phone, color: Colors.grey, size: 16,),
            SizedBox(width: CustomSizes.spaceBtwItems,),
            Text('+92-303-0258495', style: Theme.of(context).textTheme.bodyMedium,)
          ],
        ),
        SizedBox(height: CustomSizes.spaceBtwItems / 2,),
        Row(
          children: [
            Icon(Icons.location_history, color: Colors.grey, size: 16,),
            SizedBox(width: CustomSizes.spaceBtwItems,),
            Expanded(
              child: Text(
                'PGECHS Phase II, Lahore, Punjab, Pakistan', 
                style: Theme.of(context).textTheme.bodyMedium,
                softWrap: true,
              ),
            )
          ],
        ),
      ],
    );
  }
}