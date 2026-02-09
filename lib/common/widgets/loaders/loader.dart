import 'package:ecommerce/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AppSnackBar {
  AppSnackBar._();

  // ================== DEFAULT VALUES ==================
  static const int _defaultDuration = 3;
  static const EdgeInsets _defaultMargin = EdgeInsets.all(10);
  static const SnackPosition _position = SnackPosition.BOTTOM;
  static const Color _textColor = Colors.white;

  // ================== SUCCESS ==================
  static void successSnackBar({
    required String title,
    String message = '',
    duration
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: _position,
      isDismissible: true,
      shouldIconPulse: true,
      duration: Duration(seconds: duration),
      margin: _defaultMargin,
      backgroundColor: CustomColors.primary,
      colorText: _textColor,
      icon: Icon(Iconsax.check, color: CustomColors.white),
    );
  }

  // ================== WARNING ==================
  static void warningSnackBar({
    required String title,
    String message = '',
    int duration = _defaultDuration,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: _position,
      isDismissible: true,
      shouldIconPulse: true,
      duration: Duration(seconds: duration),
      margin: _defaultMargin,
      backgroundColor: Colors.orange,
      colorText: _textColor,
      icon: const Icon(Iconsax.warning_2, color: Colors.white),
    );
  }

  // ================== ERROR ==================
  static void errorSnackBar({
    required String title,
    String message = '',
    int duration = _defaultDuration,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: _position,
      isDismissible: true,
      shouldIconPulse: true,
      duration: Duration(seconds: duration),
      margin: _defaultMargin,
      backgroundColor: Colors.red,
      colorText: _textColor,
      icon: const Icon(Iconsax.close_circle, color: Colors.white),
    );
  }

  // ================== INFO ==================
  static void infoSnackBar({
    required String title,
    String message = '',
    int duration = _defaultDuration,
  }) {
    Get.snackbar(
      title,
      message,
      snackPosition: _position,
      isDismissible: true,
      shouldIconPulse: true,
      duration: Duration(seconds: duration),
      margin: _defaultMargin,
      backgroundColor: Colors.blue,
      colorText: _textColor,
      icon: const Icon(Iconsax.info_circle, color: Colors.white),
    );
  }
}
