import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/device/device_utility.dart';
import 'package:flutter/material.dart';

class RatingProgessIndicator extends StatelessWidget {
  const RatingProgessIndicator({
    super.key, required this.text, required this.value,
  });

  final String text;
  final double value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          flex: 1,
          child: Text(text, style: Theme.of(context).textTheme.bodyMedium,)),
        Expanded(
          flex: 11,
          child: SizedBox(
            width: DeviceUtils.getScreenWidth(context) * 0.8,
            child: LinearProgressIndicator(
               minHeight: 11,
               value: value,
               backgroundColor: CustomColors.grey,
               borderRadius: BorderRadius.circular(7),
               valueColor: AlwaysStoppedAnimation(CustomColors.primary),
            ),
          ),
        )
      ],
    );
  }
}