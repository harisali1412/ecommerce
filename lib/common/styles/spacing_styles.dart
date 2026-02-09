import 'package:ecommerce/utils/constants/sizes.dart';
import 'package:flutter/material.dart';

class SpacingStyles {
  static final EdgeInsetsGeometry paddingWithAppBarHeight = EdgeInsets.only(
    top: CustomSizes.appBarHeight,
    bottom: CustomSizes.defaultSpace,
    left: CustomSizes.defaultSpace,
    right: CustomSizes.defaultSpace
  );
}