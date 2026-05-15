import 'package:auto_size_text/auto_size_text.dart';
import 'package:encore_medlabs/constants/colors.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.text,
    required this.onTap,
    this.height = 55,
    this.width = 200,
    this.bgColor = AppColors.buttonColor,
    this.minValue = 22,
    super.key,
  });
  final String text;
  final VoidCallback onTap;
  final double width;
  final double height;
  final Color bgColor;
  final double minValue;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Dimention.borderRadius),
          color: bgColor,
          boxShadow: [AppColors.dropShadowdecoration],
        ),
        child: Center(
          child: AutoSizeText(
            text,
            maxLines: 1,
            minFontSize: minValue,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
