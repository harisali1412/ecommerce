import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/common/widgets/loaders/shimmer.dart';
import 'package:ecommerce/utils/constants/colors.dart';
import 'package:ecommerce/utils/helpers/helper_function.dart';
import 'package:flutter/material.dart';

class CircularImage extends StatelessWidget {
  const CircularImage({
    super.key,
    required this.image,
    this.isNetworkImage = false,
    this.overlayColor,
    this.backgroundColor,
    this.size = 56,
    this.padding = 0,
    this.fit = BoxFit.cover,
  });

  final String image;
  final bool isNetworkImage;
  final Color? overlayColor;
  final Color? backgroundColor;
  final double size;
  final double padding;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final dark = HelperFunction.isDarkMode(context);

    return SizedBox(
      width: size,
      height: size,
      child: Container(
        padding: EdgeInsets.all(padding),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor ??
              (dark ? CustomColors.black : CustomColors.white),
        ),
        child: ClipOval(
          child: isNetworkImage
              ? CachedNetworkImage(
                  imageUrl: image,
                  fit: fit,
                  color: overlayColor,
                  progressIndicatorBuilder: (context, url, downloadProgress) => ShimmerEffect(
                    width: size,
                    height: size,
                    radius: size,
                  ),
                  errorWidget: (context, url, error) =>
                      const Icon(Icons.person),
                )
              : Image.asset(
                  image,
                  fit: fit,
                  color: overlayColor,
                ),
        ),
      ),
    );
  }
}
