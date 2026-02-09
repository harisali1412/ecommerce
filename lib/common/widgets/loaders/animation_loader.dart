import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class AnimationLoaderScreen extends StatelessWidget {
  const AnimationLoaderScreen({
  super.key, 
  required this.text, 
  required this.animation, 
  this.actionText, 
  this.showAction = false, 
  this.onActionPressed
  });

  final String text, animation;
  final String? actionText;
  final bool showAction;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(animation, width: MediaQuery.of(context).size.width * 0.8),
          SizedBox(height: CustomSizes.defaultSpace,),
          Text(text, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center,),
          SizedBox(height: CustomSizes.defaultSpace,),
          showAction
            ? SizedBox(
              width: 250,
              child: OutlinedButton(
                onPressed: onActionPressed, 
                style: OutlinedButton.styleFrom(backgroundColor: CustomColors.dark),
                child: Text(
                  actionText!, 
                  style: Theme.of(context).textTheme.bodyMedium!.apply(color: CustomColors.white),
                ),
              ),
            )
            : SizedBox()
        ],
      ),
    );
  }
}