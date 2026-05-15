import 'package:flutter/material.dart';
import 'dart:math' as math;

abstract class AppColors {
  static const Color primaryDark = Color(0xFF61321E);
  static const Color primaryLighter = Color(0xffDEC886);
  static const Color black = Color(0xFF333333);
  static const Color buttonColor = Color(0xff4C2C17);
  static const Color dropShadow = Color.fromRGBO(183, 99, 99, 0.11);
  static const Color boxBackgroundColor = Color.fromARGB(255, 203, 175, 83);
  static const Color textColorDark = Color.fromARGB(255, 73, 32, 14);
  static const Color homeBgColor = Color.fromARGB(255, 255, 245, 216);
  static const Color menuBgColor = Color.fromARGB(255, 160, 110, 85);
  static BoxShadow dropShadowdecoration = BoxShadow(
      color: AppColors.dropShadow.withOpacity(0.1),
      spreadRadius: 2,
      blurRadius: 10,
      offset: const Offset(6, 8));
  static const Gradient gradient = LinearGradient(
    colors: [Color(0xffDEC886), Color(0xff633422)],
    // stops: [0.11, 0.31, 0.56, 0.69, 0.89, 0.93],
    transform: GradientRotation(math.pi * 4),
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  static const Gradient homeGradient = LinearGradient(
    colors: [
      Color(0xffFDF1DB), // Lightest color
      Color(0xffF5DDB2), // Lighter color
      Color(0xffECCB85), // Light color
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
